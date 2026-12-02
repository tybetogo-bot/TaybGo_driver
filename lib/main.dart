import 'dart:async';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb, kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'core/config/app_config.dart';
import 'core/constants/route_constants.dart';
import 'core/services/notification_destination.dart';
import 'core/l10n/app_localizations.dart';
import 'core/l10n/framework_locale_support.dart';
import 'core/theme/app_theme.dart';
import 'core/providers/theme_provider.dart';
import 'core/providers/locale_provider.dart';
import 'core/providers/order_provider.dart';
import 'core/providers/auth_provider.dart';
import 'core/providers/driver_provider.dart';
import 'core/providers/notification_provider.dart';
import 'core/providers/notification_settings_provider.dart';
import 'core/providers/tour_provider.dart';
import 'core/providers/public_config_provider.dart';
import 'core/providers/earnings_provider.dart';
import 'core/router/app_router.dart';
import 'core/services/fcm_service.dart';
import 'features/support/application/support_provider.dart';
import 'shared/widgets/required_update_gate.dart';

GoRouter? _router;
AuthProvider? _notificationAuthProvider;
OrderProvider? _notificationOrderProvider;
DriverProvider? _notificationDriverProvider;
String? _pendingNotificationDestination;
Map<String, dynamic>? _pendingNotificationData;
bool _notificationNavigationScheduled = false;
_NotificationCleanupObserver? _notificationCleanupObserver;
bool _crashlyticsReady = false;

Future<void> main() async {
  await runZonedGuarded(() async {
    // Service diagnostics contain request bodies and account data. Keep them
    // out of distributed builds; production failures are sent to Crashlytics.
    if (kReleaseMode) {
      debugPrint = (String? message, {int? wrapWidth}) {};
    }
    WidgetsFlutterBinding.ensureInitialized();

    // Default to prod if main.dart is launched directly (no flavor entry-point)
    if (!AppConfig.isInitialized) {
      AppConfig.init(env: Environment.prod);
    }
    await AppConfig.persistEnvironment();

    await initializeDateFormatting();

    // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint('[Main] Firebase initialized');

    await _initializeCrashlytics();

    // Initialize FCM (permissions, channels, listeners)
    // On web, run non-blocking so a stuck permission prompt doesn't prevent app load
    final fcmService = FcmService();
    if (kIsWeb) {
      fcmService.initialize().catchError((e) {
        debugPrint('[Main] FCM web init failed: $e');
      });
    } else {
      try {
        await fcmService.initialize();
      } catch (error, stack) {
        debugPrint('[Main] Notification initialization failed: $error');
        if (_crashlyticsReady) {
          unawaited(FirebaseCrashlytics.instance.recordError(error, stack));
        }
      }
    }
    _notificationCleanupObserver = _NotificationCleanupObserver(fcmService);
    WidgetsBinding.instance.addObserver(_notificationCleanupObserver!);

    // Initialize auth provider before running app
    final authProvider = AuthProvider();
    await authProvider.initialize();
    if (!authProvider.isAuthenticated) fcmService.pausePushForSignedOutUser();
    _notificationAuthProvider = authProvider;
    authProvider.addListener(_scheduleNotificationNavigation);

    final publicConfigProvider = PublicConfigProvider();
    await publicConfigProvider.initialize();

    // Initialize tour provider
    final tourProvider = TourProvider();
    await tourProvider.init();

    // Create router once with the auth provider
    _router = AppRouter.createRouter(authProvider);

    runApp(
      TaybGoDriverApp(
        authProvider: authProvider,
        tourProvider: tourProvider,
        publicConfigProvider: publicConfigProvider,
      ),
    );

    unawaited(fcmService.clearDeliveredNotifications());
    fcmService.onNotificationTap = _handleNotificationTap;
  }, _recordFatalError);
}

Future<void> _initializeCrashlytics() async {
  if (kIsWeb) {
    return;
  }

  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
    !kDebugMode || AppConfig.isProd,
  );
  _crashlyticsReady = true;

  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    unawaited(FirebaseCrashlytics.instance.recordFlutterFatalError(details));
  };

  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    unawaited(
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true),
    );
    return true;
  };
}

void _recordFatalError(Object error, StackTrace stack) {
  debugPrint('[Main] Uncaught error: $error');

  if (kIsWeb || !_crashlyticsReady) {
    return;
  }

  unawaited(
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true),
  );
}

void _handleNotificationTap(Map<String, dynamic> data) {
  if (_notificationAuthProvider?.isAuthenticated != true) return;
  _pendingNotificationData = Map<String, dynamic>.from(data);
  _pendingNotificationDestination = notificationDestination(data);
  _scheduleNotificationNavigation();
}

void _refreshStateForNotificationTap(Map<String, dynamic>? data) {
  if (data == null || data.isEmpty) return;
  final type = normalizeNotificationType(data['type']);
  if (type == 'dispatch_offer' || type == 'new_order') {
    unawaited(_notificationOrderProvider?.refreshSuggestedOrders());
    return;
  }
  if (type == 'driver_verification') {
    unawaited(_notificationDriverProvider?.fetchProfile());
    return;
  }
  final orderId = (data['order_id'] ?? data['orderId'] ?? data['id'])
      ?.toString()
      .trim();
  if ((type == 'order_update' ||
          (type != null && type.startsWith('order_')) ||
          type == null) &&
      orderId != null &&
      orderId.isNotEmpty) {
    unawaited(_notificationOrderProvider?.fetchOrderDetails(orderId));
  }
}

void _scheduleNotificationNavigation() {
  if (_pendingNotificationDestination == null ||
      _notificationAuthProvider?.isAuthenticated != true ||
      _notificationNavigationScheduled) {
    return;
  }
  final generation = _notificationAuthProvider!.session.generation;
  _notificationNavigationScheduled = true;
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _notificationNavigationScheduled = false;
    final destination = _pendingNotificationDestination;
    final data = _pendingNotificationData;
    if (destination == null ||
        !_notificationAuthProvider!.session.isCurrent(generation) ||
        _notificationAuthProvider?.isAuthenticated != true ||
        _router == null) {
      return;
    }
    _pendingNotificationDestination = null;
    _pendingNotificationData = null;
    unawaited(FcmService().clearDeliveredNotifications());
    _refreshStateForNotificationTap(data);
    if (isStandaloneNotificationDestination(destination)) {
      _router!.go(RouteConstants.home);
      _router!.push(destination);
    } else {
      _router!.go(destination);
    }
  });
}

class _NotificationCleanupObserver extends WidgetsBindingObserver {
  _NotificationCleanupObserver(this._fcmService);

  final FcmService _fcmService;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_fcmService.clearDeliveredNotifications());
    }
  }
}

class TaybGoDriverApp extends StatefulWidget {
  final AuthProvider authProvider;
  final TourProvider tourProvider;
  final PublicConfigProvider publicConfigProvider;

  TaybGoDriverApp({
    super.key,
    AuthProvider? authProvider,
    TourProvider? tourProvider,
    PublicConfigProvider? publicConfigProvider,
  }) : authProvider = authProvider ?? AuthProvider(),
       tourProvider = tourProvider ?? TourProvider(),
       publicConfigProvider = publicConfigProvider ?? PublicConfigProvider();

  @override
  State<TaybGoDriverApp> createState() => _TaybGoDriverAppState();
}

class _TaybGoDriverAppState extends State<TaybGoDriverApp> {
  late final AuthProvider authProvider;
  late final TourProvider tourProvider;
  late final PublicConfigProvider publicConfigProvider;
  late final OrderProvider orderProvider;
  late final DriverProvider driverProvider;
  late final NotificationProvider notificationProvider;
  late final NotificationSettingsProvider notificationSettingsProvider;
  late final EarningsProvider earningsProvider;
  late final SupportProvider supportProvider;
  late final GoRouter router;

  @override
  void initState() {
    super.initState();
    authProvider = widget.authProvider;
    tourProvider = widget.tourProvider;
    publicConfigProvider = widget.publicConfigProvider;
    orderProvider = OrderProvider();
    driverProvider = DriverProvider();
    _notificationOrderProvider = orderProvider;
    _notificationDriverProvider = driverProvider;
    notificationProvider = NotificationProvider();
    notificationSettingsProvider = NotificationSettingsProvider();
    earningsProvider = EarningsProvider();
    supportProvider = SupportProvider();
    router = _router ??= AppRouter.createRouter(authProvider);

    // Wire up logout callback so all providers clear on any logout
    // (including forced logout from expired tokens)
    authProvider.onLogoutStarted = () {
      _pendingNotificationDestination = null;
      _pendingNotificationData = null;
      notificationProvider.pausePushNotifications();
      driverProvider.pauseForLogout();
      orderProvider.clearAll();
      earningsProvider.clearAll();
      notificationProvider.clearAll();
      supportProvider.clearAll();
    };
    authProvider.onBeforeLogoutCallback = () async {
      await notificationProvider.stopPushNotifications();
      await driverProvider.markOfflineBeforeLogout();
    };
    authProvider.onLogoutCallback = () async {
      await notificationProvider.stopPushNotifications(unregister: false);
      _pendingNotificationDestination = null;
      _pendingNotificationData = null;
      driverProvider.clearProfile();
      orderProvider.clearAll();
      earningsProvider.clearAll();
      notificationProvider.clearAll();
      supportProvider.clearAll();
      await tourProvider.resetTour();
    };

    authProvider.addListener(_syncPushAuthentication);
    _syncPushAuthentication();
  }

  void _syncPushAuthentication() {
    if (authProvider.isAuthenticated) {
      unawaited(notificationProvider.initializePushNotifications());
    }
  }

  @override
  void dispose() {
    authProvider.removeListener(_syncPushAuthentication);
    authProvider.onLogoutStarted = null;
    authProvider.onBeforeLogoutCallback = null;
    authProvider.onLogoutCallback = null;
    if (identical(_notificationOrderProvider, orderProvider)) {
      _notificationOrderProvider = null;
    }
    if (identical(_notificationDriverProvider, driverProvider)) {
      _notificationDriverProvider = null;
    }
    orderProvider.dispose();
    driverProvider.dispose();
    notificationProvider.dispose();
    notificationSettingsProvider.dispose();
    earningsProvider.dispose();
    supportProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider.value(value: orderProvider),
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider.value(value: driverProvider),
        ChangeNotifierProvider.value(value: notificationProvider),
        ChangeNotifierProvider.value(value: notificationSettingsProvider),
        ChangeNotifierProvider.value(value: earningsProvider),
        ChangeNotifierProvider.value(value: supportProvider),
        ChangeNotifierProvider.value(value: tourProvider),
        ChangeNotifierProvider.value(value: publicConfigProvider),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, themeProvider, localeProvider, _) {
          return MaterialApp.router(
            title: AppConfig.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeProvider.systemThemeMode,
            locale: localeProvider.locale,
            supportedLocales: LocaleProvider.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              FallbackMaterialLocalizationsDelegate(),
              FallbackWidgetsLocalizationsDelegate(),
              FallbackCupertinoLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: router,
            builder: (context, child) =>
                RequiredUpdateGate(child: child ?? const SizedBox.shrink()),
          );
        },
      ),
    );
  }
}

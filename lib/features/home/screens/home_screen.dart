import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/route_constants.dart';
import '../../../core/api/api_client.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/providers/driver_provider.dart';
import '../../../core/providers/notification_provider.dart';
import '../../../core/providers/order_provider.dart';
import '../../../core/providers/tour_provider.dart';
import '../../../core/services/battery_optimization_service.dart';
import '../../../core/services/location_service.dart';
import '../../../core/services/earnings_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../earnings/models/earnings_model.dart';
import '../../orders/models/order_model.dart';
import '../../orders/utils/order_presentation.dart';
import '../../orders/widgets/order_action_confirmation_sheet.dart';
import '../../tour/widgets/tour_welcome_card.dart';
import '../../tour/tour_keys.dart';
import '../utils/home_earnings_date_filter.dart';
import '../widgets/notification_unread_pill.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  // Slide-in + fade entrance animation
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  // Glowing border animation
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  bool _showNewOrderAnimation = false;
  bool _isRefreshing = false;
  bool _showBatteryOptimizationBanner = false;
  bool _backgroundLocationRecommendationShown = false;
  HomeEarningsDateFilter _earningsDateFilter = HomeEarningsDateFilter.all;
  EarningsResponse? _homeEarnings;
  bool _isLoadingHomeEarnings = false;
  int _homeEarningsRequestId = 0;
  static bool get _batteryOptimizationWarningEnabled => false;
  OrderProvider? _orderProvider;
  Timer? _refreshTimer;
  final BatteryOptimizationService _batteryOptimizationService =
      BatteryOptimizationService();
  late final EarningsService _homeEarningsService = EarningsService(
    apiClient: ApiClient(),
  );

  // Tour keys from singleton
  final _tourKeys = TourKeys.instance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Slide-in from bottom + fade
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _slideController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
      ),
    );

    // Glowing border pulse
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(
        context.read<NotificationProvider>().fetchNotifications(silent: true),
      );
      _orderProvider = context.read<OrderProvider>();
      final driverProvider = context.read<DriverProvider>();
      final tourProvider = context.read<TourProvider>();

      // Set up tour mode checkers in providers
      _orderProvider!.setTourModeChecker(() => tourProvider.isTourActive);
      driverProvider.setTourModeChecker(() => tourProvider.isTourActive);

      _orderProvider!.onNewOrderReceived = _onNewOrder;

      // If there's already a pending order, show card immediately (no animation)
      if (_orderProvider!.pendingOrder != null) {
        _slideController.value = 1.0;
      }

      // Fetch order history for recent orders display
      _orderProvider!.fetchOrderHistory();
      unawaited(_fetchHomeEarnings());

      // Check for any active order (in case app was closed during delivery)
      _orderProvider!.checkActiveOrder();

      // Start auto-refresh every 5 seconds
      _refreshTimer = Timer.periodic(const Duration(seconds: 5), (_) {
        _orderProvider?.fetchOrderHistory();
      });

      // Register FCM token with backend
      context.read<NotificationProvider>().initializePushNotifications();

      // Fetch profile and sync stats to order provider
      driverProvider.fetchProfile().then((_) {
        if (!mounted) return;

        // If no profile exists (403), redirect to application form
        if (driverProvider.profileExists == false) {
          context.go(RouteConstants.application);
          return;
        }

        final profile = driverProvider.profile;
        if (profile != null) {
          _orderProvider?.setStats(profile.totalOrders, profile.totalEarnings);

          // If driver is already online, start polling and resume location tracking
          if (profile.isOnline) {
            _orderProvider?.startPolling();
            driverProvider.resumeLocationTrackingIfOnline();
          }
        }

        unawaited(_refreshBatteryOptimizationWarning(showDialog: true));
      });
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      unawaited(_refreshHomeDataAndServicesOnResume());
    }
  }

  Future<void> _refreshHomeDataAndServicesOnResume() async {
    final orderProvider = _orderProvider;
    if (orderProvider == null) {
      await _refreshBatteryOptimizationWarning(showDialog: false);
      return;
    }

    final driverProvider = context.read<DriverProvider>();

    await Future.wait([
      orderProvider.fetchOrderHistory(),
      orderProvider.checkActiveOrder(),
      driverProvider.fetchProfile(),
      _fetchHomeEarnings(),
      context.read<NotificationProvider>().fetchNotifications(silent: true),
    ]);

    if (!mounted) return;

    final profile = driverProvider.profile;
    if (profile != null) {
      orderProvider.setStats(profile.totalOrders, profile.totalEarnings);

      if (profile.isOnline) {
        orderProvider.startPolling();
        driverProvider.resumeLocationTrackingIfOnline();
      } else {
        orderProvider.stopPolling();
      }
    }

    await _refreshBatteryOptimizationWarning(showDialog: false);
  }

  void _onNewOrder() {
    debugPrint('[HomeScreen] === NEW ORDER RECEIVED ===');
    debugPrint(
      '[HomeScreen] pendingOrder: ${_orderProvider?.pendingOrder?.id}',
    );
    debugPrint('[HomeScreen] Starting order animation and haptic feedback');

    // Double-tap haptic pattern
    HapticFeedback.heavyImpact();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) HapticFeedback.mediumImpact();
    });

    setState(() => _showNewOrderAnimation = true);

    // Slide-in entrance
    _slideController.forward(from: 0);

    // Glowing border pulse for 6 seconds
    _glowController.repeat(reverse: true);
    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) {
        _glowController.stop();
        _glowController.value = 0;
        setState(() => _showNewOrderAnimation = false);
      }
    });

    // Show in-app notification banner
    _showNewOrderBanner();
  }

  void _showNewOrderBanner() {
    final l10n = AppLocalizations.of(context)!;
    final order = _orderProvider?.pendingOrder;
    if (order == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(order.orderType.icon, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.orderType.label(l10n),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    '${order.formattedDriverDeliveryFee} \u2022 ${order.formattedDistance}',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: order.orderType.color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 4),
        dismissDirection: DismissDirection.up,
      ),
    );
  }

  String _getGreeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n.goodMorning;
    if (hour < 17) return l10n.goodAfternoon;
    return l10n.goodEvening;
  }

  Future<void> _fetchHomeEarnings() async {
    final requestId = ++_homeEarningsRequestId;
    if (mounted) setState(() => _isLoadingHomeEarnings = true);

    final range = homeEarningsDateRange(_earningsDateFilter);
    try {
      final response = await _homeEarningsService.getEarnings(
        from: range.from?.toIso8601String(),
        to: range.to?.toIso8601String(),
        ordering: '-earned_at',
        page: 1,
        pageSize: 1,
      );
      if (!mounted || requestId != _homeEarningsRequestId) return;
      setState(() => _homeEarnings = response);
    } catch (_) {
      // Keep the last successful summary visible when a refresh fails.
    } finally {
      if (mounted && requestId == _homeEarningsRequestId) {
        setState(() => _isLoadingHomeEarnings = false);
      }
    }
  }

  Future<void> _refreshData() async {
    if (_isRefreshing) return;
    setState(() => _isRefreshing = true);

    final driverProvider = context.read<DriverProvider>();

    await Future.wait([
      _orderProvider!.fetchOrderHistory(),
      _orderProvider!.checkActiveOrder(),
      _fetchHomeEarnings(),
      context.read<NotificationProvider>().fetchNotifications(silent: true),
      driverProvider.fetchProfile().then((_) {
        final profile = driverProvider.profile;
        if (profile != null) {
          _orderProvider?.setStats(profile.totalOrders, profile.totalEarnings);

          // Ensure polling is running if driver is online
          if (profile.isOnline) {
            _orderProvider?.startPolling();
          }
        }
      }),
    ]);

    await _refreshBatteryOptimizationWarning(showDialog: false);

    if (mounted) {
      setState(() => _isRefreshing = false);
    }
  }

  Future<void> _toggleOnline(
    DriverProvider driverProvider,
    OrderProvider orderProvider,
  ) async {
    final result = await driverProvider.toggleOnline();

    if (!mounted) return;

    switch (result) {
      case ToggleOnlineResult.success:
        if (driverProvider.isOnline) {
          orderProvider.startPolling();
          if (driverProvider.locationStatus ==
              LocationPermissionStatus.grantedForegroundOnly) {
            unawaited(
              _showBackgroundLocationRecommendationDialog(driverProvider),
            );
          }
        } else {
          orderProvider.stopPolling();
        }
        break;

      case ToggleOnlineResult.accountNotVerified:
        _showAccountNotVerifiedDialog();
        break;

      case ToggleOnlineResult.locationDenied:
        final l10n = AppLocalizations.of(context)!;
        _showLocationPermissionDialog(
          title: l10n.locationRequired,
          message: driverProvider.error ?? l10n.enableLocationAccess,
          actionLabel: l10n.enable,
          onAction: () => _toggleOnline(driverProvider, orderProvider),
        );
        break;

      case ToggleOnlineResult.locationDeniedForever:
        final l10n = AppLocalizations.of(context)!;
        final status = driverProvider.locationStatus;
        final needsBackgroundOnly =
            status != null &&
            status.hasForegroundAccess &&
            !status.hasBackgroundAccess;
        _showLocationPermissionDialog(
          title: needsBackgroundOnly
              ? l10n.backgroundLocationTitle
              : l10n.locationPermissionDenied,
          message: needsBackgroundOnly
              ? l10n.backgroundLocationMessage
              : (driverProvider.error ?? l10n.pleaseEnableLocationInSettings),
          actionLabel: l10n.settings,
          onAction: () => driverProvider.openAppSettings(),
        );
        break;

      case ToggleOnlineResult.locationServiceDisabled:
        final l10n = AppLocalizations.of(context)!;
        _showLocationPermissionDialog(
          title: l10n.gpsDisabled,
          message: l10n.pleaseEnableGps,
          actionLabel: l10n.enable,
          onAction: () => driverProvider.openLocationSettings(),
        );
        break;

      case ToggleOnlineResult.locationUnavailable:
        final l10n = AppLocalizations.of(context)!;
        _showLocationPermissionDialog(
          title: l10n.locationRequired,
          message: driverProvider.error ?? l10n.gpsUnavailableTapRetry,
          actionLabel: l10n.retry,
          onAction: () => _toggleOnline(driverProvider, orderProvider),
        );
        break;

      case ToggleOnlineResult.apiError:
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(driverProvider.error ?? l10n.failedToUpdateStatus),
            backgroundColor: AppColors.error,
          ),
        );
        break;
    }
  }

  void _showAccountNotVerifiedDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(l10n.accountUnderReview),
        content: Text(l10n.accountBeingVerified),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.ok)),
        ],
      ),
    );
  }

  void _showLocationPermissionDialog({
    required String title,
    required String message,
    required String actionLabel,
    required VoidCallback onAction,
  }) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              onAction();
            },
            child: Text(actionLabel),
          ),
        ],
      ),
    );
  }

  Future<void> _showBackgroundLocationRecommendationDialog(
    DriverProvider driverProvider,
  ) async {
    if (_backgroundLocationRecommendationShown || !mounted) return;
    _backgroundLocationRecommendationShown = true;

    final l10n = AppLocalizations.of(context)!;
    final platform = Theme.of(context).platform;
    final isIOS = platform == TargetPlatform.iOS;
    final permissionLabel = isIOS
        ? l10n.locationPermissionAlways
        : l10n.locationPermissionAllowAllTime;
    final steps = isIOS
        ? l10n.improveLiveLocationStepsIos
        : l10n.improveLiveLocationStepsAndroid;

    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.location_on_rounded,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.improveLiveLocationTitle,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                l10n.improveLiveLocationMessage(permissionLabel),
                style: TextStyle(
                  fontSize: 14,
                  height: 1.35,
                  color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.18),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.settings_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        steps,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.35,
                          color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(l10n.later),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      unawaited(driverProvider.openAppSettings());
                    },
                    child: Text(l10n.openSettings),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _refreshBatteryOptimizationWarning({
    required bool showDialog,
  }) async {
    if (!_batteryOptimizationWarningEnabled) {
      if (_showBatteryOptimizationBanner && mounted) {
        setState(() => _showBatteryOptimizationBanner = false);
      }
      return;
    }

    final enabled = await _batteryOptimizationService
        .isBatteryOptimizationEnabled();

    if (!mounted) return;

    if (_showBatteryOptimizationBanner != enabled) {
      setState(() => _showBatteryOptimizationBanner = enabled);
    }

    if (!enabled || !showDialog) {
      return;
    }

    final driverProvider = context.read<DriverProvider>();
    final profile = driverProvider.profile;
    if (profile == null || !profile.isVerified) {
      return;
    }

    final shouldShowReminder = await _batteryOptimizationService
        .shouldShowReminder();
    if (!mounted || !shouldShowReminder) {
      return;
    }

    await _batteryOptimizationService.markReminderShown();
    await _showBatteryOptimizationDialog();
  }

  Future<void> _showBatteryOptimizationDialog() async {
    final l10n = AppLocalizations.of(context)!;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(l10n.batteryOptimizationTitle),
        content: Text(l10n.batteryOptimizationMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await _batteryOptimizationService
                  .openBatteryOptimizationSettings();
            },
            child: Text(l10n.settings),
          ),
        ],
      ),
    );
  }

  void _startTour(TourProvider tourProvider) async {
    // Start the tour in the provider — ShellScaffold's listener
    // will create the TourCoordinator and run the visual tour.
    await tourProvider.startTour();
  }

  void _showOrderFeedback(OrderActionError? error, {bool isAccept = true}) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    String message;
    Color bgColor;
    IconData icon;

    if (error == null) {
      // Success
      message = isAccept ? l10n.orderAccepted : l10n.orderRejected;
      bgColor = isAccept ? AppColors.success : Colors.grey.shade700;
      icon = isAccept ? Icons.check_circle : Icons.cancel;
    } else {
      bgColor = AppColors.error;
      icon = Icons.error_outline;
      switch (error) {
        case OrderActionError.alreadyTaken:
          message = l10n.orderAlreadyTaken;
          icon = Icons.person;
          break;
        case OrderActionError.expired:
          message = l10n.orderSuggestionExpired;
          icon = Icons.timer_off;
          break;
        case OrderActionError.notFound:
          message = l10n.orderNotFound;
          icon = Icons.search_off;
          break;
        case OrderActionError.network:
          message = l10n.networkError;
          icon = Icons.wifi_off;
          break;
        case OrderActionError.unknown:
          message = isAccept
              ? l10n.failedToAcceptOrder
              : l10n.failedToRejectOrder;
          break;
      }
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: bgColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        duration: Duration(seconds: error == null ? 2 : 4),
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _refreshTimer?.cancel();
    _orderProvider?.onNewOrderReceived = null;
    _slideController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final surfaceColor = isDark
        ? AppColors.darkSurface
        : AppColors.lightSurface;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final l10n = AppLocalizations.of(context)!;

    return Consumer2<OrderProvider, DriverProvider>(
      builder: (context, orderProvider, driverProvider, _) {
        final isOnline = driverProvider.isOnline;
        final hasLocation = driverProvider.lastLocationUpdate != null;
        final isOnlineWithLocation = isOnline && hasLocation;
        final profile = driverProvider.profile;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.person,
                            color: AppColors.primary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _getGreeting(l10n),
                                style: TextStyle(
                                  fontSize: 13,
                                  color: secondaryColor,
                                ),
                              ),
                              Text(
                                profile?.fullName ?? l10n.driver,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: surfaceColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: _isRefreshing
                              ? const Padding(
                                  padding: EdgeInsets.all(10),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.primary,
                                  ),
                                )
                              : IconButton(
                                  icon: Icon(
                                    Icons.refresh,
                                    color: secondaryColor,
                                    size: 22,
                                  ),
                                  onPressed: _refreshData,
                                ),
                        ),
                        const SizedBox(width: 8),
                        Selector<NotificationProvider, (int, bool)>(
                          selector: (_, provider) => (
                            provider.unreadCount,
                            provider.hasLoadedNotifications,
                          ),
                          builder: (context, inbox, _) =>
                              NotificationUnreadPill(
                                unreadCount: inbox.$1,
                                isReady: inbox.$2,
                                onPressed: () async {
                                  await context.push(
                                    RouteConstants.notifications,
                                  );
                                  if (!context.mounted) return;
                                  unawaited(
                                    context
                                        .read<NotificationProvider>()
                                        .fetchNotifications(silent: true),
                                  );
                                },
                              ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Verification Pending Banner
                    if (profile != null && !profile.isVerified)
                      Container(
                        key: _tourKeys.verificationBannerKey,
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.warning.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.warning.withValues(
                                  alpha: 0.15,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.hourglass_top,
                                color: AppColors.warning,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.accountUnderReview,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.accountBeingVerified,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: secondaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Location Permission Warning Banner
                    if (isOnline && driverProvider.locationPermissionLost)
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.error.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.error.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.location_off,
                                color: AppColors.error,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.locationRequired,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.locationPermissionLostWhileOnline,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: secondaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () async {
                                final status = driverProvider.locationStatus;
                                if (status ==
                                    LocationPermissionStatus.serviceDisabled) {
                                  await driverProvider.openLocationSettings();
                                } else {
                                  await driverProvider.openAppSettings();
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.error,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  l10n.enable,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    if (_showBatteryOptimizationBanner &&
                        profile != null &&
                        profile.isVerified)
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.warning.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.warning.withValues(
                                  alpha: 0.15,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.battery_alert_rounded,
                                color: AppColors.warning,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.batteryOptimizationTitle,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.batteryOptimizationBannerMessage,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: secondaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () async {
                                await _batteryOptimizationService
                                    .openBatteryOptimizationSettings();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.warning,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  l10n.settings,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Tour Welcome Card - only show if no completed orders
                    Consumer2<TourProvider, OrderProvider>(
                      builder: (context, tourProvider, orderProvider, _) {
                        final hasCompletedOrders = orderProvider.orderHistory
                            .any((o) => o.status == OrderStatus.completed);
                        if (profile != null &&
                            tourProvider.shouldShowPrompt(hasCompletedOrders)) {
                          return TourWelcomeCard(
                            onStartTour: () => _startTour(tourProvider),
                            onSkip: () => tourProvider.skipTour(),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Status Toggle Button
                        Expanded(
                          child: GestureDetector(
                            key: _tourKeys.onlineToggleKey,
                            onTap: driverProvider.isLoading
                                ? null
                                : () => _toggleOnline(
                                    driverProvider,
                                    orderProvider,
                                  ),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isOnlineWithLocation
                                    ? AppColors.primary
                                    : surfaceColor,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isOnlineWithLocation
                                      ? AppColors.primary
                                      : borderColor,
                                  width: isOnlineWithLocation ? 0 : 1,
                                ),
                                boxShadow: isOnlineWithLocation
                                    ? [
                                        BoxShadow(
                                          color: AppColors.primary.withValues(
                                            alpha: 0.3,
                                          ),
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: isOnlineWithLocation
                                          ? Colors.white.withValues(alpha: 0.2)
                                          : borderColor.withValues(alpha: 0.5),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: driverProvider.isLoading
                                        ? const Padding(
                                            padding: EdgeInsets.all(10),
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : Icon(
                                            Icons.power_settings_new,
                                            color: isOnlineWithLocation
                                                ? Colors.white
                                                : secondaryColor,
                                            size: 22,
                                          ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          isOnlineWithLocation
                                              ? l10n.online
                                              : l10n.offline,
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            color: isOnlineWithLocation
                                                ? Colors.white
                                                : textColor,
                                          ),
                                        ),
                                        if (isOnline && !hasLocation) ...[
                                          const SizedBox(height: 2),
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 12,
                                                height: 12,
                                                child:
                                                    CircularProgressIndicator(
                                                      strokeWidth: 1.5,
                                                      color: secondaryColor,
                                                    ),
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                l10n.fetchingLocation,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: secondaryColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                        if (isOnlineWithLocation) ...[
                                          const SizedBox(height: 2),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.location_on,
                                                size: 12,
                                                color: Colors.white.withValues(
                                                  alpha: 0.8,
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                child: Text(
                                                  driverProvider
                                                          .currentPlaceName ??
                                                      l10n.fetchingLocation,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.white
                                                        .withValues(alpha: 0.8),
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              if (driverProvider
                                                      .lastLocationUpdate !=
                                                  null) ...[
                                                const SizedBox(width: 6),
                                                Text(
                                                  _formatLastUpdate(
                                                    driverProvider
                                                        .lastLocationUpdate!,
                                                    l10n,
                                                  ),
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.white
                                                        .withValues(alpha: 0.6),
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        _buildSupportIconButton(
                          context: context,
                          l10n: l10n,
                          surfaceColor: surfaceColor,
                          borderColor: borderColor,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // New Order Card with slide-in + glow animation
                    if (orderProvider.pendingOrder != null)
                      SlideTransition(
                        position: _slideAnimation,
                        child: FadeTransition(
                          opacity: _fadeAnimation,
                          child: AnimatedBuilder(
                            animation: _glowAnimation,
                            builder: (context, child) {
                              return child!;
                            },
                            child: _buildNewOrderCard(
                              orderProvider.pendingOrder!,
                              orderProvider,
                              textColor,
                              secondaryColor,
                              surfaceColor,
                              borderColor,
                              l10n,
                            ),
                          ),
                        ),
                      ),

                    // Active Order Card
                    if (orderProvider.activeOrder != null)
                      _buildActiveOrderCard(
                        context,
                        orderProvider.activeOrder!,
                        orderProvider,
                        textColor,
                        secondaryColor,
                        surfaceColor,
                        borderColor,
                        l10n,
                      ),

                    // Stats Card - use the driver earnings API summary.
                    Builder(
                      builder: (context) {
                        final earningsSummary = _homeEarnings?.summary;
                        final completedCount =
                            earningsSummary?.totalOrders ?? 0;
                        final totalDeliveryFees =
                            earningsSummary?.totalDriverDeliveryFees ?? 0;
                        final totalTips = earningsSummary?.totalTips ?? 0;
                        final totalEarnings =
                            earningsSummary?.totalEarnings ?? 0;

                        return Container(
                          key: _tourKeys.statsCardKey,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: surfaceColor,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.insert_chart_outlined,
                                    size: 16,
                                    color: secondaryColor,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    l10n.earnings_label,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: secondaryColor,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (_isLoadingHomeEarnings) ...[
                                    const SizedBox(
                                      width: 12,
                                      height: 12,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 1.5,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                  ],
                                  Text(
                                    _earningsDateFilterLabel(l10n),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildEarningsDateFilters(
                                surfaceColor,
                                secondaryColor,
                                borderColor,
                                l10n,
                              ),
                              const SizedBox(height: 18),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildStatItem(
                                      Icons.receipt_long,
                                      '$completedCount',
                                      l10n.orders,
                                      AppColors.primary,
                                      textColor,
                                      secondaryColor,
                                    ),
                                  ),
                                  Container(
                                    width: 1,
                                    height: 40,
                                    color: borderColor,
                                  ),
                                  Expanded(
                                    child: _buildStatItem(
                                      Icons.local_shipping_outlined,
                                      '€${totalDeliveryFees.toStringAsFixed(2)}',
                                      l10n.driverDeliveryFee,
                                      AppColors.info,
                                      textColor,
                                      secondaryColor,
                                    ),
                                  ),
                                  Container(
                                    width: 1,
                                    height: 40,
                                    color: borderColor,
                                  ),
                                  Expanded(
                                    child: _buildStatItem(
                                      Icons.volunteer_activism,
                                      '€${totalTips.toStringAsFixed(2)}',
                                      l10n.tip,
                                      AppColors.warning,
                                      textColor,
                                      secondaryColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      l10n.total,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: textColor,
                                      ),
                                    ),
                                    Text(
                                      '€${totalEarnings.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.success,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 24),

                    // Active Orders Header
                    if (orderProvider.activeOrders.isNotEmpty) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.local_shipping,
                                size: 16,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.currentOrders,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () => context.go(RouteConstants.orders),
                            child: Row(
                              children: [
                                Text(
                                  l10n.seeAll,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(width: 2),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Active Orders List
                      ...orderProvider.activeOrders.map(
                        (order) => _buildActiveOrderListItem(
                          order,
                          textColor,
                          secondaryColor,
                          surfaceColor,
                          borderColor,
                        ),
                      ),
                    ],

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSupportIconButton({
    required BuildContext context,
    required AppLocalizations l10n,
    required Color surfaceColor,
    required Color borderColor,
  }) {
    const buttonHeight = 76.0;

    return Semantics(
      button: true,
      label: l10n.helpSupport,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push(RouteConstants.support),
          borderRadius: BorderRadius.circular(14),
          child: Ink(
            width: 56,
            height: buttonHeight,
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.22),
              ),
            ),
            child: const Icon(
              Icons.support_agent,
              color: AppColors.primary,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }

  String _formatLastUpdate(DateTime dt, AppLocalizations l10n) {
    final diff = DateTime.now().difference(dt);
    if (diff.inSeconds < 10) return l10n.justNow;
    if (diff.inSeconds < 60) return l10n.secondsAgo(diff.inSeconds);
    if (diff.inMinutes < 60) return l10n.minutesAgo(diff.inMinutes);
    return l10n.hoursAgo(diff.inHours);
  }

  String _earningsDateFilterLabel(AppLocalizations l10n) {
    return switch (_earningsDateFilter) {
      HomeEarningsDateFilter.all => l10n.allTime,
      HomeEarningsDateFilter.today => l10n.today,
      HomeEarningsDateFilter.week => l10n.week,
      HomeEarningsDateFilter.month => l10n.month,
    };
  }

  Widget _buildEarningsDateFilters(
    Color surfaceColor,
    Color secondaryColor,
    Color borderColor,
    AppLocalizations l10n,
  ) {
    final filters = <HomeEarningsDateFilter, String>{
      HomeEarningsDateFilter.all: l10n.allTime,
      HomeEarningsDateFilter.today: l10n.today,
      HomeEarningsDateFilter.week: l10n.week,
      HomeEarningsDateFilter.month: l10n.month,
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.entries.map((entry) {
          final isSelected = _earningsDateFilter == entry.key;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ChoiceChip(
              label: Text(entry.value),
              selected: isSelected,
              onSelected: (_) {
                setState(() => _earningsDateFilter = entry.key);
                unawaited(_fetchHomeEarnings());
              },
              selectedColor: AppColors.primary.withValues(alpha: 0.14),
              backgroundColor: surfaceColor,
              side: BorderSide(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.45)
                    : borderColor,
              ),
              labelStyle: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? AppColors.primary : secondaryColor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              showCheckmark: false,
              visualDensity: VisualDensity.compact,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStatItem(
    IconData icon,
    String value,
    String label,
    Color iconColor,
    Color textColor,
    Color secondaryColor,
  ) {
    return Column(
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 11, color: secondaryColor)),
      ],
    );
  }

  Widget _buildNewOrderCard(
    OrderModel order,
    OrderProvider orderProvider,
    Color textColor,
    Color secondaryColor,
    Color surfaceColor,
    Color borderColor,
    AppLocalizations l10n,
  ) {
    final typeColor = order.orderType.color;
    final glowValue = _showNewOrderAnimation ? _glowAnimation.value : 0.0;
    final glowOpacity = 0.15 + (glowValue * 0.25); // 0.15 → 0.40
    final borderWidth = 1.5 + (glowValue * 0.5); // 1.5 → 2.0

    return Container(
      key: _tourKeys.newOrderCardKey,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        border: Border.all(color: typeColor, width: borderWidth),
        borderRadius: BorderRadius.circular(14),
        boxShadow: _showNewOrderAnimation
            ? [
                BoxShadow(
                  color: typeColor.withValues(alpha: glowOpacity),
                  blurRadius: 12 + (glowValue * 8),
                  spreadRadius: glowValue * 2,
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: typeColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(order.orderType.icon, size: 14, color: typeColor),
                          const SizedBox(width: 5),
                          Text(
                            order.orderType.label(l10n),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: typeColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (order.isGeneralMarket)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.info.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          l10n.generalMarket,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.info,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                order.formattedDriverDeliveryFee,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: typeColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Route info
          Builder(
            builder: (context) {
              // Calculate driver-to-pickup distance
              final driverPos = LocationService().lastPosition;
              String? driverToPickup;
              if (driverPos != null &&
                  order.pickupLat != null &&
                  order.pickupLng != null) {
                final meters = Geolocator.distanceBetween(
                  driverPos.latitude,
                  driverPos.longitude,
                  order.pickupLat!,
                  order.pickupLng!,
                );
                driverToPickup = '${(meters / 1000).toStringAsFixed(1)} km';
              }

              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (driverToPickup != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.my_location,
                            size: 12,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            driverToPickup,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.route,
                          size: 12,
                          color: AppColors.info,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          order.formattedDistance,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.info,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.schedule,
                          size: 12,
                          color: AppColors.warning,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '~${order.estimatedMinutes} ${l10n.min}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.warning,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 14),

          // Locations
          Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(width: 2, height: 42, color: borderColor),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.2),
                      border: Border.all(color: AppColors.error, width: 2),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Pickup info
                    Text(
                      order.pickupName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: textColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (order.pickupStreet != null || order.pickupCity != null)
                      Text(
                        [
                          order.pickupStreet,
                          order.pickupCity,
                        ].where((e) => e != null).join(', '),
                        style: TextStyle(fontSize: 11, color: secondaryColor),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(height: 10),
                    // Dropoff info - show address only, not customer name
                    Text(
                      order.dropoffAddress,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: textColor,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          if (order.orderType != OrderType.food ||
              order.hasDeliveryInstructions) ...[
            const SizedBox(height: 14),
            _buildIncomingTypeDetails(
              order,
              l10n,
              textColor,
              secondaryColor,
              borderColor,
              typeColor,
            ),
          ],

          // Order items (for food orders)
          if (order.items.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: borderColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.itemsOrdered,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: secondaryColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ...order.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${item.quantity}x ${item.name}',
                              style: TextStyle(fontSize: 13, color: textColor),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '€${(item.price * item.quantity).toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 13,
                              color: textColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          // Pricing breakdown
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: borderColor.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8),
            ),
              child: Column(
              children: [
                _buildPriceRow(
                  l10n.driverDeliveryFee,
                  order.formattedDriverDeliveryFee,
                  secondaryColor,
                ),
                if (order.shouldShowCustomerTotal) ...[
                  const SizedBox(height: 6),
                  _buildPriceRow(
                    l10n.total,
                    order.formattedTotal,
                    secondaryColor,
                  ),
                ],
                if (order.hasGiftCardApplied) ...[
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.paidViaGiftCard,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.success,
                        ),
                      ),
                      Text(
                        '-${order.formattedGiftCardApplied}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                ],
                if (order.needsCashCollection) ...[
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.cashToCollect,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.error,
                        ),
                      ),
                      Text(
                        order.formattedCashToCollect,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ] else if (order.isPaidViaWalletOnly) ...[
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.paidInFullViaWallet,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.success,
                        ),
                      ),
                      Text(
                        order.formattedGiftCardApplied,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Accept & Reject buttons
          Row(
            children: [
              // Reject button
              Expanded(
                flex: 2,
                child: OutlinedButton(
                  onPressed: orderProvider.isLoading
                      ? null
                      : () {
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text(l10n.rejectOrder),
                              content: Text(l10n.rejectOrderConfirmation),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(ctx).pop(),
                                  child: Text(l10n.cancel),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(ctx).pop();
                                    orderProvider.rejectOrder().then((error) {
                                      _showOrderFeedback(
                                        error,
                                        isAccept: false,
                                      );
                                    });
                                  },
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.error,
                                  ),
                                  child: Text(l10n.reject),
                                ),
                              ],
                            ),
                          );
                        },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(color: AppColors.error),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.close, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        l10n.reject,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Accept button
              Expanded(
                flex: 3,
                child: ElevatedButton(
                  onPressed: orderProvider.isLoading
                      ? null
                      : () async {
                          final error = await orderProvider.acceptOrder();
                          _showOrderFeedback(error, isAccept: true);
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: typeColor,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: typeColor.withValues(alpha: 0.6),
                    disabledForegroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: orderProvider.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.check_circle_outline, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              order.orderType.acceptLabel(l10n),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIncomingTypeDetails(
    OrderModel order,
    AppLocalizations l10n,
    Color textColor,
    Color secondaryColor,
    Color borderColor,
    Color typeColor,
  ) {
    final details = <Widget>[];

    if (order.orderType == OrderType.shipping) {
      final vehicle = order.requestedDeliveryType;
      final package = order.shippingPackage;
      if (vehicle != null) {
        details.add(
          _buildTypeDetailLine(
            Icons.local_shipping_outlined,
            l10n.requiredVehicle,
            vehicle.label(l10n),
            textColor,
            secondaryColor,
            typeColor,
          ),
        );
      }
      if (package != null && package.hasDetails) {
        final packageSummary = [
          if (package.size.isNotEmpty) package.size,
          if (package.weightKg > 0) '${package.weightKg.toStringAsFixed(1)} kg',
          if (package.content.isNotEmpty) package.content,
        ].join(' · ');
        details.add(
          _buildTypeDetailLine(
            Icons.inventory_2_outlined,
            l10n.packageDetails,
            packageSummary,
            textColor,
            secondaryColor,
            typeColor,
          ),
        );
      }
    } else if (order.orderType == OrderType.taxi) {
      final vehicle = order.requestedVehicleType;
      final carSize = order.requestedCarSize;
      if (vehicle != null) {
        details.add(
          _buildTypeDetailLine(
            Icons.directions_car_outlined,
            l10n.requiredVehicle,
            vehicle.label(l10n),
            textColor,
            secondaryColor,
            typeColor,
          ),
        );
      }
      if (carSize != null) {
        details.add(
          _buildTypeDetailLine(
            Icons.airline_seat_recline_extra,
            l10n.carSize,
            carSize.label(l10n),
            textColor,
            secondaryColor,
            typeColor,
          ),
        );
      }
    }

    if (order.hasDeliveryInstructions) {
      details.add(
        _buildTypeDetailLine(
          Icons.notes_outlined,
          l10n.deliveryInstructions,
          order.deliveryInstructions!.trim(),
          textColor,
          secondaryColor,
          typeColor,
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: typeColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: typeColor.withValues(alpha: 0.18)),
      ),
      child: details.isEmpty
          ? Text(
              l10n.typeDetailsUnavailable,
              style: TextStyle(fontSize: 12, color: secondaryColor),
            )
          : Column(
              children: [
                for (var i = 0; i < details.length; i++) ...[
                  details[i],
                  if (i < details.length - 1)
                    Divider(
                      height: 16,
                      color: borderColor.withValues(alpha: 0.6),
                    ),
                ],
              ],
            ),
    );
  }

  Widget _buildTypeDetailLine(
    IconData icon,
    String label,
    String value,
    Color textColor,
    Color secondaryColor,
    Color typeColor,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: typeColor),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 11, color: secondaryColor),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: color)),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveOrderCard(
    BuildContext context,
    OrderModel order,
    OrderProvider orderProvider,
    Color textColor,
    Color secondaryColor,
    Color surfaceColor,
    Color borderColor,
    AppLocalizations l10n,
  ) {
    String statusText;
    String buttonText;
    IconData buttonIcon;
    VoidCallback? onButtonPressed;
    final typeColor = order.orderType.color;

    switch (order.status) {
      case OrderStatus.accepted:
        statusText = order.orderType == OrderType.taxi
            ? l10n.headToPassenger
            : l10n.headToPickup;
        buttonText = statusText;
        buttonIcon = order.orderType.icon;
        onButtonPressed = () => _confirmAndAdvanceActiveOrder(
          order: order,
          orderProvider: orderProvider,
          l10n: l10n,
          title: order.orderType == OrderType.taxi
              ? l10n.headToPassenger
              : l10n.startDelivery,
          message: l10n.startDeliveryConfirmation,
          icon: buttonIcon,
          accentColor: AppColors.primary,
          action: orderProvider.startDelivery,
        );
        break;
      case OrderStatus.onTheWay:
        statusText = l10n.onTheWay;
        buttonText = order.orderType == OrderType.taxi
            ? l10n.passengerDroppedOff
            : l10n.markAsDelivered;
        buttonIcon = Icons.location_on;
        onButtonPressed = () => _confirmAndAdvanceActiveOrder(
          order: order,
          orderProvider: orderProvider,
          l10n: l10n,
          title: l10n.arrivedAtDropoff,
          message: l10n.arrivedAtDropoffConfirmation,
          icon: buttonIcon,
          accentColor: AppColors.primary,
          action: orderProvider.markDelivered,
        );
        break;
      case OrderStatus.delivered:
        statusText = l10n.atDelivery;
        buttonText = order.orderType == OrderType.taxi
            ? l10n.completeRide
            : l10n.orderCompleted;
        buttonIcon = Icons.check_circle;
        final completionMessage = order.needsCashCollection
            ? '${l10n.collectCashAmountReminder(order.formattedCashToCollect)}\n\n${l10n.completeOrderConfirmation}'
            : l10n.completeOrderConfirmation;
        onButtonPressed = () => _confirmAndAdvanceActiveOrder(
          order: order,
          orderProvider: orderProvider,
          l10n: l10n,
          title: buttonText,
          message: completionMessage,
          icon: buttonIcon,
          accentColor: AppColors.success,
          action: orderProvider.completeOrder,
        );
        break;
      default:
        statusText = l10n.inProgress;
        buttonText = l10n.continueText;
        buttonIcon = Icons.arrow_forward;
        onButtonPressed = null;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: typeColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Icon(order.orderType.icon, size: 13, color: typeColor),
                        const SizedBox(width: 6),
                        Text(
                          statusText,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: typeColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    order.id,
                    style: TextStyle(fontSize: 12, color: secondaryColor),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    order.formattedDriverDeliveryFee,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  if (order.needsCashCollection) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.cashToCollectAmount(order.formattedCashToCollect),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.error,
                      ),
                    ),
                  ] else if (order.isPaidViaWalletOnly) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.paidInFullViaWallet,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Locations
          Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(width: 2, height: 22, color: borderColor),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.2),
                      border: Border.all(color: AppColors.error, width: 2),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.pickupName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: textColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      order.dropoffAddress,
                      style: TextStyle(fontSize: 14, color: secondaryColor),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () =>
                      context.push(RouteConstants.navigationPath(order.id)),
                  icon: const Icon(Icons.navigation_outlined, size: 16),
                  label: Text(l10n.navigate),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.info,
                    side: const BorderSide(color: AppColors.info),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () =>
                      context.push(RouteConstants.orderDetailPath(order.id)),
                  icon: const Icon(Icons.receipt_long_outlined, size: 16),
                  label: Text(l10n.details),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: secondaryColor,
                    side: BorderSide(color: borderColor),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (onButtonPressed != null) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: orderProvider.isLoading ? null : onButtonPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.primary.withValues(
                    alpha: 0.6,
                  ),
                  disabledForegroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: orderProvider.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(buttonIcon, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            buttonText,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActiveOrderListItem(
    OrderModel order,
    Color textColor,
    Color secondaryColor,
    Color surfaceColor,
    Color borderColor,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () => context.push(RouteConstants.orderDetailPath(order.id)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.local_shipping,
                size: 20,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.pickupName,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              order.status.localizedName(l10n),
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.route, size: 12, color: secondaryColor),
                      const SizedBox(width: 4),
                      Text(
                        order.formattedDistance,
                        style: TextStyle(fontSize: 12, color: secondaryColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  order.formattedDriverDeliveryFee,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                if (order.needsCashCollection) ...[
                  const SizedBox(height: 2),
                  Text(
                    l10n.cashToCollectAmount(order.formattedCashToCollect),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.error,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Icon(Icons.chevron_right, size: 18, color: secondaryColor),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmAndAdvanceActiveOrder({
    required OrderModel order,
    required OrderProvider orderProvider,
    required AppLocalizations l10n,
    required String title,
    required String message,
    required IconData icon,
    required Color accentColor,
    required Future<bool> Function() action,
  }) async {
    final confirmed = await showOrderActionConfirmationSheet(
      context: context,
      title: title,
      message: message,
      confirmLabel: l10n.confirm,
      cancelLabel: l10n.cancel,
      icon: icon,
      accentColor: accentColor,
      badgeLabel: '${l10n.orderId} #${order.id}',
    );
    if (!confirmed || !mounted) return;

    final success = await action();
    if (!mounted || success) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(orderProvider.error ?? l10n.failedToUpdateStatus),
        backgroundColor: AppColors.error,
      ),
    );
  }
}

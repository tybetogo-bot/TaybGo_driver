import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:teybatdriver/core/api/api_client.dart';
import 'package:teybatdriver/core/config/app_config.dart';
import 'package:teybatdriver/core/constants/route_constants.dart';
import 'package:teybatdriver/core/l10n/app_localizations.dart';
import 'package:teybatdriver/core/models/driver_profile.dart';
import 'package:teybatdriver/core/models/notification_model.dart';
import 'package:teybatdriver/core/providers/auth_provider.dart';
import 'package:teybatdriver/core/providers/driver_provider.dart';
import 'package:teybatdriver/core/providers/notification_provider.dart';
import 'package:teybatdriver/core/providers/order_provider.dart';
import 'package:teybatdriver/core/providers/tour_provider.dart';
import 'package:teybatdriver/core/router/app_router.dart';
import 'package:teybatdriver/core/services/driver_service.dart';
import 'package:teybatdriver/core/services/fcm_service.dart';
import 'package:teybatdriver/core/services/notification_service.dart';
import 'package:teybatdriver/core/services/order_service.dart';
import 'package:teybatdriver/features/application/screens/pending_approval_screen.dart';
import 'package:teybatdriver/features/notifications/screens/notifications_screen.dart';
import 'package:teybatdriver/features/orders/models/order_model.dart';
import 'package:teybatdriver/features/support/application/support_provider.dart';
import 'package:teybatdriver/features/support/data/models/support_ticket_model.dart';
import 'package:teybatdriver/features/support/data/repositories/support_repository.dart';
import 'package:teybatdriver/shared/widgets/mandatory_email_gate.dart';

class _FakeAuthProvider extends AuthProvider {
  _FakeAuthProvider();

  @override
  bool get initialized => true;

  @override
  bool get isAuthenticated => true;

  @override
  bool get isNewUser => false;
}

class _FakeDriverService extends DriverService {
  DriverProfile profile;

  _FakeDriverService(this.profile) : super(apiClient: ApiClient());

  @override
  Future<DriverProfile> getProfile() async => profile;
}

class _FakeOrderService extends OrderService {
  _FakeOrderService() : super(apiClient: ApiClient());

  @override
  Future<List<OrderModel>> getSuggestedOrders() async => const [];

  @override
  Future<List<OrderModel>> getOrderHistory({int page = 1}) async => const [];

  @override
  Future<OrderModel> getOrderDetails(String orderId) async => OrderModel(
        id: orderId,
        pickupAddress: 'P',
        pickupName: 'Store',
        dropoffAddress: 'D',
        customerName: 'Customer',
        distance: 1.0,
        estimatedMinutes: 10,
      );
}

class _FakeFcmService implements FcmService {
  @override
  void Function(Map<String, dynamic> data)? onNotificationTap;

  @override
  Stream<void> get foregroundMessages => const Stream.empty();

  @override
  Stream<Map<String, dynamic>> get foregroundPayloads => const Stream.empty();

  @override
  Future<void> clearDeliveredNotifications() async {}

  @override
  Future<String?> getToken() async => null;

  @override
  Future<void> initialize() async {}

  @override
  Future<void> initializeLocalNotifications() async {}

  @override
  StreamSubscription<String> onTokenRefresh(void Function(String token) callback) =>
      const Stream<String>.empty().listen((_) {});

  @override
  void pausePushForSignedOutUser() {}

  @override
  void startPushForSignedInUser() {}

  @override
  Future<void> stopPushForSignedOutUser() async {}
}

class _FakeNotificationService extends NotificationService {
  List<NotificationModel> items;
  final List<int> markedReadIds = [];

  _FakeNotificationService(this.items) : super(apiClient: ApiClient());

  @override
  Future<List<NotificationModel>> getNotifications() async => items;

  @override
  Future<void> markAsRead(int id) async {
    markedReadIds.add(id);
  }

  @override
  Future<void> registerDeviceToken({
    required String token,
    required String deviceType,
  }) async {}

  @override
  Future<void> unregisterDeviceToken(String token) async {}
}

class _FakeSupportRepository extends SupportRepository {
  _FakeSupportRepository() : super(apiClient: ApiClient());

  @override
  Future<({List<SupportTicket> tickets, bool hasMore})> getTickets({
    int page = 1,
    TicketStatus? status,
  }) async {
    return (tickets: const <SupportTicket>[], hasMore: false);
  }
}

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    AppConfig.init(env: Environment.dev);
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(
    'NotificationsScreen tap marks notification read and navigates to order or support detail',
    (tester) async {
      final notificationService = _FakeNotificationService([
        NotificationModel(
          id: 101,
          title: 'Order Update',
          body: 'Order #42 changed',
          data: {'type': 'order_update', 'order_id': '42'},
          isRead: false,
          createdAt: DateTime.now(),
        ),
        NotificationModel(
          id: 102,
          title: 'Support Reply',
          body: 'New reply on ticket #7',
          data: {'type': 'support_message_from_staff', 'ticket_id': '7'},
          isRead: false,
          createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
        ),
      ]);

      final notificationProvider = NotificationProvider(
        notificationService: notificationService,
        fcmService: _FakeFcmService(),
      );
      final orderProvider = OrderProvider(orderService: _FakeOrderService());
      final driverProvider = DriverProvider(
        driverService: _FakeDriverService(
          DriverProfile(
            id: 1,
            firstName: 'Ali',
            phone: '+49123',
            email: 'ali@example.com',
            status: 'APPROVED',
            isVerified: true,
          ),
        ),
      );
      await notificationProvider.fetchNotifications();

      final router = GoRouter(
        initialLocation: RouteConstants.notifications,
        routes: [
          GoRoute(
            path: RouteConstants.notifications,
            builder: (_, _) => const NotificationsScreen(),
          ),
          GoRoute(
            path: RouteConstants.orderDetail,
            builder: (_, state) => Scaffold(
              body: Text('ORDER:${state.pathParameters['id']}'),
            ),
          ),
          GoRoute(
            path: RouteConstants.supportTicketDetail,
            builder: (_, state) => Scaffold(
              body: Text('TICKET:${state.pathParameters['ticketId']}'),
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<NotificationProvider>.value(
              value: notificationProvider,
            ),
            ChangeNotifierProvider<OrderProvider>.value(value: orderProvider),
            ChangeNotifierProvider<DriverProvider>.value(value: driverProvider),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Order Update'));
      await tester.pumpAndSettle();
      expect(notificationService.markedReadIds, contains(101));
      expect(find.text('ORDER:42'), findsOneWidget);

      router.go(RouteConstants.notifications);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Support Reply'));
      await tester.pumpAndSettle();
      expect(notificationService.markedReadIds, containsAll([101, 102]));
      expect(find.text('TICKET:7'), findsOneWidget);
    },
  );

  testWidgets(
    'PendingApprovalScreen renders at 360x640 without overflow and pushes to support on Contact Us tap',
    (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final authProvider = _FakeAuthProvider();
      final driverProvider = DriverProvider(
        driverService: _FakeDriverService(
          DriverProfile(
            id: 2,
            firstName: 'Lina',
            phone: '+491234',
            email: 'lina@example.com',
            status: 'PENDING',
            isVerified: false,
          ),
        ),
      );
      await driverProvider.fetchProfile();

      final router = GoRouter(
        initialLocation: RouteConstants.pendingApproval,
        routes: [
          GoRoute(
            path: RouteConstants.pendingApproval,
            builder: (_, _) => const PendingApprovalScreen(),
          ),
          GoRoute(
            path: RouteConstants.support,
            builder: (_, _) => const Scaffold(body: Text('SUPPORT_PAGE')),
          ),
        ],
      );

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<AuthProvider>.value(value: authProvider),
            ChangeNotifierProvider<DriverProvider>.value(value: driverProvider),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      final contactFinder = find.byIcon(Icons.support_agent);
      await tester.ensureVisible(contactFinder);
      await tester.tap(contactFinder);
      await tester.pumpAndSettle();
      expect(find.text('SUPPORT_PAGE'), findsOneWidget);
    },
  );

  testWidgets(
    'AppRouter guards standalone routes (/notifications and /support) with MandatoryEmailGate',
    (tester) async {
      final authProvider = _FakeAuthProvider();
      final driverProvider = DriverProvider(
        driverService: _FakeDriverService(
          DriverProfile(
            id: 3,
            firstName: 'Noor',
            phone: '+4912345',
            email: null,
            needsEmail: true,
            status: 'APPROVED',
            isVerified: true,
          ),
        ),
      );
      await driverProvider.fetchProfile();

      final notificationProvider = NotificationProvider(
        notificationService: _FakeNotificationService(const []),
        fcmService: _FakeFcmService(),
      );
      final supportProvider = SupportProvider(
        repository: _FakeSupportRepository(),
      );
      final orderProvider = OrderProvider(orderService: _FakeOrderService());

      final router = AppRouter.createRouter(authProvider);
      router.go(RouteConstants.notifications);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<AuthProvider>.value(value: authProvider),
            ChangeNotifierProvider<DriverProvider>.value(value: driverProvider),
            ChangeNotifierProvider<NotificationProvider>.value(
              value: notificationProvider,
            ),
            ChangeNotifierProvider<SupportProvider>.value(
              value: supportProvider,
            ),
            ChangeNotifierProvider<OrderProvider>.value(value: orderProvider),
            ChangeNotifierProvider<TourProvider>.value(value: TourProvider()),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(MandatoryEmailDialog), findsOneWidget);

      router.go(RouteConstants.support);
      await tester.pumpAndSettle();
      expect(find.byType(MandatoryEmailDialog), findsOneWidget);
    },
  );
}

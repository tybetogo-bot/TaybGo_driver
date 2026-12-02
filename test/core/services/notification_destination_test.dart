import 'package:flutter_test/flutter_test.dart';
import 'package:teybatdriver/core/constants/route_constants.dart';
import 'package:teybatdriver/core/services/notification_destination.dart';

void main() {
  group('notificationDestination', () {
    test('routes order_update notifications with order_id or id to order detail', () {
      expect(
        notificationDestination({'type': 'order_update', 'order_id': '42'}),
        RouteConstants.orderDetailPath('42'),
      );
      expect(
        notificationDestination({'type': 'order_update', 'id': 99}),
        RouteConstants.orderDetailPath('99'),
      );
    });

    test('routes generic order_* notifications to order detail', () {
      expect(
        notificationDestination({'type': 'order_accepted', 'orderId': '15'}),
        RouteConstants.orderDetailPath('15'),
      );
      expect(
        notificationDestination({'type': 'order-cancelled', 'order_id': '18'}),
        RouteConstants.orderDetailPath('18'),
      );
      expect(
        notificationDestination({'order_id': '21'}),
        RouteConstants.orderDetailPath('21'),
      );
    });

    test('routes dispatch_offer and new_order notifications to home', () {
      expect(
        notificationDestination({'type': 'dispatch_offer', 'order_id': '42'}),
        RouteConstants.home,
      );
      expect(
        notificationDestination({'type': 'new_order', 'order_id': '42'}),
        RouteConstants.home,
      );
    });

    test('routes support notifications to ticket detail or support inbox fallback', () {
      expect(
        notificationDestination({
          'type': 'support_ticket_created',
          'ticket_id': '7',
        }),
        RouteConstants.supportTicketDetailPath('7'),
      );
      expect(
        notificationDestination({
          'type': 'support_message_from_staff',
          'ticketId': 12,
        }),
        RouteConstants.supportTicketDetailPath('12'),
      );
      expect(
        notificationDestination({
          'type': 'support_ticket_updated',
          'ticket_id': '88',
        }),
        RouteConstants.supportTicketDetailPath('88'),
      );
      expect(
        notificationDestination({
          'type': 'support_ticket_assigned',
          'ticket_id': '91',
        }),
        RouteConstants.supportTicketDetailPath('91'),
      );
      expect(
        notificationDestination({'type': 'support-reply'}),
        RouteConstants.support,
      );
    });

    test('routes driver_verification by verification status', () {
      expect(
        notificationDestination({
          'type': 'driver_verification',
          'status': 'APPROVED',
        }),
        RouteConstants.home,
      );
      expect(
        notificationDestination({
          'type': 'driver_verification',
          'status': 'approved',
        }),
        RouteConstants.home,
      );
      expect(
        notificationDestination({
          'type': 'driver_verification',
          'status': 'REJECTED',
        }),
        RouteConstants.pendingApproval,
      );
      expect(
        notificationDestination({
          'type': 'driver_verification',
          'status': 'SUSPENDED',
        }),
        RouteConstants.pendingApproval,
      );
      expect(
        notificationDestination({
          'type': 'driver_verification',
          'status': 'PENDING',
        }),
        RouteConstants.pendingApproval,
      );
      expect(
        notificationDestination({'type': 'driver_verification'}),
        RouteConstants.pendingApproval,
      );
    });
  });

  group('isStandaloneNotificationDestination', () {
    test('returns true for standalone detail routes and false for tabs/pending', () {
      expect(isStandaloneNotificationDestination('/order/42'), isTrue);
      expect(isStandaloneNotificationDestination('/support'), isTrue);
      expect(isStandaloneNotificationDestination('/support/ticket/7'), isTrue);
      expect(isStandaloneNotificationDestination('/notifications'), isTrue);

      expect(isStandaloneNotificationDestination(RouteConstants.home), isFalse);
      expect(
        isStandaloneNotificationDestination(RouteConstants.orders),
        isFalse,
      );
      expect(
        isStandaloneNotificationDestination(RouteConstants.earnings),
        isFalse,
      );
      expect(
        isStandaloneNotificationDestination(RouteConstants.profile),
        isFalse,
      );
      expect(
        isStandaloneNotificationDestination(RouteConstants.pendingApproval),
        isFalse,
      );
    });
  });
}

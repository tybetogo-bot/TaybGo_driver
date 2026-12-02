import '../constants/route_constants.dart';

/// Normalizes notification type keys across snake/kebab case variations.
String? normalizeNotificationType(dynamic rawType) {
  final text = rawType?.toString().trim().toLowerCase();
  if (text == null || text.isEmpty) return null;
  return text.replaceAll('-', '_');
}

/// Only routes supported notification types to destinations owned by this app.
String notificationDestination(Map<String, dynamic> data) {
  final type = normalizeNotificationType(data['type']);

  if (type != null &&
      (type == 'support_ticket_created' ||
          type == 'support_message_from_staff' ||
          type == 'support_ticket_updated' ||
          type == 'support_ticket_assigned' ||
          type.startsWith('support'))) {
    final ticketId = (data['ticket_id'] ?? data['ticketId'])?.toString().trim();
    if (ticketId != null && ticketId.isNotEmpty) {
      return RouteConstants.supportTicketDetailPath(
        Uri.encodeComponent(ticketId),
      );
    }
    return RouteConstants.support;
  }

  if (type == 'driver_verification') {
    final status = data['status']?.toString().trim().toUpperCase();
    if (status == 'APPROVED') {
      return RouteConstants.home;
    }
    return RouteConstants.pendingApproval;
  }

  if (type == 'dispatch_offer' || type == 'new_order') {
    return RouteConstants.home;
  }

  final orderId = (data['order_id'] ?? data['orderId'] ?? data['id'])
      ?.toString()
      .trim();
  if ((type == 'order_update' || (type != null && type.startsWith('order_'))) &&
      orderId != null &&
      orderId.isNotEmpty) {
    return RouteConstants.orderDetailPath(Uri.encodeComponent(orderId));
  }

  if (type == null && orderId != null && orderId.isNotEmpty) {
    return RouteConstants.orderDetailPath(Uri.encodeComponent(orderId));
  }

  // New offers and fallback targets open the dispatch UI on Home.
  return RouteConstants.home;
}

/// Returns true for deep-link detail destinations pushed on top of Home.
bool isStandaloneNotificationDestination(String destination) {
  return destination != RouteConstants.home &&
      destination != RouteConstants.orders &&
      destination != RouteConstants.earnings &&
      destination != RouteConstants.profile &&
      destination != RouteConstants.pendingApproval;
}

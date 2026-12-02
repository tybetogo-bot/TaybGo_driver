import 'dart:async';
import 'package:flutter/foundation.dart';
import '../api/api_client.dart';
import '../services/order_service.dart';
import '../mock/tour_mock_data.dart';
import '../../features/orders/models/order_model.dart';

/// Reason an accept/reject action failed, so the UI can show the right message.
enum OrderActionError {
  alreadyTaken, // 409 — another driver got it
  expired, // 403 — suggestion timed out
  notFound, // 404 — order no longer exists
  network, // connection / timeout
  unknown, // anything else
}

class OrderProvider extends ChangeNotifier {
  int _stateGeneration = 0;

  final OrderService _orderService;

  // Tour mode reference (will be set after initialization)
  bool Function()? _isTourActive;

  OrderProvider({OrderService? orderService, ApiClient? apiClient})
    : _orderService =
          orderService ?? OrderService(apiClient: apiClient ?? ApiClient());

  /// Set tour mode checker (called from tour integration)
  void setTourModeChecker(bool Function() checker) {
    _isTourActive = checker;
  }

  // Pending order (waiting for driver to accept/reject)
  OrderModel? _pendingOrder;
  OrderModel? get pendingOrder => _pendingOrder;

  // Active order (currently being delivered)
  OrderModel? _activeOrder;
  OrderModel? get activeOrder => _activeOrder;

  // Order history
  List<OrderModel> _orderHistory = [];
  List<OrderModel> get orderHistory => List.unmodifiable(
    _orderHistory.where((o) => !TourMockData.isMockOrder(o.id)),
  );

  // Recent completed orders for display (last 3)
  List<OrderModel> get recentOrders => completedOrders.take(3).toList();

  // Active orders (ACCEPTED, ON_THE_WAY, DELIVERED status)
  List<OrderModel> get activeOrders => _orderHistory
      .where(
        (order) =>
            !TourMockData.isMockOrder(order.id) &&
            (order.status == OrderStatus.accepted ||
                order.status == OrderStatus.onTheWay ||
                order.status == OrderStatus.delivered),
      )
      .toList();

  // Completed orders (COMPLETED, CANCELLED status) for history
  List<OrderModel> get completedOrders => _orderHistory
      .where(
        (order) =>
            !TourMockData.isMockOrder(order.id) &&
            (order.status == OrderStatus.completed ||
                order.status == OrderStatus.cancelled),
      )
      .toList();

  // Polling
  Timer? _pollingTimer;
  static const _pollingInterval = Duration(seconds: 5);
  bool _isFetchingSuggested = false;

  // Loading states — _isActionLoading is for accept/reject/status updates only
  bool _isActionLoading = false;
  bool get isLoading => _isActionLoading;

  // Separate flag for background data fetches (never shown to UI)
  bool _isFetchingHistory = false;

  String? _error;
  String? get error => _error;

  // Statistics (fetched from profile, but stored here for display)
  int _totalOrders = 0;
  double _totalEarnings = 0.0;
  int get totalOrders => _totalOrders;
  double get totalEarnings => _totalEarnings;

  // Callback for new order notification (for animations/sounds)
  VoidCallback? onNewOrderReceived;

  /// Start polling for orders when driver goes online
  void startPolling() {
    _stopPolling();
    _pollingTimer = Timer.periodic(
      _pollingInterval,
      (_) => _fetchSuggestedOrders(),
    );
    // Fetch immediately
    _fetchSuggestedOrders();
  }

  /// Public entry point so screens can proactively reconcile stale suggestions.
  Future<void> refreshSuggestedOrders() => _fetchSuggestedOrders();

  /// Stop polling when driver goes offline
  void stopPolling() {
    _stopPolling();
    _pendingOrder = null;
    notifyListeners();
  }

  void _stopPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = null;
  }

  /// Fetch suggested orders from API.
  /// Always replaces pending order data with fresh API data.
  Future<void> _fetchSuggestedOrders() async {
    final generation = _stateGeneration;
    if (_isFetchingSuggested) return;
    _isFetchingSuggested = true;

    debugPrint('[OrderProvider] === FETCH SUGGESTED ORDERS ===');
    debugPrint('[OrderProvider] pendingOrder: ${_pendingOrder?.id}');
    debugPrint('[OrderProvider] activeOrder: ${_activeOrder?.id}');

    try {
      debugPrint(
        '[OrderProvider] Calling orderService.getSuggestedOrders()...',
      );
      final orders = await _orderService.getSuggestedOrders();
      if (generation != _stateGeneration) return;
      debugPrint('[OrderProvider] Received ${orders.length} suggested orders');

      if (orders.isNotEmpty) {
        // The backend can return multiple suggestions. We surface the oldest
        // available one first by taking the last item in the returned list.
        final freshOrder = orders.last;
        final isNewOrder =
            _pendingOrder == null || _pendingOrder!.id != freshOrder.id;

        // Always update with fresh data
        _pendingOrder = freshOrder;
        debugPrint(
          '[OrderProvider] Set pendingOrder: ${_pendingOrder?.id} (isNew: $isNewOrder)',
        );

        // Only trigger new-order animation/haptic for a genuinely new order
        if (isNewOrder) {
          onNewOrderReceived?.call();
        }

        notifyListeners();
      } else {
        // No suggested orders — clear stale pending order if the server
        // no longer has it (e.g. it was assigned to another driver)
        if (_pendingOrder != null) {
          debugPrint(
            '[OrderProvider] Clearing stale pending order ${_pendingOrder!.id}',
          );
          _pendingOrder = null;
          notifyListeners();
        }
        debugPrint('[OrderProvider] No suggested orders available');
      }
    } catch (e, stackTrace) {
      if (generation != _stateGeneration) return;
      debugPrint('[OrderProvider] Error fetching suggested orders: $e');
      debugPrint('[OrderProvider] Stack trace: $stackTrace');
    } finally {
      if (generation == _stateGeneration) {
        _isFetchingSuggested = false;
      }
    }
  }

  /// Accept pending order.
  /// Returns `null` on success, or an [OrderActionError] on failure.
  Future<OrderActionError?> acceptOrder({
    String? orderId,
    OrderModel? orderSnapshot,
  }) async {
    final generation = _stateGeneration;
    final targetOrderId = orderId ?? _pendingOrder?.id;
    if (targetOrderId == null) return OrderActionError.notFound;

    final matchingPendingOrder = _pendingOrder?.id == targetOrderId
        ? _pendingOrder
        : null;
    final orderForLocalUpdate = matchingPendingOrder ?? orderSnapshot;

    // Tour mode: Simulate acceptance without API call
    if (_isTourActive?.call() == true &&
        TourMockData.isMockOrder(targetOrderId) &&
        orderForLocalUpdate != null) {
      _activeOrder = orderForLocalUpdate.copyWith(
        status: OrderStatus.accepted,
        acceptedAt: DateTime.now(),
      );
      if (_pendingOrder?.id == targetOrderId) {
        _pendingOrder = null;
      }
      notifyListeners();
      return null;
    }

    _isActionLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _orderService.acceptOrder(targetOrderId);
      if (generation != _stateGeneration) return OrderActionError.unknown;

      OrderModel? acceptedOrder;
      try {
        acceptedOrder = await _orderService.getOrderDetails(targetOrderId);
        if (generation != _stateGeneration) return OrderActionError.unknown;
      } catch (error) {
        if (generation != _stateGeneration) return OrderActionError.unknown;
        debugPrint(
          '[OrderProvider] Accepted order details are not available yet: $error',
        );
      }

      final acceptedSnapshot = acceptedOrder ?? orderForLocalUpdate;
      if (acceptedSnapshot != null) {
        _activeOrder = acceptedSnapshot.copyWith(
          status: OrderStatus.accepted,
          acceptedAt: DateTime.now(),
        );
      }

      if (_pendingOrder?.id == targetOrderId) {
        _pendingOrder = null;
      }
      _isActionLoading = false;
      notifyListeners();

      if (_activeOrder == null) {
        unawaited(checkActiveOrder());
      }

      return null;
    } catch (e) {
      if (generation != _stateGeneration) return OrderActionError.unknown;
      _isActionLoading = false;

      final errorMsg = e.toString().toLowerCase();
      final isCurrentPendingOrder = _pendingOrder?.id == targetOrderId;
      OrderActionError reason;

      if (e is ApiException && e.statusCode == 409 ||
          errorMsg.contains('already taken')) {
        reason = OrderActionError.alreadyTaken;
        if (isCurrentPendingOrder) {
          _pendingOrder = null;
        }
      } else if (e is ApiException && e.statusCode == 403 ||
          errorMsg.contains('suggestion expired') ||
          errorMsg.contains('expired')) {
        reason = OrderActionError.expired;
        if (isCurrentPendingOrder) {
          _pendingOrder = null;
        }
      } else if (e is ApiException && e.statusCode == 404 ||
          errorMsg.contains('not found')) {
        reason = OrderActionError.notFound;
        if (isCurrentPendingOrder) {
          _pendingOrder = null;
        }
      } else if (errorMsg.contains('connection') ||
          errorMsg.contains('timeout') ||
          errorMsg.contains('network')) {
        reason = OrderActionError.network;
        // Keep pending order — the driver can retry
      } else {
        reason = OrderActionError.unknown;
        if (isCurrentPendingOrder) {
          _pendingOrder = null;
        }
      }

      _error = e.toString();
      notifyListeners();

      if (reason != OrderActionError.network) {
        unawaited(refreshSuggestedOrders());
      }

      return reason;
    }
  }

  /// Reject/skip pending order.
  /// Returns `null` on success, or an [OrderActionError] on failure.
  Future<OrderActionError?> rejectOrder() async {
    final generation = _stateGeneration;
    if (_pendingOrder == null) return null;

    final orderId = _pendingOrder!.id;

    // Clear immediately for snappy UI
    _pendingOrder = null;
    notifyListeners();

    try {
      await _orderService.rejectOrder(orderId);
      if (generation != _stateGeneration) return OrderActionError.unknown;
      unawaited(refreshSuggestedOrders());
      return null;
    } catch (e) {
      if (generation != _stateGeneration) return OrderActionError.unknown;
      debugPrint('[OrderProvider] Error rejecting order: $e');
      // Order is already cleared from UI — just inform the user if it was a real problem
      final errorMsg = e.toString().toLowerCase();
      if (errorMsg.contains('connection') ||
          errorMsg.contains('timeout') ||
          errorMsg.contains('network')) {
        return OrderActionError.network;
      }
      unawaited(refreshSuggestedOrders());
      // For reject, most errors are harmless (order already gone, etc.)
      return null;
    }
  }

  /// Reject an order by id so notification actions can reuse the same flow.
  Future<OrderActionError?> rejectOrderById(String orderId) async {
    final generation = _stateGeneration;
    try {
      await _orderService.rejectOrderById(orderId);
      if (generation != _stateGeneration) return OrderActionError.unknown;
      if (_pendingOrder?.id == orderId) {
        _pendingOrder = null;
        notifyListeners();
      }
      unawaited(refreshSuggestedOrders());
      return null;
    } catch (e) {
      if (generation != _stateGeneration) return OrderActionError.unknown;
      debugPrint('[OrderProvider] Error rejecting order by id: $e');
      final errorMsg = e.toString().toLowerCase();
      if (errorMsg.contains('connection') ||
          errorMsg.contains('timeout') ||
          errorMsg.contains('network')) {
        return OrderActionError.network;
      }
      unawaited(refreshSuggestedOrders());
      return null;
    }
  }

  /// Drop the current accepted order and return it to dispatch.
  Future<bool> dropActiveOrder({
    String? orderId,
    OrderModel? orderSnapshot,
  }) async {
    final generation = _stateGeneration;
    final targetOrderId = orderId ?? _activeOrder?.id;
    if (targetOrderId == null) return false;

    final targetActiveOrder = _activeOrder?.id == targetOrderId
        ? _activeOrder
        : orderSnapshot;

    if (_isTourActive?.call() == true &&
        TourMockData.isMockOrder(targetOrderId)) {
      if (_activeOrder?.id == targetOrderId) {
        _activeOrder = null;
      }
      notifyListeners();
      return true;
    }

    _isActionLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _orderService.dropOrder(targetOrderId);
      if (generation != _stateGeneration) return false;

      if (_activeOrder?.id == targetOrderId) {
        _activeOrder = null;
      }

      _orderHistory.removeWhere(
        (order) =>
            order.id == targetOrderId &&
            (order.status == OrderStatus.accepted ||
                order.status == OrderStatus.onTheWay ||
                order.status == OrderStatus.delivered),
      );

      _isActionLoading = false;
      notifyListeners();

      unawaited(fetchOrderHistory());
      unawaited(refreshSuggestedOrders());
      return true;
    } catch (e) {
      if (generation != _stateGeneration) return false;
      _error = e.toString();
      _isActionLoading = false;

      // If the server already moved the order out of the active state,
      // reconcile local state so the UI does not stay stale.
      if (_activeOrder?.id == targetOrderId && targetActiveOrder != null) {
        unawaited(fetchOrderHistory());
      }

      notifyListeners();
      return false;
    }
  }

  /// Update order status: ACCEPTED -> ON_THE_WAY
  Future<bool> startDelivery() async {
    final generation = _stateGeneration;
    if (_activeOrder == null) return false;
    if (_activeOrder!.status == OrderStatus.onTheWay) return true;

    // Tour mode: Simulate status update without API call
    if (_isTourActive?.call() == true &&
        TourMockData.isMockOrder(_activeOrder!.id)) {
      _activeOrder = _activeOrder!.copyWith(status: OrderStatus.onTheWay);
      notifyListeners();
      return true;
    }

    _isActionLoading = true;
    notifyListeners();

    try {
      final newStatus = await _orderService.updateOrderStatus(
        _activeOrder!.id,
        OrderStatus.onTheWay,
      );
      if (generation != _stateGeneration) return false;
      _activeOrder = _activeOrder!.copyWith(status: newStatus);
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      if (generation != _stateGeneration) return false;
      _error = e.toString();
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Update order status: ON_THE_WAY -> DELIVERED
  Future<bool> markDelivered() async {
    final generation = _stateGeneration;
    if (_activeOrder == null) return false;
    if (_activeOrder!.status == OrderStatus.delivered) return true;

    // Tour mode: Simulate status update without API call
    if (_isTourActive?.call() == true &&
        TourMockData.isMockOrder(_activeOrder!.id)) {
      _activeOrder = _activeOrder!.copyWith(status: OrderStatus.delivered);
      notifyListeners();
      return true;
    }

    _isActionLoading = true;
    notifyListeners();

    try {
      final newStatus = await _orderService.updateOrderStatus(
        _activeOrder!.id,
        OrderStatus.delivered,
      );
      if (generation != _stateGeneration) return false;
      _activeOrder = _activeOrder!.copyWith(status: newStatus);
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      if (generation != _stateGeneration) return false;
      // If backend says order is already past DELIVERED, sync local state
      final errorMsg = e.toString().toLowerCase();
      if (errorMsg.contains('cannot update status from delivered') ||
          errorMsg.contains(
            'invalid status transition from delivered to delivered',
          )) {
        _activeOrder = _activeOrder!.copyWith(status: OrderStatus.delivered);
        _isActionLoading = false;
        notifyListeners();
        return true;
      }
      _error = e.toString();
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Update order status: DELIVERED -> COMPLETED
  Future<bool> completeOrder() async {
    final generation = _stateGeneration;
    if (_activeOrder == null) return false;
    if (_activeOrder!.status == OrderStatus.completed) return true;

    // Tour mode: Simulate status update without API call
    // Do NOT add mock orders to history — they are cleaned up by clearMockOrder()
    if (_isTourActive?.call() == true &&
        TourMockData.isMockOrder(_activeOrder!.id)) {
      _activeOrder = _activeOrder!.copyWith(
        status: OrderStatus.completed,
        completedAt: DateTime.now(),
      );

      _activeOrder = null;
      notifyListeners();
      return true;
    }

    _isActionLoading = true;
    notifyListeners();

    try {
      final newStatus = await _orderService.updateOrderStatus(
        _activeOrder!.id,
        OrderStatus.completed,
      );
      if (generation != _stateGeneration) return false;

      // Update local order with completed status
      final completedOrder = _activeOrder!.copyWith(
        status: newStatus,
        completedAt: DateTime.now(),
      );

      // Remove any existing entry with the same ID to avoid duplicates
      _orderHistory.removeWhere((o) => o.id == completedOrder.id);
      // Add to history
      _orderHistory.insert(0, completedOrder);

      // Update stats when order is COMPLETED (not accepted)
      _totalOrders++;
      final earnedDeliveryFee = completedOrder.hasDriverDeliveryFee
          ? completedOrder.driverDeliveryFee
          : completedOrder.deliveryFee;
      _totalEarnings += earnedDeliveryFee + completedOrder.tip;

      _activeOrder = null;
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      if (generation != _stateGeneration) return false;
      // If the backend says the order is already completed, clean up local state
      final errorMsg = e.toString().toLowerCase();
      if (errorMsg.contains('cannot update status from completed') ||
          errorMsg.contains('already completed')) {
        final completedOrder = _activeOrder!.copyWith(
          status: OrderStatus.completed,
          completedAt: DateTime.now(),
        );
        // Remove any existing entry with the same ID to avoid duplicates
        _orderHistory.removeWhere((o) => o.id == completedOrder.id);
        _orderHistory.insert(0, completedOrder);

        // Update stats for completed order
        _totalOrders++;
        final earnedDeliveryFee = completedOrder.hasDriverDeliveryFee
            ? completedOrder.driverDeliveryFee
            : completedOrder.deliveryFee;
        _totalEarnings += earnedDeliveryFee + completedOrder.tip;

        _activeOrder = null;
        _isActionLoading = false;
        notifyListeners();
        return true;
      }
      _error = e.toString();
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Fetch order history from /api/orders/ endpoint.
  /// Replaces all cached data with fresh API data on every call.
  /// Never touches _isActionLoading so buttons remain interactive.
  Future<void> fetchOrderHistory() async {
    final generation = _stateGeneration;
    if (_isFetchingHistory) return;
    _isFetchingHistory = true;

    try {
      final freshOrders = await _orderService.getOrderHistory();
      if (generation != _stateGeneration) return;

      // Replace entire history with fresh data
      _orderHistory = freshOrders;

      // Sync active order with fresh data from the server
      final activeStatuses = [
        OrderStatus.accepted,
        OrderStatus.onTheWay,
        OrderStatus.delivered,
      ];

      final freshActive = freshOrders.cast<OrderModel?>().firstWhere(
        (o) => activeStatuses.contains(o!.status),
        orElse: () => null,
      );

      if (freshActive != null) {
        final currentActive = _activeOrder;
        if (currentActive?.id == freshActive.id) {
          // The list payload may omit driver_delivery_fee and other detail-only
          // fields. Preserve the enriched active order while syncing changes.
          _activeOrder = currentActive!.copyWith(
            status: freshActive.status,
            subtotal: freshActive.subtotal,
            deliveryFee: freshActive.deliveryFee,
            driverDeliveryFee: freshActive.hasDriverDeliveryFee
                ? freshActive.driverDeliveryFee
                : currentActive.driverDeliveryFee,
            hasDriverDeliveryFee:
                freshActive.hasDriverDeliveryFee ||
                currentActive.hasDriverDeliveryFee,
            tip: freshActive.tip,
            total: freshActive.total,
            paymentType: freshActive.paymentType,
            isPaid: freshActive.isPaid ?? currentActive.isPaid,
            giftCardAmountApplied: freshActive.giftCardAmountApplied,
            cardAmountDue: freshActive.cardAmountDue,
            cashAmountDue: freshActive.cashAmountDue,
            items: freshActive.items.isNotEmpty
                ? freshActive.items
                : currentActive.items,
            allowedStatusOptions: freshActive.allowedStatusOptions.isNotEmpty
                ? freshActive.allowedStatusOptions
                : currentActive.allowedStatusOptions,
            deliveryInstructions:
                freshActive.deliveryInstructions ??
                currentActive.deliveryInstructions,
            restaurantStoreType:
                freshActive.restaurantStoreType ??
                currentActive.restaurantStoreType,
            hasSellerPriceOverride:
                freshActive.hasSellerPriceOverride ||
                currentActive.hasSellerPriceOverride,
            sellerPriceOverrideAt:
                freshActive.sellerPriceOverrideAt ??
                currentActive.sellerPriceOverrideAt,
            sellerOverridePreviousTotal:
                freshActive.sellerOverridePreviousTotal ??
                currentActive.sellerOverridePreviousTotal,
            acceptedAt: freshActive.acceptedAt ?? currentActive.acceptedAt,
            completedAt: freshActive.completedAt ?? currentActive.completedAt,
          );
        } else {
          _activeOrder = freshActive;
        }
      } else if (_activeOrder != null) {
        // Server says no active order — clear local stale one
        // unless we just accepted it and the server hasn't caught up
        final serverHasOurOrder = freshOrders.any(
          (o) => o.id == _activeOrder!.id,
        );
        if (serverHasOurOrder) {
          _activeOrder = null;
        }
      }

      notifyListeners();
    } catch (e) {
      if (generation != _stateGeneration) return;
      debugPrint('[OrderProvider] Error fetching order history: $e');
    } finally {
      if (generation == _stateGeneration) {
        _isFetchingHistory = false;
      }
    }
  }

  /// Fetch full order details from /orders/{id}/ endpoint
  Future<OrderModel?> fetchOrderDetails(String orderId) async {
    final generation = _stateGeneration;
    try {
      final order = await _orderService.getOrderDetails(orderId);
      if (generation != _stateGeneration) return null;

      // Update cached data with the fresh details
      if (_activeOrder?.id == orderId) {
        _activeOrder = order;
      } else if (_pendingOrder?.id == orderId) {
        _pendingOrder = order;
      }

      // Update in history list too
      final historyIndex = _orderHistory.indexWhere((o) => o.id == orderId);
      if (historyIndex >= 0) {
        _orderHistory[historyIndex] = order;
      }

      notifyListeners();
      return order;
    } catch (e) {
      if (generation != _stateGeneration) return null;
      debugPrint('[OrderProvider] Error fetching order details: $e');
      return null;
    }
  }

  /// Check for active order on app start
  Future<void> checkActiveOrder() async {
    final generation = _stateGeneration;
    try {
      final active = await _orderService.getActiveOrder();
      if (generation != _stateGeneration) return;
      if (active != null) {
        _activeOrder = active;
        notifyListeners();
      }
    } catch (e) {
      if (generation != _stateGeneration) return;
      debugPrint('Error checking active order: $e');
    }
  }

  /// Get current delivery step (0-3) for UI
  int get deliveryStep {
    if (_activeOrder == null) return 0;
    switch (_activeOrder!.status) {
      case OrderStatus.accepted:
        return 0; // Heading to pickup
      case OrderStatus.onTheWay:
        return 1; // On the way to customer
      case OrderStatus.delivered:
        return 2; // Arrived, confirming delivery
      case OrderStatus.completed:
        return 3; // Done
      default:
        return 0;
    }
  }

  /// Get next action label for button
  String get nextActionLabel {
    if (_activeOrder == null) return '';
    switch (_activeOrder!.status) {
      case OrderStatus.accepted:
        return 'Start Delivery';
      case OrderStatus.onTheWay:
        return 'Arrived';
      case OrderStatus.delivered:
        return 'Complete';
      default:
        return '';
    }
  }

  /// Execute next action based on current status
  Future<bool> executeNextAction() async {
    if (_activeOrder == null) return false;

    switch (_activeOrder!.status) {
      case OrderStatus.accepted:
        return startDelivery();
      case OrderStatus.onTheWay:
        return markDelivered();
      case OrderStatus.delivered:
        return completeOrder();
      default:
        return false;
    }
  }

  /// Clear all order data (called on logout)
  void clearAll() {
    ++_stateGeneration;
    _stopPolling();
    _pendingOrder = null;
    _activeOrder = null;
    _orderHistory = [];
    _totalOrders = 0;
    _totalEarnings = 0.0;
    _isActionLoading = false;
    _isFetchingSuggested = false;
    _isFetchingHistory = false;
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void setStats(int orders, double earnings) {
    // Only set stats from completed orders (from profile)
    // Active orders are not counted until they are completed
    _totalOrders = orders;
    _totalEarnings = earnings;
    notifyListeners();
  }

  /// Get all COMPLETED orders for earnings calculation
  /// Excludes mock tour orders so they never affect real earnings
  /// Only returns completed orders - active orders are not counted
  List<OrderModel> get allOrdersForEarnings {
    return completedOrders
        .where((o) => o.status == OrderStatus.completed)
        .toList();
  }

  // ========== Tour Mode Methods ==========

  /// Inject mock order for tour demonstration.
  /// Mock orders persist until the tour coordinator explicitly clears or accepts them.
  void injectMockOrder(OrderModel mockOrder) {
    _pendingOrder = mockOrder;
    onNewOrderReceived?.call();
    notifyListeners();
  }

  /// Inject a mock order directly as an active order (skips pending).
  /// Used by the tour coordinator so the Orders screen shows an active order.
  void injectMockActiveOrder(OrderModel mockOrder) {
    _activeOrder = mockOrder.copyWith(
      status: OrderStatus.accepted,
      acceptedAt: DateTime.now(),
    );
    notifyListeners();
  }

  /// Clear mock order from tour
  void clearMockOrder() {
    bool changed = false;

    if (_pendingOrder != null && TourMockData.isMockOrder(_pendingOrder!.id)) {
      _pendingOrder = null;
      changed = true;
    }
    if (_activeOrder != null && TourMockData.isMockOrder(_activeOrder!.id)) {
      _activeOrder = null;
      changed = true;
    }

    // Remove any mock orders that ended up in history (e.g. via completeOrder)
    final beforeLen = _orderHistory.length;
    _orderHistory.removeWhere((o) => TourMockData.isMockOrder(o.id));
    if (_orderHistory.length != beforeLen) {
      changed = true;
    }

    if (changed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    ++_stateGeneration;
    _stopPolling();
    super.dispose();
  }
}

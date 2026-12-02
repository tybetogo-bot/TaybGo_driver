import 'package:flutter_test/flutter_test.dart';
import 'package:teybatdriver/core/api/api_client.dart';
import 'package:teybatdriver/core/config/app_config.dart';
import 'package:teybatdriver/core/providers/order_provider.dart';
import 'package:teybatdriver/core/services/order_service.dart';
import 'package:teybatdriver/features/orders/models/order_model.dart';

class _FakeOrderService extends OrderService {
  OrderModel? detailOrder;
  List<OrderModel> historyOrders = const [];

  _FakeOrderService() : super(apiClient: ApiClient());

  @override
  Future<void> acceptOrder(String orderId) async {}

  @override
  Future<OrderModel> getOrderDetails(String orderId) async {
    return detailOrder!;
  }

  @override
  Future<List<OrderModel>> getOrderHistory({int page = 1}) async {
    return historyOrders;
  }

  @override
  Future<OrderStatus> updateOrderStatus(
    String orderId,
    OrderStatus newStatus,
  ) async {
    return newStatus;
  }
}

void main() {
  setUpAll(() {
    AppConfig.init(env: Environment.dev);
  });

  group('OrderModel store type and seller price override parsing', () {
    test('parses restaurant_store_type and isGeneralMarket helper', () {
      final marketFromRestaurant = OrderModel.fromJson({
        'id': 10,
        'order_type': 'FOOD',
        'status': 'SEARCHING_FOR_DRIVER',
        'restaurant': {
          'id': 5,
          'name': 'Fresh Mart',
          'store_type': 'GENERAL_MARKET',
        },
        'pickup_address': 'Market St 1',
        'dropoff_address': 'Customer Ave 2',
        'customer_name': 'Sam',
        'total': '22.50',
      });
      expect(marketFromRestaurant.restaurantStoreType, 'GENERAL_MARKET');
      expect(marketFromRestaurant.isGeneralMarket, isTrue);

      final marketFromFlatField = OrderModel.fromJson({
        'id': 11,
        'order_type': 'FOOD',
        'status': 'SEARCHING_FOR_DRIVER',
        'restaurant_store_type': 'general_market',
        'pickup_address': 'Market St 1',
        'dropoff_address': 'Customer Ave 2',
        'customer_name': 'Sam',
      });
      expect(marketFromFlatField.isGeneralMarket, isTrue);

      final regularRestaurant = OrderModel.fromJson({
        'id': 12,
        'order_type': 'FOOD',
        'status': 'SEARCHING_FOR_DRIVER',
        'restaurant': {'id': 6, 'name': 'Bistro', 'store_type': 'RESTAURANT'},
        'pickup_address': 'Bistro Rd 3',
        'dropoff_address': 'Customer Ave 4',
        'customer_name': 'Alex',
      });
      expect(regularRestaurant.isGeneralMarket, isFalse);
    });

    test('parses seller price override from latest_change_request and history', () {
      final fromLatest = OrderModel.fromJson({
        'id': 20,
        'order_type': 'FOOD',
        'status': 'ACCEPTED',
        'pickup_address': 'P1',
        'dropoff_address': 'D1',
        'customer_name': 'Sam',
        'total': '21.00',
        'latest_change_request': {
          'applied_by_seller_override': true,
          'original_total_amount': '18.50',
          'applied_at': '2026-04-01T12:00:00Z',
        },
      });
      expect(fromLatest.hasSellerPriceOverride, isTrue);
      expect(fromLatest.sellerOverridePreviousTotal, 18.50);
      expect(
        fromLatest.sellerPriceOverrideAt?.toUtc(),
        DateTime.utc(2026, 4, 1, 12, 0),
      );

      final fromHistory = OrderModel.fromJson({
        'id': 21,
        'order_type': 'FOOD',
        'status': 'ACCEPTED',
        'pickup_address': 'P1',
        'dropoff_address': 'D1',
        'customer_name': 'Sam',
        'total': '19.00',
        'latest_change_request': {'applied_by_seller_override': false},
        'change_request_history': [
          {'applied_by_seller_override': false},
          {
            'applied_by_seller_override': true,
            'original_total_amount': '16.00',
            'decided_at': '2026-04-02T09:30:00Z',
          },
        ],
      });
      expect(fromHistory.hasSellerPriceOverride, isTrue);
      expect(fromHistory.sellerOverridePreviousTotal, 16.00);
      expect(
        fromHistory.sellerPriceOverrideAt?.toUtc(),
        DateTime.utc(2026, 4, 2, 9, 30),
      );
    });
  });

  group('OrderProvider fetchOrderHistory and completeOrder sync', () {
    test(
      'fetchOrderHistory updates split payment, items, instructions, options, and overrides while preserving enriched fee/storeType',
      () async {
        final fakeService = _FakeOrderService();
        final initialDetail = OrderModel(
          id: '55',
          orderType: OrderType.food,
          status: OrderStatus.accepted,
          pickupAddress: 'Market St 1',
          pickupName: 'Fresh Mart',
          dropoffAddress: 'Customer Rd 9',
          customerName: 'Sam',
          restaurantStoreType: 'GENERAL_MARKET',
          deliveryInstructions: 'Ring bell',
          subtotal: 12.0,
          deliveryFee: 4.0,
          driverDeliveryFee: 6.5,
          hasDriverDeliveryFee: true,
          tip: 2.0,
          total: 18.0,
          distance: 3.0,
          estimatedMinutes: 15,
          paymentType: PaymentType.cash,
          isPaid: false,
          giftCardAmountApplied: 5.0,
          cashAmountDue: 13.0,
          items: [OrderItem(id: 1, name: 'Milk', quantity: 1, price: 12.0)],
          allowedStatusOptions: const [
            AllowedOrderStatusOption(
              value: 'ON_THE_WAY',
              label: 'On the way',
            ),
          ],
        );
        fakeService.detailOrder = initialDetail;

        final provider = OrderProvider(orderService: fakeService);
        final err = await provider.acceptOrder(
          orderId: '55',
          orderSnapshot: initialDetail,
        );
        expect(err, isNull);
        expect(provider.activeOrder?.driverDeliveryFee, 6.5);

        fakeService.historyOrders = [
          OrderModel(
            id: '55',
            orderType: OrderType.food,
            status: OrderStatus.onTheWay,
            pickupAddress: 'Market St 1',
            pickupName: 'Fresh Mart',
            dropoffAddress: 'Customer Rd 9',
            customerName: 'Sam',
            restaurantStoreType: null,
            hasSellerPriceOverride: true,
            sellerPriceOverrideAt: DateTime.utc(2026, 4, 1, 12),
            sellerOverridePreviousTotal: 18.0,
            deliveryInstructions: 'Leave at door',
            subtotal: 18.0,
            deliveryFee: 4.0,
            driverDeliveryFee: 0.0,
            hasDriverDeliveryFee: false,
            tip: 2.0,
            total: 24.0,
            distance: 3.0,
            estimatedMinutes: 15,
            paymentType: PaymentType.cash,
            isPaid: false,
            giftCardAmountApplied: 6.0,
            cardAmountDue: 8.0,
            cashAmountDue: 10.0,
            items: [
              OrderItem(id: 1, name: 'Milk', quantity: 2, price: 9.0),
            ],
            allowedStatusOptions: const [
              AllowedOrderStatusOption(
                value: 'DELIVERED',
                label: 'Delivered',
              ),
            ],
          ),
        ];

        await provider.fetchOrderHistory();

        final active = provider.activeOrder!;
        expect(active.status, OrderStatus.onTheWay);
        expect(active.total, 24.0);
        expect(active.giftCardAmountApplied, 6.0);
        expect(active.cardAmountDue, 8.0);
        expect(active.cashAmountDue, 10.0);
        expect(active.items.single.quantity, 2);
        expect(active.allowedStatusOptions.single.value, 'DELIVERED');
        expect(active.deliveryInstructions, 'Leave at door');
        expect(active.hasSellerPriceOverride, isTrue);
        expect(active.sellerOverridePreviousTotal, 18.0);
        expect(active.driverDeliveryFee, 6.5);
        expect(active.hasDriverDeliveryFee, isTrue);
        expect(active.isGeneralMarket, isTrue);

        final completed = await provider.completeOrder();
        expect(completed, isTrue);
        expect(provider.activeOrder, isNull);
        expect(provider.totalOrders, 1);
        expect(provider.totalEarnings, closeTo(8.5, 0.001));
      },
    );
  });
}

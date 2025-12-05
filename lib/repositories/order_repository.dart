import '../models/order.dart';

abstract class OrderRepository {
  Future<List<Order>> getOrders();
  Future<void> addOrder(Order order);
  Future<void> updateOrderStatus(String id, String status);
}

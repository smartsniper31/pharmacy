import 'dart:convert';
import '../models/order.dart';
import '../repositories/order_repository.dart';
import '../services/api_service.dart';

class ApiOrderRepository implements OrderRepository {
  final ApiService _apiService = ApiService();

  @override
  Future<List<Order>> getOrders() async {
    final response = await _apiService.get('/orders');

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Order.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load orders');
    }
  }

  @override
  Future<void> addOrder(Order order) async {
    final response = await _apiService.post('/orders', jsonEncode(order.toJson()));

    if (response.statusCode != 201) {
      throw Exception('Failed to add order');
    }
  }

  @override
  Future<void> updateOrderStatus(String id, String status) async {
    final response = await _apiService.put('/orders/$id', jsonEncode({'status': status}));

    if (response.statusCode != 200) {
      throw Exception('Failed to update order status');
    }
  }
}

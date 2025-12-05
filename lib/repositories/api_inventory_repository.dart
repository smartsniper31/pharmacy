import 'dart:convert';
import '../models/inventory_item.dart';
import '../repositories/inventory_repository.dart';
import '../services/api_service.dart';

class ApiInventoryRepository implements InventoryRepository {
  final ApiService _apiService = ApiService();

  @override
  Future<List<InventoryItem>> getInventoryItems() async {
    final response = await _apiService.get('/inventory');

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => InventoryItem.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load inventory items');
    }
  }

  @override
  Future<void> addInventoryItem(InventoryItem item) async {
    final response = await _apiService.post('/inventory', jsonEncode(item.toJson()));

    if (response.statusCode != 201) {
      throw Exception('Failed to add inventory item');
    }
  }

  @override
  Future<void> updateInventoryItem(String id, int quantity) async {
    final response = await _apiService.put('/inventory/$id', jsonEncode({'quantity': quantity}));

    if (response.statusCode != 200) {
      throw Exception('Failed to update inventory item');
    }
  }

  @override
  Future<void> deleteInventoryItem(String id) async {
    final response = await _apiService.delete('/inventory/$id');

    if (response.statusCode != 200) {
      throw Exception('Failed to delete inventory item');
    }
  }
}

import '../models/inventory_item.dart';

abstract class InventoryRepository {
  Future<List<InventoryItem>> getInventoryItems();
  Future<void> addInventoryItem(InventoryItem item);
  Future<void> updateInventoryItem(String id, int quantity);
  Future<void> deleteInventoryItem(String id);
}

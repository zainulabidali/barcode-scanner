import 'package:barcode_scanner/model/grocery_item.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hive/hive.dart';

final groceryProvider =
    StateNotifierProvider<GroceryNotifier, List<GroceryItem>>((ref) {
  return GroceryNotifier();
});

class GroceryNotifier extends StateNotifier<List<GroceryItem>> {
  GroceryNotifier() : super([]) {
    loadItems();
  }

  final box = Hive.box<GroceryItem>('groceryBox');

  void loadItems() {
    state = box.values.toList();
  }

  void addItem(GroceryItem item) {
    box.add(item);
    loadItems();
  }

  void updateItem(int index, GroceryItem item) {
    box.putAt(index, item);
    loadItems();
  }

  void deleteItem(int index) {
    box.deleteAt(index);
    loadItems();
  }

  void togglePurchased(int index) {
    final item = box.getAt(index)!;
    item.purchased = !item.purchased;
    item.save();
    loadItems();
  }
  
}

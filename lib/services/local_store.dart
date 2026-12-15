import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/shopping_item.dart';

class LocalStore {
  LocalStore(this._prefs);

  final SharedPreferences _prefs;
  static const _storageKey = 'einkauf_items_v1';
  final _uuid = const Uuid();
  final List<ShoppingItem> items = [];

  Future<void> load() async {
    final raw = _prefs.getString(_storageKey);
    if (raw != null) {
      final decoded = jsonDecode(raw) as List<dynamic>;
      items
        ..clear()
        ..addAll(decoded.map(
          (entry) => ShoppingItem.fromJson(entry as Map<String, dynamic>),
        ));
      return;
    }

    items.addAll([
      ShoppingItem(id: newId(), name: 'Äpfel', emoji: '🍎', category: 'Obst & Gemüse', quantity: 1, unit: 'kg'),
      ShoppingItem(id: newId(), name: 'Milch', emoji: '🥛', category: 'Milchprodukte', quantity: 2, unit: 'Liter'),
      ShoppingItem(id: newId(), name: 'Eier', emoji: '🥚', category: 'Milchprodukte', quantity: 10),
      ShoppingItem(id: newId(), name: 'Brot', emoji: '🍞', category: 'Backwaren'),
    ]);
    await save();
  }

  String newId() => _uuid.v4();

  Future<void> save() async {
    await _prefs.setString(
      _storageKey,
      jsonEncode(items.map((item) => item.toJson()).toList()),
    );
  }

  Future<void> add(ShoppingItem item) async {
    items.add(item);
    await save();
  }

  Future<void> toggle(ShoppingItem item) async {
    item.isDone = !item.isDone;
    await save();
  }

  Future<void> remove(ShoppingItem item) async {
    items.removeWhere((entry) => entry.id == item.id);
    await save();
  }

  Future<void> increment(ShoppingItem item) async {
    item.quantity++;
    await save();
  }

  Future<void> decrement(ShoppingItem item) async {
    if (item.quantity > 1) item.quantity--;
    await save();
  }
}

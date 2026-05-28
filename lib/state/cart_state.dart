import 'package:flutter/foundation.dart';

class CartItem {
  final String id;
  final String name;
  int quantity;

  CartItem({required this.id, required this.name, this.quantity = 0});
}

class CartState extends ChangeNotifier {
  final Map<String, CartItem> _items = {};
  String _storeName = '';
  String _storeWhatsapp = '';

  Map<String, CartItem> get items => Map.unmodifiable(_items);

  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  bool get isEmpty => totalItems == 0;

  String get storeName => _storeName;

  void setCurrentStore({required String name, required String whatsapp}) {
    if (_storeName == name) return;
    _items.clear();
    _storeName = name;
    _storeWhatsapp = whatsapp;
    notifyListeners();
  }

  void increment(String id, String name) {
    _items[id] ??= CartItem(id: id, name: name);
    _items[id]!.quantity++;
    notifyListeners();
  }

  void decrement(String id) {
    if (_items[id] == null || _items[id]!.quantity == 0) return;
    _items[id]!.quantity--;
    if (_items[id]!.quantity == 0) _items.remove(id);
    notifyListeners();
  }

  int getQty(String id) => _items[id]?.quantity ?? 0;

  String buildWhatsAppUrl() {
    final lines = _items.values
        .where((item) => item.quantity > 0)
        .map((item) => '${item.quantity}x ${item.name}')
        .join('\n');
    final message =
        Uri.encodeComponent('Olá! Gostaria de fazer o seguinte pedido:\n\n$lines');
    return 'https://wa.me/55$_storeWhatsapp?text=$message';
  }
}

/// Gun 5: Sepet state yonetimi — urun + beden + renk varyanti.
library;

import 'package:flutter/widgets.dart';

import '../models/product.dart';

class CartItem {
  CartItem({
    required this.product,
    this.size = '',
    this.color = '',
    this.quantity = 1,
  });

  final Product product;
  final String size;
  final String color;
  int quantity;

  String get key => '${product.id}|$size|$color';

  double get lineTotal => product.price * quantity;

  String get variantLabel {
    final List<String> parts = <String>[product.category];
    if (color.isNotEmpty) parts.add('Renk: $color');
    if (size.isNotEmpty) parts.add('Beden: $size');
    return parts.join(' • ');
  }
}

class CartState extends ChangeNotifier {
  final Map<String, CartItem> _items = <String, CartItem>{};

  List<CartItem> get items =>
      List<CartItem>.unmodifiable(_items.values.toList(growable: false));

  int get itemCount => _items.values
      .fold<int>(0, (int sum, CartItem item) => sum + item.quantity);

  double get totalPrice => _items.values.fold<double>(
        0.0,
        (double sum, CartItem item) => sum + item.lineTotal,
      );

  bool get isEmpty => _items.isEmpty;

  void addToCart(
    Product product, {
    String size = '',
    String color = '',
  }) {
    final String key = '${product.id}|$size|$color';
    final CartItem? existing = _items[key];
    if (existing == null) {
      _items[key] = CartItem(product: product, size: size, color: color);
    } else {
      existing.quantity += 1;
    }
    notifyListeners();
  }

  void removeOne(CartItem item) {
    final CartItem? existing = _items[item.key];
    if (existing == null) return;
    if (existing.quantity <= 1) {
      _items.remove(item.key);
    } else {
      existing.quantity -= 1;
    }
    notifyListeners();
  }

  void removeFromCart(CartItem item) {
    if (_items.remove(item.key) != null) {
      notifyListeners();
    }
  }

  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}

class CartScope extends InheritedNotifier<CartState> {
  const CartScope({
    super.key,
    required CartState cart,
    required super.child,
  }) : super(notifier: cart);

  static CartState of(BuildContext context) {
    final CartScope? scope =
        context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope.of called without a CartScope ancestor');
    return scope!.notifier!;
  }

  static CartState read(BuildContext context) {
    final CartScope? scope =
        context.getInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope.read called without a CartScope ancestor');
    return scope!.notifier!;
  }
}

/// Urunun sepete eklenebilmesi icin gerekli varyant secimlerini kontrol eder.
class ProductVariantSelection {
  const ProductVariantSelection({this.size, this.color});

  final String? size;
  final String? color;

  bool isCompleteFor(Product product) {
    if (product.sizes.isNotEmpty && (size == null || size!.isEmpty)) {
      return false;
    }
    if (product.colors.isNotEmpty && (color == null || color!.isEmpty)) {
      return false;
    }
    return true;
  }

  String missingMessageFor(Product product) {
    final List<String> missing = <String>[];
    if (product.colors.isNotEmpty && (color == null || color!.isEmpty)) {
      missing.add('renk');
    }
    if (product.sizes.isNotEmpty && (size == null || size!.isEmpty)) {
      missing.add('beden');
    }
    if (missing.isEmpty) return '';
    return 'Lütfen sepete eklemeden önce ${missing.join(' ve ')} seçin.';
  }

  String successMessageFor(Product product) {
    final List<String> parts = <String>[];
    if (color != null && color!.isNotEmpty) parts.add(color!);
    if (size != null && size!.isNotEmpty) parts.add('$size beden');
    if (parts.isEmpty) return '${product.name} sepete eklendi';
    return '${parts.join(', ')} — ${product.name} sepete eklendi';
  }
}

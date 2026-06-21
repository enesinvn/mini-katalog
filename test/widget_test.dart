// Mini Katalog Uygulamasi - birim testleri.

import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart_state.dart';

void main() {
  group('Product modeli', () {
    test('JSON map\'inden dogru sekilde parse edilir', () {
      final Map<String, dynamic> json = <String, dynamic>{
        'id': 1,
        'name': 'Klasik Beyaz Tisort',
        'category': 'Tisort',
        'price': 199.9,
        'description': 'Pamuklu klasik tisort',
        'imageAsset': 'assets/images/products/tshirt_white.png',
        'imageUrl': '',
        'colors': <String>['Beyaz', 'Siyah'],
        'sizes': <String>['M', 'L'],
      };

      final Product product = Product.fromJson(json);

      expect(product.id, 1);
      expect(product.name, 'Klasik Beyaz Tisort');
      expect(product.price, 199.9);
      expect(product.colors, <String>['Beyaz', 'Siyah']);
      expect(product.sizes, <String>['M', 'L']);
    });

    test('toJson seriallesirme tutarli', () {
      const Product original = Product(
        id: 42,
        name: 'Test',
        category: 'Pantolon',
        price: 99.5,
        description: 'aciklama',
        imageAsset: 'x.png',
      );
      final Product roundTrip = Product.fromJson(original.toJson());
      expect(roundTrip.id, original.id);
      expect(roundTrip.name, original.name);
      expect(roundTrip.price, original.price);
    });

    test('formattedPrice TL formatinda virgul ile dondurur', () {
      const Product p = Product(
        id: 1,
        name: 'X',
        category: 'C',
        price: 1234.5,
        description: '',
        imageAsset: '',
      );
      expect(p.formattedPrice, '1234,50 TL');
    });
  });

  group('CartState', () {
    const Product p1 = Product(
      id: 1,
      name: 'Tisort',
      category: 'Tisort',
      price: 100.0,
      description: '',
      imageAsset: '',
      colors: <String>['Beyaz'],
      sizes: <String>['M', 'L'],
    );
    const Product p2 = Product(
      id: 2,
      name: 'Pantolon',
      category: 'Pantolon',
      price: 250.0,
      description: '',
      imageAsset: '',
      sizes: <String>['32'],
    );

    test('Bos sepet baslangic durumu', () {
      final CartState cart = CartState();
      expect(cart.isEmpty, isTrue);
      expect(cart.itemCount, 0);
      expect(cart.totalPrice, 0.0);
    });

    test('addToCart urun adedini artirir, toplam fiyati gunceller', () {
      final CartState cart = CartState();
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p2, size: '32');

      expect(cart.itemCount, 3);
      expect(cart.totalPrice, 100.0 + 100.0 + 250.0);
      expect(cart.items.length, 2);
    });

    test('addToCart ayni urunun farkli bedenlerini ayri satir tutar', () {
      final CartState cart = CartState();
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p1, size: 'L', color: 'Beyaz');

      expect(cart.itemCount, 2);
      expect(cart.items.length, 2);
    });

    test('addToCart ayni urunun farkli renklerini ayri satir tutar', () {
      final CartState cart = CartState();
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p1, size: 'M', color: 'Siyah');

      expect(cart.itemCount, 2);
      expect(cart.items.length, 2);
    });

    test('removeOne adedi azaltir, sifirda kaldirir', () {
      final CartState cart = CartState();
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      final CartItem item = cart.items.first;
      cart.removeOne(item);
      expect(cart.itemCount, 1);
      cart.removeOne(item);
      expect(cart.isEmpty, isTrue);
    });

    test('removeFromCart bir urunu tamamen siler', () {
      final CartState cart = CartState();
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p2, size: '32');
      final CartItem item =
          cart.items.firstWhere((CartItem i) => i.product.id == p1.id);
      cart.removeFromCart(item);
      expect(cart.itemCount, 1);
      expect(cart.items.length, 1);
      expect(cart.items.first.product.id, p2.id);
    });

    test('clear sepeti tamamen bosaltir', () {
      final CartState cart = CartState();
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p2, size: '32');
      cart.clear();
      expect(cart.isEmpty, isTrue);
      expect(cart.itemCount, 0);
    });

    test('notifyListeners eklemede tetiklenir', () {
      final CartState cart = CartState();
      int notifyCount = 0;
      cart.addListener(() => notifyCount++);
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      cart.addToCart(p1, size: 'M', color: 'Beyaz');
      expect(notifyCount, 2);
    });
  });
}

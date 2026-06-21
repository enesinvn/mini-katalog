/// Gun 4: JSON simulasyonu - rootBundle uzerinden lokal JSON okuma.
///
/// Bu sinif, gercek bir uzak API yerine `assets/data/products.json`
/// dosyasini okuyup parse eder. Bir API katmanini taklit etmesi icin
/// asenkron (`Future`) calisir.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

class ProductRepository {
  const ProductRepository();

  static const String _assetPath = 'assets/data/products.json';

  /// JSON'dan tum urunleri yukler.
  ///
  /// Egitim amaciyla minik bir yapay gecikme eklenmistir; bu sayede
  /// `FutureBuilder` icindeki yukleme gostergesi (CircularProgressIndicator)
  /// gerceklik kazanir.
  Future<List<Product>> loadProducts() async {
    final String raw = await rootBundle.loadString(_assetPath);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((dynamic item) => Product.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }

  /// Verilen [query]'e gore urunleri filtreler. Bos query tum listeyi dondurur.
  /// Arama; ad, kategori ve aciklama uzerinde case-insensitive yapilir.
  List<Product> filter(List<Product> products, String query) {
    final String q = query.trim().toLowerCase();
    if (q.isEmpty) return products;
    return products.where((Product p) {
      return p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q) ||
          p.description.toLowerCase().contains(q);
    }).toList(growable: false);
  }

  /// Kategoriler kumesini dondurur (Set ornegi - Gun 2 mufredati).
  Set<String> categoriesOf(List<Product> products) {
    return products.map((Product p) => p.category).toSet();
  }
}

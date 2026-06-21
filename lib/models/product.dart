/// Gun 4: JSON yapisi ve model sinifi olusturma.
///
/// Bu dosya, katalogdaki bir urunu temsil eden [Product] sinifini ve
/// JSON donusumlerini (fromJson / toJson) icerir. Egitim mufredatinda
/// belirtilen "model sinifi + null safety + collection (List)" konularinin
/// tum ornegidir.
library;

class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final String description;

  /// Yerel asset yolu, ornegin `assets/images/products/tshirt_white.png`.
  final String imageAsset;

  /// Opsiyonel uzak gorsel URL'i. Bos string ise [Image.asset] kullanilir.
  /// Hibrit gorsel stratejisi icin saklanir (ileride kolayca degistirilebilir).
  final String imageUrl;

  final List<String> colors;
  final List<String> sizes;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.imageAsset,
    this.imageUrl = '',
    this.colors = const <String>[],
    this.sizes = const <String>[],
  });

  /// JSON haritasindan [Product] uretir. Eksik alanlar icin guvenli
  /// varsayilanlar saglar; bu sayede null safety korunur.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      category: json['category'] as String? ?? 'Genel',
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String? ?? '',
      imageAsset: json['imageAsset'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      colors: _stringList(json['colors']),
      sizes: _stringList(json['sizes']),
    );
  }

  /// [Product]'i tekrar JSON'a serilestirir. API'ye gondermek veya
  /// yerel depolamak icin kullanilabilir.
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'category': category,
        'price': price,
        'description': description,
        'imageAsset': imageAsset,
        'imageUrl': imageUrl,
        'colors': colors,
        'sizes': sizes,
      };

  /// Fiyati TL formatinda gosterir (ornek: `199,90 TL`).
  String get formattedPrice {
    final String value = price.toStringAsFixed(2).replaceAll('.', ',');
    return '$value TL';
  }

  static List<String> _stringList(Object? raw) {
    if (raw is List) {
      return raw.map((Object? e) => e?.toString() ?? '').toList(growable: false);
    }
    return const <String>[];
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Product && other.id == id);

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Product(id: $id, name: $name, price: $price)';
}

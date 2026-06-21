/// Gun 3 + Gun 5: Urun detayi ekrani.
library;

import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart_state.dart';
import '../widgets/product_image.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  static const String routeName = '/detail';

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? _selectedSize;
  String? _selectedColor;

  ProductVariantSelection get _selection => ProductVariantSelection(
        size: _selectedSize,
        color: _selectedColor,
      );

  void _addToCart(BuildContext context, Product product, CartState cart) {
    if (!_selection.isCompleteFor(product)) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(_selection.missingMessageFor(product)),
            backgroundColor: Colors.orange,
          ),
        );
      return;
    }

    cart.addToCart(
      product,
      size: _selectedSize ?? '',
      color: _selectedColor ?? '',
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(_selection.successMessageFor(product)),
          action: SnackBarAction(
            label: 'Sepete Git',
            onPressed: () => Navigator.of(context).pushNamed('/cart'),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final Object? args = ModalRoute.of(context)?.settings.arguments;
    if (args is! Product) {
      return Scaffold(
        appBar: AppBar(title: const Text('Urun Detayi')),
        body: const Center(
          child: Text('Urun bilgisi bulunamadi.'),
        ),
      );
    }

    final Product product = args;
    final CartState cart = CartScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Urun Detayi'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Sepet',
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () => Navigator.of(context).pushNamed('/cart'),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        children: <Widget>[
          AspectRatio(
            aspectRatio: 1,
            child: Hero(
              tag: 'product-image-${product.id}',
              child: Container(
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(24),
                ),
                clipBehavior: Clip.antiAlias,
                child: ProductImage(
                  imageAsset: product.imageAsset,
                  imageUrl: product.imageUrl,
                  viewKey: '${product.id}',
                  fallbackIconSize: 64,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  product.name,
                  style: text.headlineSmall,
                ),
              ),
              Text(
                product.formattedPrice,
                style: text.titleLarge?.copyWith(color: scheme.primary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              widthFactor: 0,
              child: Text(
                product.category,
                style: TextStyle(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Aciklama', style: text.titleMedium),
          const SizedBox(height: 6),
          Text(product.description, style: text.bodyMedium),
          if (product.colors.isNotEmpty) ...<Widget>[
            const SizedBox(height: 20),
            Row(
              children: <Widget>[
                Text('Renkler', style: text.titleMedium),
                const SizedBox(width: 6),
                Text(
                  '*',
                  style: text.titleMedium?.copyWith(color: scheme.error),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Sepete eklemek için bir renk seçmelisin.',
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: product.colors.map((String color) {
                return ChoiceChip(
                  label: Text(color),
                  selected: _selectedColor == color,
                  onSelected: (_) => setState(() => _selectedColor = color),
                );
              }).toList(growable: false),
            ),
          ],
          if (product.sizes.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                Text('Bedenler', style: text.titleMedium),
                const SizedBox(width: 6),
                Text(
                  '*',
                  style: text.titleMedium?.copyWith(color: scheme.error),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Sepete eklemek için bir beden seçmelisin.',
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: product.sizes.map((String size) {
                return ChoiceChip(
                  label: Text(size),
                  selected: _selectedSize == size,
                  onSelected: (_) => setState(() => _selectedSize = size),
                );
              }).toList(growable: false),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: ElevatedButton.icon(
            icon: const Icon(Icons.add_shopping_cart_rounded),
            label: const Text('Sepete Ekle'),
            onPressed: () => _addToCart(context, product, cart),
          ),
        ),
      ),
    );
  }
}

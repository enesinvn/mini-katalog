/// Gun 5: Sepet ekrani.
///
/// `ListView.builder` ile sepetteki urunler, alt toplam ve adet kontrolu
/// (artir / azalt / sil) gosterilir. State degisiklikleri `CartScope`
/// (InheritedNotifier) uzerinden anlik olarak yansir.
library;

import 'package:flutter/material.dart';

import '../state/cart_state.dart';
import '../widgets/product_image.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const String routeName = '/cart';

  @override
  Widget build(BuildContext context) {
    final CartState cart = CartScope.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepetim'),
        actions: <Widget>[
          if (!cart.isEmpty)
            TextButton.icon(
              onPressed: () {
                cart.clear();
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(content: Text('Sepet bosaltildi')),
                  );
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Temizle'),
            ),
        ],
      ),
      body: cart.isEmpty
          ? _EmptyCart(onShop: () => Navigator.of(context).pop())
          : Column(
              children: <Widget>[
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    itemCount: cart.items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (BuildContext context, int index) {
                      final CartItem item = cart.items[index];
                      return _CartRow(item: item, cart: cart);
                    },
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    border: Border(
                      top: BorderSide(color: scheme.outlineVariant),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text('Toplam', style: text.titleMedium),
                            Text(
                              '${cart.totalPrice.toStringAsFixed(2).replaceAll('.', ',')} TL',
                              style: text.titleLarge?.copyWith(
                                color: scheme.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Bu egitim projesinde odeme adimi simulasyondur.',
                                  ),
                                ),
                              );
                          },
                          icon: const Icon(Icons.lock_outline),
                          label: const Text('Ödemeye Geç (Simülasyon)'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

/// Gun 2: ListTile + Card kullanim ornegi.
///
/// Card icine yerlestirilmis bir ListTile; leading'de urun gorseli,
/// title'da ad, subtitle'da kategori + adet kontrolu, trailing'de fiyat
/// ve kaldir butonu bulunur.
class _CartRow extends StatelessWidget {
  const _CartRow({required this.item, required this.cart});

  final CartItem item;
  final CartState cart;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: Column(
        children: <Widget>[
          ListTile(
            contentPadding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 56,
                height: 56,
                color: scheme.surfaceContainerHighest,
                child: ProductImage(
                  imageAsset: item.product.imageAsset,
                  imageUrl: item.product.imageUrl,
                  viewKey: '${item.product.id}-cart',
                  fallbackIconSize: 28,
                ),
              ),
            ),
            title: Text(
              item.product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              item.variantLabel,
              style: TextStyle(
                fontSize: 12,
                color: scheme.onSurfaceVariant,
              ),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  '${item.lineTotal.toStringAsFixed(2).replaceAll('.', ',')} TL',
                  style: text.bodyMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  tooltip: 'Kaldir',
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () => cart.removeFromCart(item),
                  icon: const Icon(Icons.close_rounded, size: 18),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(78, 0, 12, 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () => cart.removeOne(item),
                      icon: const Icon(Icons.remove, size: 18),
                    ),
                    Text('${item.quantity}', style: text.titleSmall),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () => cart.addToCart(
                            item.product,
                            size: item.size,
                            color: item.color,
                          ),
                      icon: const Icon(Icons.add, size: 18),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart({required this.onShop});

  final VoidCallback onShop;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.shopping_bag_outlined,
              size: 72,
              color: scheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              'Sepetin bos',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              'Begendigin urunleri sepete ekleyebilirsin.',
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onShop,
              icon: const Icon(Icons.storefront_outlined),
              label: const Text('Alisverise Basla'),
            ),
          ],
        ),
      ),
    );
  }
}

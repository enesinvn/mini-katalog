/// Ana sayfada sepete ekle tusuna basildiginda beden/renk secimi alt sayfasi.
library;

import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/cart_state.dart';

Future<void> showVariantSelectionAndAddToCart(
  BuildContext context, {
  required Product product,
  required CartState cart,
}) async {
  if (product.sizes.isEmpty && product.colors.isEmpty) {
    cart.addToCart(product);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} sepete eklendi'),
          duration: const Duration(milliseconds: 1400),
        ),
      );
    return;
  }

  final ProductVariantSelection? selection =
      await showModalBottomSheet<ProductVariantSelection>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (BuildContext sheetContext) {
      return _VariantSelectionSheet(product: product);
    },
  );

  if (selection == null || !context.mounted) return;

  cart.addToCart(
    product,
    size: selection.size ?? '',
    color: selection.color ?? '',
  );
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(selection.successMessageFor(product)),
        duration: const Duration(milliseconds: 1400),
      ),
    );
}

class _VariantSelectionSheet extends StatefulWidget {
  const _VariantSelectionSheet({required this.product});

  final Product product;

  @override
  State<_VariantSelectionSheet> createState() => _VariantSelectionSheetState();
}

class _VariantSelectionSheetState extends State<_VariantSelectionSheet> {
  String? _selectedSize;
  String? _selectedColor;

  ProductVariantSelection get _selection => ProductVariantSelection(
        size: _selectedSize,
        color: _selectedColor,
      );

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final Product product = widget.product;
    final bool canAdd = _selection.isCompleteFor(product);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          12,
          20,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: scheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Sepete Ekle',
              style: text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              product.name,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            if (product.colors.isNotEmpty) ...<Widget>[
              const SizedBox(height: 16),
              const _SectionTitle(title: 'Renk', required: true),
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
              const _SectionTitle(title: 'Beden', required: true),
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
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: canAdd
                  ? () => Navigator.of(context).pop(_selection)
                  : null,
              icon: const Icon(Icons.add_shopping_cart_rounded),
              label: const Text('Sepete Ekle'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.required});

  final String title;
  final bool required;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
        if (required) ...<Widget>[
          const SizedBox(width: 4),
          Text('*', style: text.titleSmall?.copyWith(color: scheme.error)),
        ],
      ],
    );
  }
}

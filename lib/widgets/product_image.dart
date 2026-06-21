/// Urun gorseli: asset veya ag URL (web'de CORS sorunu olmadan).
library;

import 'package:flutter/material.dart';

import 'product_image_web.dart'
    if (dart.library.io) 'product_image_io.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.imageAsset,
    required this.imageUrl,
    required this.viewKey,
    this.fit = BoxFit.cover,
    this.fallbackIconSize = 48,
  });

  final String imageAsset;
  final String imageUrl;
  final String viewKey;
  final BoxFit fit;
  final double fallbackIconSize;

  @override
  Widget build(BuildContext context) {
    final Widget fallback = Center(
      child: Icon(Icons.image_outlined, size: fallbackIconSize, color: Colors.black26),
    );

    if (imageUrl.isNotEmpty) {
      return buildNetworkProductImage(
        url: imageUrl,
        viewKey: viewKey,
        fit: fit,
        fallback: fallback,
      );
    }

    if (imageAsset.isNotEmpty) {
      return Image.asset(
        imageAsset,
        fit: fit,
        errorBuilder: (_, __, ___) => fallback,
      );
    }

    return fallback;
  }
}

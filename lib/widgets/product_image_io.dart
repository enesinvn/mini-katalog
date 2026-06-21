import 'package:flutter/material.dart';

Widget buildNetworkProductImage({
  required String url,
  required String viewKey,
  required BoxFit fit,
  required Widget fallback,
}) {
  return Image.network(
    url,
    fit: fit,
    errorBuilder: (_, __, ___) => fallback,
    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? progress) {
      if (progress == null) return child;
      return Center(
        child: CircularProgressIndicator(
          value: progress.expectedTotalBytes != null
              ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
              : null,
        ),
      );
    },
  );
}

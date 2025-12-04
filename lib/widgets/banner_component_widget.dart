// lib/widgets/banner_component_widget.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/page_schema.dart';

class BannerComponentWidget extends StatelessWidget {
  final BannerComponentModel model;

  const BannerComponentWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(model.padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(model.radius),
        child: Container(
          height: model.height,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
          ),
          child: CachedNetworkImage(
            imageUrl: model.image,
            fit: BoxFit.cover,
            placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            errorWidget: (context, url, error) => const Center(
              child: Icon(Icons.broken_image),
            ),
          ),
        ),
      ),
    );
  }
}

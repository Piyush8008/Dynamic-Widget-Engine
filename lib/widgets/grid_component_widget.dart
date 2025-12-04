// lib/widgets/grid_component_widget.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/page_schema.dart';

class GridComponentWidget extends StatelessWidget {
  final GridComponentModel model;

  const GridComponentWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(model.padding),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: model.images.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: model.columns,
          crossAxisSpacing: model.spacing,
          mainAxisSpacing: model.spacing,
        ),
        itemBuilder: (context, index) {
          final url = model.images[index];
          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
              ),
              child: CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.cover,
                placeholder: (context, u) => const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                errorWidget: (context, u, e) => const Center(
                  child: Icon(Icons.broken_image),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

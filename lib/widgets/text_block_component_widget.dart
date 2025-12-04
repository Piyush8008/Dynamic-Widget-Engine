// lib/widgets/text_block_component_widget.dart
import 'package:flutter/material.dart';

import '../models/page_schema.dart';

class TextBlockComponentWidget extends StatelessWidget {
  final TextComponentModel model;

  const TextBlockComponentWidget({super.key, required this.model});

  TextAlign _mapAlign(String align) {
    switch (align.toLowerCase()) {
      case 'center':
        return TextAlign.center;
      case 'right':
        return TextAlign.right;
      case 'justify':
        return TextAlign.justify;
      case 'left':
      default:
        return TextAlign.left;
    }
  }

  FontWeight _mapWeight(String weight) {
    switch (weight.toLowerCase()) {
      case 'bold':
        return FontWeight.bold;
      case 'w600':
        return FontWeight.w600;
      case 'w500':
        return FontWeight.w500;
      case 'light':
        return FontWeight.w300;
      default:
        return FontWeight.normal;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(model.padding),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          model.value,
          textAlign: _mapAlign(model.align),
          style: TextStyle(
            fontSize: model.size,
            fontWeight: _mapWeight(model.weight),
            // In a real app we could map model.font to a TextStyle / fontFamily
          ),
        ),
      ),
    );
  }
}

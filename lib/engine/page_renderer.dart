// lib/engine/page_renderer.dart
import 'package:flutter/material.dart';

import '../models/page_schema.dart';
import 'widget_factory.dart';

class PageRenderer extends StatelessWidget {
  final PageSchema page;

  const PageRenderer({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: page.components.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final component = page.components[index];
        final widget = WidgetFactory.buildComponent(component);

        // Wrap each in a small fade-in animation for smoothness
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: widget,
        );
      },
    );
  }
}

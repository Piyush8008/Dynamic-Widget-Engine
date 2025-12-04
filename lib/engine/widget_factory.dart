// lib/engine/widget_factory.dart
import 'package:flutter/material.dart';

import '../models/page_schema.dart';
import '../widgets/banner_component_widget.dart';
import '../widgets/carousel_component_widget.dart';
import '../widgets/grid_component_widget.dart';
import '../widgets/video_component_widget.dart';
import '../widgets/text_block_component_widget.dart';

class WidgetFactory {
  static Widget buildComponent(BaseComponentModel model) {
    switch (model.type) {
      case ComponentType.banner:
        return BannerComponentWidget(model: model as BannerComponentModel);
      case ComponentType.carousel:
        return CarouselComponentWidget(model: model as CarouselComponentModel);
      case ComponentType.grid:
        return GridComponentWidget(model: model as GridComponentModel);
      case ComponentType.video:
        return VideoComponentWidget(model: model as VideoComponentModel);
      case ComponentType.text:
        return TextBlockComponentWidget(model: model as TextComponentModel);
    }
  }
}

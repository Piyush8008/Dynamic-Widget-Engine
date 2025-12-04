// test/widget_factory_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dynamic_widget_engine/models/page_schema.dart';
import 'package:dynamic_widget_engine/engine/widget_factory.dart';
import 'package:dynamic_widget_engine/widgets/banner_component_widget.dart';
import 'package:dynamic_widget_engine/widgets/carousel_component_widget.dart';
import 'package:dynamic_widget_engine/widgets/grid_component_widget.dart';
import 'package:dynamic_widget_engine/widgets/video_component_widget.dart';
import 'package:dynamic_widget_engine/widgets/text_block_component_widget.dart';

void main() {
  Widget _wrap(Widget child) {
    // Minimal wrapper to allow widgetType checks in widget tests
    return MaterialApp(
      home: Scaffold(body: child),
    );
  }

  testWidgets('WidgetFactory builds BannerComponentWidget from banner model',
          (tester) async {
        final model = BannerComponentModel(
          image: 'https://example.com/banner.png',
          height: 180,
          radius: 12,
          padding: 16,
        );

        final widget = WidgetFactory.buildComponent(model);

        await tester.pumpWidget(_wrap(widget));

        expect(find.byType(BannerComponentWidget), findsOneWidget);
      });

  testWidgets('WidgetFactory builds CarouselComponentWidget from carousel model',
          (tester) async {
        final model = CarouselComponentModel(
          images: const [
            'https://example.com/c1.png',
            'https://example.com/c2.png',
          ],
          height: 200,
          autoPlay: true,
          padding: 12,
        );

        final widget = WidgetFactory.buildComponent(model);

        await tester.pumpWidget(_wrap(widget));

        expect(find.byType(CarouselComponentWidget), findsOneWidget);
      });

  testWidgets('WidgetFactory builds GridComponentWidget from grid model',
          (tester) async {
        final model = GridComponentModel(
          images: const [
            'https://example.com/g1.png',
            'https://example.com/g2.png',
            'https://example.com/g3.png',
          ],
          columns: 3,
          spacing: 8,
          padding: 16,
        );

        final widget = WidgetFactory.buildComponent(model);

        await tester.pumpWidget(_wrap(widget));

        expect(find.byType(GridComponentWidget), findsOneWidget);
      });

  testWidgets('WidgetFactory builds VideoComponentWidget from video model',
          (tester) async {
        final model = VideoComponentModel(
          url: 'https://example.com/video.mp4',
          autoPlay: false,
          loop: false,
          height: 200,
          padding: 12,
        );

        final widget = WidgetFactory.buildComponent(model);

        await tester.pumpWidget(_wrap(widget));

        expect(find.byType(VideoComponentWidget), findsOneWidget);
      });

  testWidgets('WidgetFactory builds TextBlockComponentWidget from text model',
          (tester) async {
        final model = TextComponentModel(
          value: 'Hello',
          size: 20,
          font: 'default',
          weight: 'bold',
          align: 'center',
          padding: 16,
        );

        final widget = WidgetFactory.buildComponent(model);

        await tester.pumpWidget(_wrap(widget));

        expect(find.byType(TextBlockComponentWidget), findsOneWidget);
      });
}

// lib/models/page_schema.dart
import 'dart:convert';

enum ComponentType {
  banner,
  carousel,
  grid,
  video,
  text,
}

ComponentType componentTypeFromString(String type) {
  switch (type) {
    case 'banner':
      return ComponentType.banner;
    case 'carousel':
      return ComponentType.carousel;
    case 'grid':
      return ComponentType.grid;
    case 'video':
      return ComponentType.video;
    case 'text':
      return ComponentType.text;
    default:
      throw ArgumentError('Unknown component type: $type');
  }
}

class PageSchema {
  final List<BaseComponentModel> components;

  PageSchema({required this.components});

  factory PageSchema.fromJson(Map<String, dynamic> json) {
    final page = json['page'] as Map<String, dynamic>;
    final componentsJson = page['components'] as List<dynamic>;

    final components = componentsJson
        .map(
          (raw) => BaseComponentModel.fromJson(
        raw as Map<String, dynamic>,
      ),
    )
        .toList();

    return PageSchema(components: components);
  }

  static PageSchema fromJsonString(String jsonString) {
    final map = json.decode(jsonString) as Map<String, dynamic>;
    return PageSchema.fromJson(map);
  }
}

abstract class BaseComponentModel {
  final ComponentType type;
  final double padding;

  BaseComponentModel({
    required this.type,
    required this.padding,
  });

  factory BaseComponentModel.fromJson(Map<String, dynamic> json) {
    final typeStr = json['type'] as String;
    final padding = (json['padding'] ?? 0).toDouble();

    switch (typeStr) {
      case 'banner':
        return BannerComponentModel.fromJson(json, padding);
      case 'carousel':
        return CarouselComponentModel.fromJson(json, padding);
      case 'grid':
        return GridComponentModel.fromJson(json, padding);
      case 'video':
        return VideoComponentModel.fromJson(json, padding);
      case 'text':
        return TextComponentModel.fromJson(json, padding);
      default:
        throw ArgumentError('Unknown component type: $typeStr');
    }
  }
}

class BannerComponentModel extends BaseComponentModel {
  final String image;
  final double height;
  final double radius;

  BannerComponentModel({
    required this.image,
    required this.height,
    required this.radius,
    required double padding,
  }) : super(type: ComponentType.banner, padding: padding);

  factory BannerComponentModel.fromJson(
      Map<String, dynamic> json, double padding) {
    return BannerComponentModel(
      image: json['image'] as String,
      height: (json['height'] ?? 180).toDouble(),
      radius: (json['radius'] ?? 12).toDouble(),
      padding: padding,
    );
  }
}

class CarouselComponentModel extends BaseComponentModel {
  final List<String> images;
  final double height;
  final bool autoPlay;

  CarouselComponentModel({
    required this.images,
    required this.height,
    required this.autoPlay,
    required double padding,
  }) : super(type: ComponentType.carousel, padding: padding);

  factory CarouselComponentModel.fromJson(
      Map<String, dynamic> json, double padding) {
    final rawImages = json['images'] as List<dynamic>;
    return CarouselComponentModel(
      images: rawImages.map((e) => e.toString()).toList(),
      height: (json['height'] ?? 220).toDouble(),
      autoPlay: (json['autoPlay'] ?? false) as bool,
      padding: padding,
    );
  }
}

class GridComponentModel extends BaseComponentModel {
  final List<String> images;
  final int columns;
  final double spacing;

  GridComponentModel({
    required this.images,
    required this.columns,
    required this.spacing,
    required double padding,
  }) : super(type: ComponentType.grid, padding: padding);

  factory GridComponentModel.fromJson(
      Map<String, dynamic> json, double padding) {
    final rawImages = json['images'] as List<dynamic>;
    return GridComponentModel(
      images: rawImages.map((e) => e.toString()).toList(),
      columns: (json['columns'] ?? 2) as int,
      spacing: (json['spacing'] ?? 8).toDouble(),
      padding: padding,
    );
  }
}

class VideoComponentModel extends BaseComponentModel {
  final String url;
  final bool autoPlay;
  final bool loop;
  final double height;

  VideoComponentModel({
    required this.url,
    required this.autoPlay,
    required this.loop,
    required this.height,
    required double padding,
  }) : super(type: ComponentType.video, padding: padding);

  factory VideoComponentModel.fromJson(
      Map<String, dynamic> json, double padding) {
    return VideoComponentModel(
      url: json['url'] as String,
      autoPlay: (json['autoPlay'] ?? false) as bool,
      loop: (json['loop'] ?? false) as bool,
      height: (json['height'] ?? 200).toDouble(),
      padding: padding,
    );
  }
}

class TextComponentModel extends BaseComponentModel {
  final String value;
  final double size;
  final String? font;
  final String weight;
  final String align;

  TextComponentModel({
    required this.value,
    required this.size,
    required this.font,
    required this.weight,
    required this.align,
    required double padding,
  }) : super(type: ComponentType.text, padding: padding);

  factory TextComponentModel.fromJson(
      Map<String, dynamic> json, double padding) {
    return TextComponentModel(
      value: json['value'] as String,
      size: (json['size'] ?? 16).toDouble(),
      font: json['font']?.toString(),
      weight: (json['weight'] ?? 'normal').toString(),
      align: (json['align'] ?? 'left').toString(),
      padding: padding,
    );
  }
}

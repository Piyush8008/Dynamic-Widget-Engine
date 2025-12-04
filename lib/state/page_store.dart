// lib/state/page_store.dart
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

import '../models/page_schema.dart';

class PageStore extends ChangeNotifier {
  PageSchema? _page;
  String? _error;
  bool _isLoading = false;

  PageSchema? get page => _page;
  String? get error => _error;
  bool get isLoading => _isLoading;

  Future<void> loadFromAsset(String assetPath) async {
    _setLoading(true);
    try {
      final jsonString = await rootBundle.loadString(assetPath);
      final parsed = PageSchema.fromJsonString(jsonString);
      _page = parsed;
      _error = null;
    } catch (e) {
      _error = 'Error loading asset: $e';
      _page = null;
    } finally {
      _setLoading(false);
    }
  }

  void loadFromString(String jsonString) {
    _setLoading(true);
    try {
      final parsed = PageSchema.fromJsonString(jsonString);
      _page = parsed;
      _error = null;
    } catch (e) {
      _error = 'Invalid JSON: $e';
      _page = null;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}

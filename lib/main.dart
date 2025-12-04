// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'engine/page_renderer.dart';
import 'state/page_store.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DynamicWidgetEngineApp());
}

class DynamicWidgetEngineApp extends StatelessWidget {
  const DynamicWidgetEngineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PageStore()..loadFromAsset('assets/page.json'),
      child: MaterialApp(
        title: 'Dynamic Widget Engine',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF8F5FF),
        ),
        home: const DynamicPageScreen(),
      ),
    );
  }
}

class DynamicPageScreen extends StatefulWidget {
  const DynamicPageScreen({super.key});

  @override
  State<DynamicPageScreen> createState() => _DynamicPageScreenState();
}

class _DynamicPageScreenState extends State<DynamicPageScreen> {
  late TextEditingController _jsonController;

  @override
  void initState() {
    super.initState();
    _jsonController = TextEditingController();
    // Optional: you could prefill this later with the asset JSON string if you want
  }

  @override
  void dispose() {
    _jsonController.dispose();
    super.dispose();
  }

  void _applyJson(BuildContext context) {
    final store = context.read<PageStore>();
    store.loadFromString(_jsonController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<PageStore>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dynamic Page'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // JSON input area
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    spreadRadius: 0,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                    color: Colors.black.withOpacity(0.04),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Page JSON',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 90,
                    child: TextField(
                      controller: _jsonController,
                      maxLines: null,
                      expands: true,
                      style: const TextStyle(fontSize: 12),
                      decoration: const InputDecoration(
                        hintText:
                        'Paste or edit JSON here, then tap Render Page',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton.icon(
                      onPressed: () => _applyJson(context),
                      icon: const Icon(Icons.play_arrow_rounded, size: 18),
                      label: const Text('Render Page'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Dynamic rendered page
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _buildBody(store),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(PageStore store) {
    if (store.isLoading && store.page == null && store.error == null) {
      return const Center(
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    if (store.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Text(
            store.error!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.redAccent,
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    if (store.page == null) {
      return const Center(
        child: Text('No page data'),
      );
    }

    return PageRenderer(page: store.page!);
  }
}

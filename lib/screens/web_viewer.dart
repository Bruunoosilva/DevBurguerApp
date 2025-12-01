import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:webview_flutter/webview_flutter.dart';

class WebViewer extends StatefulWidget {
  final String assetPath;
  const WebViewer({super.key, this.assetPath = 'assets/www/index.html'});

  @override
  State<WebViewer> createState() => _WebViewerState();
}

class _WebViewerState extends State<WebViewer> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _isLoading = true),
          onPageFinished: (_) => setState(() => _isLoading = false),
          onNavigationRequest: (req) => NavigationDecision.navigate,
        ),
      );
    _loadLocalHtml();
  }

  Future<void> _loadLocalHtml() async {
    try {
      final html = await rootBundle.loadString(widget.assetPath);
      String baseUrl = 'about:blank';
      if (Platform.isAndroid) {
        final folder = widget.assetPath.substring(0, widget.assetPath.lastIndexOf('/') + 1);
        baseUrl = 'file:///android_asset/flutter_assets/$folder';
      } else if (Platform.isIOS) {
        final folder = widget.assetPath.substring(0, widget.assetPath.lastIndexOf('/') + 1);
        baseUrl = 'file://${Uri.encodeFull(folder)}';
      }
      await _controller.loadHtmlString(html, baseUrl: baseUrl);
    } catch (e) {
      try {
        await _controller.loadFlutterAsset(widget.assetPath);
      } catch (_) {
        final errorHtml = '<html><body><h3>Erro ao carregar o conteúdo local.</h3><p>$e</p></body></html>';
        await _controller.loadHtmlString(errorHtml, baseUrl: 'about:blank');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Website original'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => _controller.reload()),
        ],
      ),
      // substitui Container desnecessário por DecoratedBox para aplicar gradiente
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFD54F), Color(0xFFFFB300)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading) const Center(child: CircularProgressIndicator()),
          ],
        ),
      ),
    );
  }
}

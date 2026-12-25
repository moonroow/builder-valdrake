import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'config/build_config.dart';

void main() => runApp(const BuilderApp());

class BuilderApp extends StatelessWidget {
  const BuilderApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: BuildConfig.appName,
      home: const WebViewPage(),
    );
  }
}

class WebViewPage extends StatefulWidget {
  const WebViewPage({super.key});
  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final WebViewController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(BuildConfig.website.isNotEmpty
          ? BuildConfig.website
          : 'https://example.com'));
  }

  @override
  Widget build(BuildContext context) => Scaffold(body: WebViewWidget(controller: _ctrl));
}

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class EmbeddedFlyerView extends StatefulWidget {
  const EmbeddedFlyerView({super.key, required this.url});

  final String url;

  @override
  State<EmbeddedFlyerView> createState() => _EmbeddedFlyerViewState();
}

class _EmbeddedFlyerViewState extends State<EmbeddedFlyerView> {
  late final WebViewController _controller;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            if (mounted) setState(() {
              _loading = true;
              _error = null;
            });
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _loading = false);
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame == true && mounted) {
              setState(() {
                _loading = false;
                _error = error.description;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        WebViewWidget(controller: _controller),
        if (_loading)
          const IgnorePointer(
            child: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF4C9E91),
              ),
            ),
          ),
        if (_error != null)
          Container(
            color: const Color(0xFF173B3D),
            alignment: Alignment.center,
            padding: const EdgeInsets.all(24),
            child: Text(
              'Die Prospekte konnten nicht geladen werden.\n\n$_error',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFFF3E9D7)),
            ),
          ),
      ],
    );
  }
}

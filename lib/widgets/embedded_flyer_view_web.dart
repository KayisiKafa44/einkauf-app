import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

int _nextFlyerViewId = 0;

class EmbeddedFlyerView extends StatefulWidget {
  const EmbeddedFlyerView({super.key, required this.url});

  final String url;

  @override
  State<EmbeddedFlyerView> createState() => _EmbeddedFlyerViewState();
}

class _EmbeddedFlyerViewState extends State<EmbeddedFlyerView> {
  late final String _viewType;

  @override
  void initState() {
    super.initState();
    _viewType = 'embedded-flyer-view-${_nextFlyerViewId++}';

    final frame = web.HTMLIFrameElement()
      ..src = widget.url
      ..title = 'Aktuelle Prospekte in Österreich'
      ..style.border = '0'
      ..style.width = '100%'
      ..style.height = '100%'
      ..style.backgroundColor = '#FFFFFF';

    frame.setAttribute('loading', 'eager');
    frame.setAttribute('referrerpolicy', 'strict-origin-when-cross-origin');
    frame.setAttribute('allow', 'geolocation; fullscreen');

    ui_web.platformViewRegistry.registerViewFactory(
      _viewType,
      (int viewId) => frame,
    );
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewType);
  }
}

import 'package:flutter/material.dart';

class EmbeddedFlyerView extends StatelessWidget {
  const EmbeddedFlyerView({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Der integrierte Prospekt-Viewer ist auf dieser Plattform noch nicht verfügbar.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

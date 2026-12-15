import 'package:flutter/material.dart';

class EmbeddedFlyerView extends StatelessWidget {
  const EmbeddedFlyerView({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF173B3D),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: const Color(0xFF21494A),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: Color(0xFF7ED2B6),
                size: 36,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Prospekte können hier noch nicht eingebettet werden',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFF3E9D7),
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Die Marktguru-Seite ist erreichbar, liefert in dieser Safari-Webansicht aber keinen sichtbaren Inhalt im eingebetteten Fenster. Das lässt sich nicht durch eine Änderung am Layout beheben.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFD5E3DC),
                fontSize: 13,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: const Color(0xFF21494A),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF376464)),
              ),
              child: const Text(
                'Für die gewünschte Ansicht brauchen wir entweder eine Freigabe bzw. Datenanbindung von Marktguru oder eine native iOS-/Android-App mit eigenem WebView. Die native WebView-Variante ist im Projekt bereits vorbereitet, muss aber noch als echte Handy-App gebaut und getestet werden.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFF3E9D7),
                  fontSize: 12,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

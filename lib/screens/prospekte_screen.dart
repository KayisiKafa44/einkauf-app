import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class _FlyerSource {
  const _FlyerSource({
    required this.name,
    required this.initials,
    required this.description,
    required this.url,
    required this.color,
    this.regionNote,
  });

  final String name;
  final String initials;
  final String description;
  final String url;
  final Color color;
  final String? regionNote;
}

const _sources = <_FlyerSource>[
  _FlyerSource(
    name: 'BILLA',
    initials: 'B',
    description: 'Flugblatt und Wochenaktionen',
    url: 'https://www.billa.at/unsere-aktionen/flugblatt',
    color: Color(0xFFE30613),
  ),
  _FlyerSource(
    name: 'HOFER',
    initials: 'H',
    description: 'Aktuelles HOFER-Flugblatt',
    url: 'https://www.hofer.at/flugblatt',
    color: Color(0xFF173B75),
  ),
  _FlyerSource(
    name: 'SPAR',
    initials: 'S',
    description: 'SPAR, EUROSPAR und INTERSPAR',
    url: 'https://www.spar.at/aktionen',
    color: Color(0xFF087A3D),
    regionNote: 'Bundesland und Marktart auf der Händlerseite auswählen.',
  ),
  _FlyerSource(
    name: 'Lidl',
    initials: 'L',
    description: 'Flugblätter und Sonderprospekte',
    url: 'https://www.lidl.at/c/flugblatt/s10012330',
    color: Color(0xFF0050AA),
  ),
  _FlyerSource(
    name: 'PENNY',
    initials: 'P',
    description: 'Aktuelles PENNY-Flugblatt',
    url: 'https://www.penny.at/flugblatt',
    color: Color(0xFFE30613),
  ),
  _FlyerSource(
    name: 'MPREIS',
    initials: 'M',
    description: 'MPREIS-Flugblatt und Aktionen',
    url: 'https://www.mpreis.at/aktionen/flugblatt',
    color: Color(0xFFD52B32),
    regionNote: 'Das passende Bundesland auswählen.',
  ),
  _FlyerSource(
    name: 'MAXIMARKT',
    initials: 'MAXI',
    description: 'Flugblatt, Beilagen und Magazine',
    url: 'https://www.maximarkt.at/frontend/angebote/aktuelles_flugblatt',
    color: Color(0xFFDB7B20),
    regionNote: 'Gegebenenfalls zuerst deinen Markt festlegen.',
  ),
  _FlyerSource(
    name: 'BIPA',
    initials: 'B',
    description: 'Drogerie-Flugblatt und Aktionen',
    url: 'https://www.bipa.at/cp/aktionen',
    color: Color(0xFFCA247A),
  ),
];

class ProspekteScreen extends StatelessWidget {
  const ProspekteScreen({super.key});

  Future<void> _openSource(BuildContext context, _FlyerSource source) async {
    try {
      final opened = await launchUrl(
        Uri.parse(source.url),
        webOnlyWindowName: '_blank',
      );
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Die Händlerseite konnte nicht geöffnet werden.'),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Die Händlerseite konnte nicht geöffnet werden.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 3 : 2;
        return ListView(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: const Color(0xFF21494A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF376464)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.bolt, color: Color(0xFF7ED2B6), size: 20),
                      SizedBox(width: 7),
                      Text(
                        'ÖSTERREICHISCHE HÄNDLER',
                        style: TextStyle(
                          color: Color(0xFFB5D2CA),
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Aktuelle Prospekte',
                    style: TextStyle(
                      color: Color(0xFFF3E9D7),
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Öffne das Flugblatt direkt beim Händler. So wird immer die Ausgabe geladen, die dort gerade veröffentlicht ist – statt einer gespeicherten alten PDF.',
                    style: TextStyle(
                      color: Color(0xFFD5E3DC),
                      height: 1.4,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _sources.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.08,
              ),
              itemBuilder: (context, index) {
                final source = _sources[index];
                return Material(
                  color: const Color(0xFF21494A),
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => _openSource(context, source),
                    child: Container(
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF376464)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 19,
                                backgroundColor: source.color,
                                child: Text(
                                  source.initials,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              const Icon(
                                Icons.open_in_new,
                                color: Color(0xFFB5D2CA),
                                size: 18,
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            source.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFFF3E9D7),
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            source.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFFD5E3DC),
                              fontSize: 11,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 9),
                          const Row(
                            children: [
                              Icon(
                                Icons.wifi,
                                color: Color(0xFF7ED2B6),
                                size: 13,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Live beim Händler',
                                style: TextStyle(
                                  color: Color(0xFF7ED2B6),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1B4143),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Color(0xFFB5D2CA),
                    size: 19,
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'Hinweis: Manche Prospekte unterscheiden sich je nach Bundesland oder Filiale. Bei SPAR, MPREIS und MAXIMARKT kannst du die passende Region bzw. deinen Markt auf der Händlerseite wählen. Preise und Gültigkeit bestätigt immer der Händler.',
                      style: TextStyle(
                        color: Color(0xFFD5E3DC),
                        fontSize: 11,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

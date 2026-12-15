import 'package:flutter/material.dart';
import '../widgets/embedded_flyer_view.dart';

class ProspekteScreen extends StatelessWidget {
  const ProspekteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(15, 9, 15, 10),
          color: const Color(0xFF21494A),
          child: const Row(
            children: [
              Icon(Icons.bolt, color: Color(0xFF7ED2B6), size: 17),
              SizedBox(width: 7),
              Expanded(
                child: Text(
                  'Aktuelle österreichische Prospekte',
                  style: TextStyle(
                    color: Color(0xFFF3E9D7),
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
              Text(
                'LIVE',
                style: TextStyle(
                  color: Color(0xFF7ED2B6),
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ClipRect(
            child: const EmbeddedFlyerView(
              url: 'https://www.marktguru.at/prospekte',
            ),
          ),
        ),
      ],
    );
  }
}

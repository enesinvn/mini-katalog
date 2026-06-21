/// Gun 2: Container + margin + padding + Column + ListTile + Card ornekleri.
///
/// Egitim mufredatinin 8. boluemundeki "Beklenen Sonuclar ve Ogrenci
/// Kazanimlari" maddelerini gosterimde tutar. Ayrica Drawer'dan erisilen
/// "Hakkinda" ekrani gorevini ustlenir.
library;

import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const String routeName = '/about';

  static const List<String> _learningOutcomes = <String>[
    'Flutter\'in temel mimarisini anlama',
    'Widget agaci ve UI mantigini kavrama',
    'Sayfalar arasi gecis (Navigator)',
    'Route Arguments ile veri tasima',
    'JSON modeli + fromJson / toJson',
    'GridView ile kart tabanli liste',
    'Basit state guncelleme (Sepet)',
    'Asset yonetimi (gorseller, JSON)',
  ];

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Hakkında')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: <Widget>[
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: <Color>[
                  scheme.primary,
                  scheme.primary.withValues(alpha: 0.75),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(Icons.school_outlined,
                    color: scheme.onPrimary, size: 32),
                const SizedBox(height: 10),
                Text(
                  'Mini Katalog Uygulamasi',
                  style: text.titleLarge?.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '5 gunluk Flutter egitiminin sonunda gelistirilen mini katalog projesi.',
                  style: TextStyle(
                    color: scheme.onPrimary.withValues(alpha: 0.92),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Text('Teknik Detaylar', style: text.titleMedium),
          ),
          const Card(
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: Icon(Icons.flutter_dash),
                  title: Text('Flutter'),
                  subtitle: Text('3.44.2 (stable)'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.code),
                  title: Text('Dart'),
                  subtitle: Text('3.12.2'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.palette_outlined),
                  title: Text('Tema'),
                  subtitle: Text('Material 3'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.inventory_2_outlined),
                  title: Text('Ek paket'),
                  subtitle: Text('Yok (sadece material.dart)'),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 18, bottom: 8),
            child: Text('Ogrenci Kazanimlari', style: text.titleMedium),
          ),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: _learningOutcomes
                    .map(
                      (String item) => ListTile(
                        dense: true,
                        leading: Icon(Icons.check_circle_outline,
                            color: scheme.primary),
                        title: Text(item),
                      ),
                    )
                    .toList(growable: false),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'Egitim Projesi · 2026',
              style: TextStyle(
                color: scheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

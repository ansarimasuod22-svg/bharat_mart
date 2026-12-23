import 'package:flutter/material.dart';

void main() {
  runApp(const BharatMartApp());
}

class BharatMartApp extends StatefulWidget {
  const BharatMartApp({super.key});

  @override
  State<BharatMartApp> createState() => _BharatMartAppState();
}

class _BharatMartAppState extends State<BharatMartApp> {
  String _role = 'buyer';
  String _lang = 'hinglish';

  String _t(String en, String hi, String hinglish) {
    if (_lang == 'en') return en;
    if (_lang == 'hi') return hi;
    return hinglish;
  }

  @override
  Widget build(BuildContext context) {
    final isSeller = _role == 'seller';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bharat Mart',
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Bharat Mart'),
          actions: [
            PopupMenuButton<String>(
              initialValue: _lang,
              onSelected: (v) => setState(() => _lang = v),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'hinglish', child: Text('Hinglish')),
                PopupMenuItem(value: 'hi', child: Text('हिन्दी')),
                PopupMenuItem(value: 'en', child: Text('English')),
              ],
              icon: const Icon(Icons.language),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(
                    value: 'buyer',
                    label: Text(_t('Buyer', 'खरीदार', 'Buyer')),
                  ),
                  ButtonSegment(
                    value: 'seller',
                    label: Text(_t('Seller', 'विक्रेता', 'Seller')),
                  ),
                ],
                selected: {_role},
                onSelectionChanged: (s) => setState(() => _role = s.first),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    isSeller
                        ? _t(
                            'Seller Mode Active: Add products & manage orders.',
                            'सेलर मोड चालू: प्रोडक्ट जोड़ें और ऑर्डर संभालें।',
                            'Seller Mode Active: Naye products add karein aur orders dekhein.',
                          )
                        : _t(
                            'Buyer Mode Active: Browse catalog & checkout.',
                            'बायर मोड चालू: कैटलॉग देखें और ऑर्डर करें।',
                            'Buyer Mode Active: Products search karein aur order karein.',
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

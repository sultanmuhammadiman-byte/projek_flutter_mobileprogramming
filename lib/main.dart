import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'data.dart';
import 'pesanan.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'PEMESANAN MAKANAN KA KERTAJAYA',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: const Color(0xFF1A3A8F)),
        home: const HomePage(),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('🚆 Kertajaya Food'), actions: [
          IconButton(
            tooltip: 'Pesanan saya',
            icon: const Icon(Icons.receipt_long),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const PesananPage())),
          ),
        ]),
        body: GridView.count(
          crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
          padding: const EdgeInsets.all(12),
          childAspectRatio: 0.85,
          children: [
            for (final m in daftarMenu)
              Card(
                child: InkWell(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => DetailPage(menu: m))),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text(m.emoji, style: const TextStyle(fontSize: 56)),
                    Text(m.nama, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(rupiah(m.harga)),
                  ]),
                ),
              ),
          ],
        ),
      );
}

class DetailPage extends StatelessWidget {
  final Menu menu;
  const DetailPage({super.key, required this.menu});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(menu.nama)),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Center(child: Text(menu.emoji, style: const TextStyle(fontSize: 110))),
          Chip(label: Text(menu.kategori)),
          Text(rupiah(menu.harga), style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(menu.deskripsi),
          const SizedBox(height: 24),
          FilledButton.icon(
            icon: const Icon(Icons.shopping_cart),
            label: const Text('Pesan Sekarang'),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => FormPage(menu: menu))),
          ),
        ]),
      );
}
=======

void main() => runApp(const MyApp());

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
        body: Center(child: Text('Kertajaya Food')),
      );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pemesanan Makanan KA Kertajaya',
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFFE8650A),
          inputDecorationTheme:
              const InputDecorationTheme(border: OutlineInputBorder()),
        ),
        home: const HomePage(),
      );
}
>>>>>>> 56f6b6b841fd05e498f2df7d9505ddd01a9b9c96

import 'package:flutter/material.dart';
import 'models.dart';
import 'form.dart';

class DetailPage extends StatelessWidget {
  final Menu menu;
  const DetailPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(menu.nama)),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(menu.emoji,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 120)),
            Center(child: Chip(label: Text(menu.kategori))),
            Text(rupiah(menu.harga),
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(menu.deskripsi),
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: const Icon(Icons.shopping_bag),
              label: const Text('Pesan Sekarang'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FormPage(menu: menu.nama, harga: menu.harga),
                ),
              ),
            ),
          ],
        ),
      );
}

import 'package:flutter/material.dart';
import 'models.dart';
import 'detail.dart';
import 'riwayat.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String kategori = 'Semua';

  void buka(Widget halaman) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => halaman));

  @override
  Widget build(BuildContext context) {
    final menu = daftarMenu
        .where((m) => kategori == 'Semua' || m.kategori == kategori)
        .toList();
    final lebar = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kertajaya Food'),
        actions: [
          IconButton(
            tooltip: 'Pesanan Saya',
            icon: const Icon(Icons.receipt_long),
            onPressed: () => buka(const RiwayatPage()),
          ),
        ],
      ),
      body: Column(
        children: [
          const ListTile(
            leading: Icon(Icons.train, size: 36),
            title: Text('KA Kertajaya',
                style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('Pasar Senen – Surabaya Pasarturi\nPesan, kami antar ke kursi Anda'),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final k in ['Semua', 'Makanan', 'Camilan', 'Minuman'])
                ChoiceChip(
                  label: Text(k),
                  selected: kategori == k,
                  onSelected: (_) => setState(() => kategori = k),
                ),
            ],
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: lebar > 600 ? 3 : 2,
                childAspectRatio: 0.85,
              ),
              itemCount: menu.length,
              itemBuilder: (_, i) => Card(
                child: InkWell(
                  onTap: () => buka(DetailPage(menu: menu[i])),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Expanded(
                          child: FittedBox(child: Text(menu[i].emoji)),
                        ),
                        Text(menu[i].nama,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text(rupiah(menu[i].harga),
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

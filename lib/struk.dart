import 'package:flutter/material.dart';
import 'models.dart';

class StrukPage extends StatelessWidget {
  final Pesanan pesanan;
  const StrukPage({super.key, required this.pesanan});

  @override
  Widget build(BuildContext context) {
    final isi = {
      'Nama': pesanan.nama,
      'Gerbong / Kursi': '${pesanan.gerbong} / ${pesanan.kursi}',
      'Menu': pesanan.menu,
      'Jumlah': '${pesanan.jumlah}',
      'Pembayaran': pesanan.bayar,
      'Catatan': pesanan.catatan.isEmpty ? '-' : pesanan.catatan,
      'Status': pesanan.status,
      'Total': rupiah(pesanan.total),
    };
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pesanan')),
      body: ListView(
        children: [
          const Icon(Icons.receipt_long, size: 72),
          for (final e in isi.entries)
            ListTile(title: Text(e.key), trailing: Text(e.value)),
        ],
      ),
    );
  }
}

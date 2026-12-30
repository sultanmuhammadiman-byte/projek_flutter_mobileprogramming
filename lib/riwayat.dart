import 'package:flutter/material.dart';
import 'db.dart';
import 'models.dart';
import 'form.dart';
import 'struk.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});
  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  List<Pesanan> data = [];

  @override
  void initState() {
    super.initState();
    muat();
  }

  Future<void> muat() async {
    final hasil = await Db.instance.semua();
    if (mounted) setState(() => data = hasil);
  }

  Future<void> buka(Widget halaman) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => halaman));
    muat();
  }

  Future<void> hapus(Pesanan p) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus pesanan?'),
        content: Text(p.menu),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Batal')),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Hapus')),
        ],
      ),
    );
    if (ya == true) {
      await Db.instance.hapus(p.id!);
      muat();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Pesanan Saya')),
        body: data.isEmpty
            ? const Center(child: Text('Belum ada pesanan'))
            : ListView.builder(
                itemCount: data.length,
                itemBuilder: (_, i) {
                  final p = data[i];
                  return Card(
                    child: ListTile(
                      title: Text('${p.menu} × ${p.jumlah}'),
                      subtitle: Text(
                          'Gerbong ${p.gerbong}, kursi ${p.kursi}\n${rupiah(p.total)}'),
                      isThreeLine: true,
                      onTap: () => buka(StrukPage(pesanan: p)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => buka(FormPage(
                                menu: p.menu, harga: p.harga, lama: p)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => hapus(p),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      );
}

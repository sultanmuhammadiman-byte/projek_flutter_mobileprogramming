import 'package:flutter/material.dart';
import 'db.dart';
import 'models.dart';
import 'riwayat.dart';

class FormPage extends StatefulWidget {
  final String menu;
  final int harga;
  final Pesanan? lama; // terisi saat edit
  const FormPage({super.key, required this.menu, required this.harga, this.lama});
  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final key = GlobalKey<FormState>();
  late final nama = TextEditingController(text: widget.lama?.nama);
  late final gerbong = TextEditingController(text: widget.lama?.gerbong.toString());
  late final kursi = TextEditingController(text: widget.lama?.kursi);
  late final catatan = TextEditingController(text: widget.lama?.catatan);
  late int jumlah = widget.lama?.jumlah ?? 1;
  late String bayar = widget.lama?.bayar ?? 'Tunai';
  bool menyimpan = false;

  @override
  void dispose() {
    for (final c in [nama, gerbong, kursi, catatan]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> simpan() async {
    if (!key.currentState!.validate()) return;
    setState(() => menyimpan = true);
    await Db.instance.simpan(Pesanan(
      id: widget.lama?.id,
      menu: widget.menu,
      harga: widget.harga,
      jumlah: jumlah,
      nama: nama.text.trim(),
      gerbong: int.parse(gerbong.text),
      kursi: kursi.text.trim().toUpperCase(),
      bayar: bayar,
      catatan: catatan.text.trim(),
      status: widget.lama?.status ?? 'Diproses',
    ));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Pesanan tersimpan')));
    if (widget.lama != null) {
      Navigator.pop(context);
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const RiwayatPage()),
        (route) => route.isFirst,
      );
    }
  }

  Widget input(TextEditingController c, String label,
          String? Function(String) cek,
          {TextInputType? tipe}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextFormField(
          controller: c,
          keyboardType: tipe,
          decoration: InputDecoration(labelText: label),
          validator: (v) => cek((v ?? '').trim()),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: Text(widget.lama == null ? 'Form Pesanan' : 'Ubah Pesanan')),
        body: Form(
          key: key,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ListTile(
                  title: Text(widget.menu),
                  subtitle: Text(rupiah(widget.harga)),
                ),
                input(nama, 'Nama penumpang',
                    (v) => v.isEmpty ? 'Nama wajib diisi' : null),
                input(gerbong, 'Nomor gerbong', (v) {
                  final n = int.tryParse(v);
                  return n == null || n < 1 || n > 20 ? 'Isi angka 1–20' : null;
                }, tipe: TextInputType.number),
                input(
                    kursi,
                    'Nomor kursi (contoh: 12A)',
                    (v) => RegExp(r'^[1-9]\d?[A-Ea-e]$').hasMatch(v)
                        ? null
                        : 'Format kursi salah'),
                DropdownButtonFormField<String>(
                  initialValue: bayar,
                  decoration: const InputDecoration(labelText: 'Pembayaran'),
                  items: [
                    for (final b in ['Tunai', 'QRIS'])
                      DropdownMenuItem(value: b, child: Text(b)),
                  ],
                  onChanged: (v) => bayar = v!,
                ),
                const SizedBox(height: 12),
                input(catatan, 'Catatan (opsional)', (v) => null),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton.outlined(
                      icon: const Icon(Icons.remove),
                      onPressed:
                          jumlah > 1 ? () => setState(() => jumlah--) : null,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text('$jumlah',
                          style: const TextStyle(fontSize: 22)),
                    ),
                    IconButton.outlined(
                      icon: const Icon(Icons.add),
                      onPressed:
                          jumlah < 10 ? () => setState(() => jumlah++) : null,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text('Total: ${rupiah(widget.harga * jumlah)}',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: menyimpan ? null : simpan,
                  child: const Text('Simpan Pesanan'),
                ),
              ],
            ),
          ),
        ),
      );
}

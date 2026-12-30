class Menu {
  final String nama, kategori, emoji, deskripsi;
  final int harga;
  const Menu(this.nama, this.kategori, this.emoji, this.harga, this.deskripsi);
}

const daftarMenu = [
  Menu('Nasi Goreng Kereta', 'Makanan', '🍛', 35000, 'Nasi goreng dengan telur dan ayam.'),
  Menu('Nasi Ayam Geprek', 'Makanan', '🍗', 32000, 'Ayam geprek, nasi, dan lalapan.'),
  Menu('Mie Goreng', 'Makanan', '🍜', 28000, 'Mie goreng dengan sayur dan telur.'),
  Menu('Roti Cokelat', 'Camilan', '🍞', 15000, 'Roti lembut isi cokelat.'),
  Menu('Kentang Goreng', 'Camilan', '🍟', 20000, 'Kentang goreng renyah.'),
  Menu('Kopi Hitam', 'Minuman', '☕', 12000, 'Kopi panas teman perjalanan.'),
  Menu('Teh Manis', 'Minuman', '🍵', 10000, 'Teh manis hangat.'),
  Menu('Air Mineral', 'Minuman', '💧', 7000, 'Air mineral 600 ml.'),
];

String rupiah(int n) =>
    'Rp ${n.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (m) => '.')}';

class Pesanan {
  final int? id;
  final String menu, nama, kursi, bayar, catatan, status;
  final int harga, jumlah, gerbong;

  const Pesanan({
    this.id,
    required this.menu,
    required this.harga,
    required this.jumlah,
    required this.nama,
    required this.gerbong,
    required this.kursi,
    required this.bayar,
    this.catatan = '',
    this.status = 'Diproses',
  });

  int get total => harga * jumlah;

  Map<String, dynamic> toMap() => {
        'id': id, 'menu': menu, 'harga': harga, 'jumlah': jumlah,
        'nama': nama, 'gerbong': gerbong, 'kursi': kursi,
        'bayar': bayar, 'catatan': catatan, 'status': status,
      };

  factory Pesanan.fromMap(Map<String, dynamic> m) => Pesanan(
        id: m['id'], menu: m['menu'], harga: m['harga'], jumlah: m['jumlah'],
        nama: m['nama'], gerbong: m['gerbong'], kursi: m['kursi'],
        bayar: m['bayar'], catatan: m['catatan'], status: m['status'],
      );
}

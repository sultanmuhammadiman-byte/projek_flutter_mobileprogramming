import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'models.dart';

class Db {
  Db._();
  static final instance = Db._();
  Database? _db;

  Future<Database> get db async => _db ??= await openDatabase(
        join(await getDatabasesPath(), 'kertajaya.db'),
        version: 1,
        onCreate: (db, v) => db.execute(
          'CREATE TABLE pesanan(id INTEGER PRIMARY KEY AUTOINCREMENT, '
          'menu TEXT, harga INTEGER, jumlah INTEGER, nama TEXT, '
          'gerbong INTEGER, kursi TEXT, bayar TEXT, catatan TEXT, status TEXT)',
        ),
      );

  // CREATE (id null) atau UPDATE
  Future<void> simpan(Pesanan p) async {
    final d = await db;
    if (p.id == null) {
      await d.insert('pesanan', p.toMap());
    } else {
      await d.update('pesanan', p.toMap(), where: 'id = ?', whereArgs: [p.id]);
    }
  }

  // READ
  Future<List<Pesanan>> semua() async =>
      (await (await db).query('pesanan', orderBy: 'id DESC'))
          .map(Pesanan.fromMap)
          .toList();

  // DELETE
  Future<void> hapus(int id) async =>
      (await db).delete('pesanan', where: 'id = ?', whereArgs: [id]);
}

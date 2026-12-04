import 'dart:async';

import 'parkir_model.dart';

class Parkiran {
  final String nama;
  final int kapasitas;

  final List<Kendaraan> _kendaraanAktif = [];
  int _pendapatan = 0;

  final StreamController<String> _kejadianController =
      StreamController<String>.broadcast();

  Parkiran({required this.nama, required this.kapasitas});

  Stream<String> get kejadian => _kejadianController.stream;

  int get sisa {
    final kosong = kapasitas - _kendaraanAktif.length;
    return kosong < 0 ? 0 : kosong;
  }

  int get pendapatan => _pendapatan;

  Future<void> masuk(Kendaraan kendaraan, {DateTime? waktuMasuk}) async {
    await Future.delayed(const Duration(milliseconds: 250));

    if (_kendaraanAktif.length >= kapasitas) {
      throw ParkirPenuh(kapasitas);
    }

    _kendaraanAktif.add(kendaraan);
    _kejadianController.add('MASUK $kendaraan (sisa $sisa)');
  }

  Future<int> keluar(String plat, {DateTime? waktuKeluar}) async {
    await Future.delayed(const Duration(milliseconds: 250));

    final idx = _kendaraanAktif.indexWhere(
      (k) => k.plat.toLowerCase() == plat.toLowerCase(),
    );

    if (idx == -1) {
      throw StateError('Kendaraan dengan plat $plat tidak ditemukan');
    }

    final kendaraan = _kendaraanAktif.removeAt(idx);
    final bayar = kendaraan.biaya(waktuKeluar ?? DateTime.now());
    _pendapatan += bayar;

    _kejadianController.add('KELUAR $kendaraan bayar Rp$bayar');
    return bayar;
  }

  Future<void> tutup() async {
    await _kejadianController.close();
  }
}

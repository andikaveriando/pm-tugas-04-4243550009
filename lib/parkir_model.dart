abstract class Kendaraan {
  final String plat;
  final DateTime waktuMasuk;

  Kendaraan(this.plat, this.waktuMasuk);

  String get jenis;
  int get tarifPerJam;

  int biaya(DateTime keluar) {
    final selisihMenit = keluar.difference(waktuMasuk).inMinutes;
    final jam = selisihMenit <= 0 ? 1 : (selisihMenit / 60).ceil();
    final durasiJam = jam < 1 ? 1 : jam;
    return durasiJam * tarifPerJam;
  }

  @override
  String toString() => '$jenis $plat';
}

mixin Berlangganan on Kendaraan {
  double get diskon => 0.5;

  @override
  String get jenis => '${super.jenis} (member)';

  @override
  int biaya(DateTime keluar) {
    final total = super.biaya(keluar) * (1 - diskon);
    return total.round();
  }
}

class Motor extends Kendaraan {
  Motor(super.plat, super.waktuMasuk);

  @override
  String get jenis => 'Motor';

  @override
  int get tarifPerJam => 3000;
}

class Mobil extends Kendaraan {
  Mobil(super.plat, super.waktuMasuk);

  @override
  String get jenis => 'Mobil';

  @override
  int get tarifPerJam => 5000;
}

class Truk extends Kendaraan {
  Truk(super.plat, super.waktuMasuk);

  @override
  String get jenis => 'Truk';

  @override
  int get tarifPerJam => 10000;
}

class MobilMember extends Mobil with Berlangganan {
  MobilMember(super.plat, super.waktuMasuk);
}

class ParkirPenuh implements Exception {
  final int kapasitas;
  final String pesan;

  ParkirPenuh(this.kapasitas, [String? pesan])
    : pesan = pesan ?? 'Parkiran penuh (kapasitas $kapasitas)';

  @override
  String toString() => 'Ditolak: $pesan';
}

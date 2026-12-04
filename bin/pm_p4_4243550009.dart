import 'package:pm_p4_4243550009/parkir_model.dart';
import 'package:pm_p4_4243550009/parkiran.dart';

Future<void> main() async {
  final parkiran = Parkiran(nama: 'Parkir Kampus FMIPA', kapasitas: 3);

  final sub = parkiran.kejadian.listen((event) {
    print(event);
  });

  final masuk = DateTime(2026, 12, 5, 8, 0);

  final List<Kendaraan> antrean = [
    Motor('BK 1234 AB', masuk),
    Mobil('BK 88 UN', masuk),
    MobilMember('BK 7 MIPA', masuk),
    Truk('BK 9900 FM', masuk),
  ];

  for (final k in antrean) {
    try {
      await parkiran.masuk(k, waktuMasuk: k.waktuMasuk);
    } on ParkirPenuh catch (e) {
      print(e);
    }
  }

  final keluar = masuk.add(const Duration(hours: 2));

  try {
    await parkiran.keluar('BK 1234 AB', waktuKeluar: keluar);
    await parkiran.keluar('BK 88 UN', waktuKeluar: keluar);
    await parkiran.keluar('BK 7 MIPA', waktuKeluar: keluar);
  } on StateError catch (e) {
    print('Gagal keluar: ${e.message}');
  }

  print('Pendapatan: Rp${parkiran.pendapatan}');

  await sub.cancel();
  await parkiran.tutup();
}

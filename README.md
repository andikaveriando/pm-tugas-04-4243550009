# Tugas Rutin 4 - Sistem Parkir Kampus (Console)

## Identitas
- **Nama** : Andika Veriando Saragih
- **NIM** : 4243550009
- **Kelas** : Ilmu Komputer / Pemrograman Mobile

---

## Diagram Kelas
```text
Kendaraan (abstract)
 ├── Motor
 ├── Mobil
 │    └── MobilMember (with Berlangganan)
 └── Truk

Parkiran
 ├── _kendaraanAktif (List<Kendaraan>, privat)
 ├── _pendapatan (int, privat)
 ├── masuk() / keluar() (Future, async/await)
 └── kejadian (Stream<String> via StreamController.broadcast())

ParkirPenuh (implements Exception)
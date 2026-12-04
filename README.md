# Tugas Rutin 4 - Sistem Parkir Kampus (Console)

## Identitas
- **Nama** : Andika Veriando Saragih
- **NIM** : 4243550009
- **Kelas** : Ilmu Komputer / Pemrograman Mobile

---

## Diagram Kelas
'''text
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

---

## Tangkapan Layar Sesi Program
![Tangkapan Layar Program](hasil-program.png)

---

## Penjelasan Enkapsulasi, Polimorfisme, dan Async
Pada sistem parkir ini, enkapsulasi diterapkan pada kelas Parkiran melalui field privat _kendaraanAktif dan _pendapatan yang hanya dapat diakses dalam library yang sama serta diekspos secara aman melalui getter sisa dan pendapatan, ditambah exception kustom ParkirPenuh saat kapasitas penuh. Polimorfisme diterapkan melalui abstract class Kendaraan dengan getter jenis, tarifPerJam, dan method biaya() yang di-override oleh Motor, Mobil, dan Truk, serta mixin Berlangganan dengan diskon 50% pada MobilMember sehingga daftar antrean bertipe List<Kendaraan> dapat memproses berbagai kendaraan secara seragam sesuai objek aslinya. Pemrograman asinkron digunakan pada method masuk() dan keluar() bertipe Future yang memakai await Future.delayed() untuk menyimulasikan palang otomatis tanpa memblokir eksekusi, sementara setiap kejadian masuk dan keluar dipancarkan lewat StreamController.broadcast() agar diterima oleh listener di fungsi main().

---

## Pernyataan Penggunaan AI
Saya menggunakan AI sebagai alat bantu untuk memahami konsep OOP dan async di Dart, menyusun struktur kode, serta membantu pengujian dan dokumentasi tugas. Kode dipelajari dan disesuaikan dengan ketentuan modul.

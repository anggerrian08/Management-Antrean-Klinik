import 'dart:io';
import 'dokter.dart';
import 'sistem_klinik.dart';

void main() {
  // Membuat object sistem klinik
  SistemKlinik klinik = SistemKlinik();
  // Membuat data dokter
  Dokter dokter1 =
      Dokter('Andi Wijaya', 'Dokter Umum');
  Dokter dokter2 =
      Dokter('Siti Rahma', 'Dokter Anak');
  int pilihan;
  do {
    // Menampilkan menu utama
    print('\n====================================');
    print(' SISTEM ANTRIAN KLINIK');
    print('====================================');
    print('1. Tambah Pasien');
    print('2. Panggil Pasien');
    print('3. Tampilkan Antrian');
    print('4. Cari Pasien');
    print('5. Tampilkan Riwayat');
    print('6. Urutkan Pasien');
    print('7. Tampilkan Dokter');
    print('8. Statistik Klinik');
    print('0. Keluar');
    print('====================================');

    stdout.write('Pilih Menu : ');
    pilihan =
        int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    switch (pilihan) {
      // Tambah pasien baru
      case 1:
        stdout.write('ID Pasien : ');
        String idPasien =
            stdin.readLineSync()!;
        stdout.write('Nama Pasien : ');
        String namaPasien =
            stdin.readLineSync()!;
        stdout.write('Umur Pasien : ');
        int umur =
            int.parse(stdin.readLineSync()!);

        klinik.tambahPasien(
          idPasien,
          namaPasien,
          umur,
        );
        break;
      // Memanggil pasien berikutnya
      case 2:
        klinik.panggilPasien();
        break;
      // Menampilkan antrian
      case 3:
        klinik.tampilkanAntrian();
        break;
      // Mencari pasien
      case 4:
        stdout.write(
            'Masukkan ID Pasien : ');
        String idPasien =
            stdin.readLineSync()!;
        klinik.cariPasien(idPasien);
        break;
      // Menampilkan riwayat
      case 5:
        klinik.tampilkanRiwayat();
        break;
      // Mengurutkan pasien
      case 6:
        klinik.urutkanPasien();
        break;
      // Menampilkan dokter
      case 7:
        print('\n===== DAFTAR DOKTER =====');
        dokter1.tampilkanInfo();
        dokter2.tampilkanInfo();
        break;
      // Menampilkan statistik
      case 8:
        klinik.tampilkanStatistik();
        break;
      // Keluar program
      case 0:
        print('Program selesai.');
        break;
      default:
        print('Menu tidak tersedia.');
    }
  } while (pilihan != 0);
}
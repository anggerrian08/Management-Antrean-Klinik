import 'dart:collection';
import 'pasien.dart';

// Class utama untuk mengelola sistem klinik
class SistemKlinik {
  // Queue digunakan untuk antrian pasien (FIFO)
  Queue<Pasien> antrianPasien = Queue<Pasien>();
  // Menyimpan riwayat pasien yang sudah dilayani
  List<Pasien> riwayatPasien = [];
  // Menyimpan data pasien berdasarkan ID
  Map<String, Pasien> dataPasien = {};
  // Menambahkan pasien baru ke sistem
  void tambahPasien(
    String idPasien,
    String namaPasien,
    int umur,
  ) {
    // Validasi ID tidak boleh sama
    if (dataPasien.containsKey(idPasien)) {
      print('ID Pasien sudah digunakan!');
      return;
    }
    // Membuat object pasien
    Pasien pasien = Pasien(
      idPasien,
      namaPasien,
      umur,
    );
    // Menambahkan ke antrian
    antrianPasien.addLast(pasien);
    // Menyimpan ke Map
    dataPasien[idPasien] = pasien;
    print('Pasien berhasil ditambahkan.');
  }

  // Memanggil pasien berikutnya
  void panggilPasien() {
    // Cek apakah antrian kosong
    if (antrianPasien.isEmpty) {
      print('Tidak ada pasien dalam antrian.');
      return;
    }
    // Mengambil pasien paling depan
    Pasien pasien = antrianPasien.removeFirst();
    // Menyimpan ke riwayat
    riwayatPasien.add(pasien);
    print('\n===== PASIEN DIPANGGIL =====');
    pasien.tampilkanInfo();
  }
  // Menampilkan seluruh antrian
  void tampilkanAntrian() {
    if (antrianPasien.isEmpty) {
      print('Antrian kosong.');
      return;
    }
    print('\n===== DAFTAR ANTRIAN =====');
    int nomor = 1;
    for (var pasien in antrianPasien) {
      print('$nomor. $pasien');
      nomor++;
    }
  }
  // Mencari pasien berdasarkan ID
  void cariPasien(String idPasien) {

  if (idPasien.isEmpty) {
    print('ID Pasien tidak boleh kosong.');
    return;
  }
  if (dataPasien.containsKey(idPasien)) {
    print('\n===== DATA DITEMUKAN =====');
    dataPasien[idPasien]!.tampilkanInfo();
  } else {
    print('Pasien tidak ditemukan.');
  }
}

  // Menampilkan riwayat pasien yang sudah dilayani
  void tampilkanRiwayat() {
    if (riwayatPasien.isEmpty) {
      print('Belum ada riwayat pasien.');
      return;
    }
    print('\n===== RIWAYAT PASIEN =====');
    int nomor = 1;
    for (var pasien in riwayatPasien) {
      print('$nomor. $pasien');
      nomor++;
    }
  }

  // Sorting pasien berdasarkan nama
  void urutkanPasien() {
    // Salin data queue ke list sementara
    List<Pasien> daftarUrut =
        List.from(antrianPasien);
    // Mengurutkan berdasarkan nama
    daftarUrut.sort(
      (a, b) => a.nama
          .toLowerCase()
          .compareTo(
            b.nama.toLowerCase(),
          ),
    );
    print(
      '\n===== ANTRIAN TERURUT BERDASARKAN NAMA =====',
    );
    for (var pasien in daftarUrut) {
      print(pasien);
    }
  }

  // Menampilkan statistik sistem
  void tampilkanStatistik() {
    print('\n===== STATISTIK KLINIK =====');
    print(
      'Jumlah Pasien Dalam Antrian : ${antrianPasien.length}',
    );
    print(
      'Jumlah Pasien Sudah Dilayani : ${riwayatPasien.length}',
    );
    print(
      'Total Data Pasien : ${dataPasien.length}',
    );
  }
}
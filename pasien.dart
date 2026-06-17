import 'orang.dart';

// Class Pasien mewarisi class Orang
class Pasien extends Orang {
  // Atribut pasien
  String idPasien;
  int umur;
  // Constructor pasien
  Pasien(
    this.idPasien,
    String nama,
    this.umur,
  ) : super(nama);
  // Implementasi method abstrak dari class Orang
  @override
  void tampilkanInfo() {
    print(
      'ID Pasien : $idPasien | Nama : $nama | Umur : $umur Tahun',
    );
  }
  // Digunakan saat object dicetak langsung
  @override
  String toString() {
    return 'ID Pasien : $idPasien | Nama : $nama | Umur : $umur Tahun';
  }
}
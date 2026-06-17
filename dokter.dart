import 'orang.dart';

// Class Dokter mewarisi class Orang
class Dokter extends Orang {
  // Menyimpan spesialis dokter
  String spesialis;
  // Constructor dokter
  Dokter(
    String nama,
    this.spesialis,
  ) : super(nama);
  // Override method dari class Orang
  @override
  void tampilkanInfo() {
    print(
      'Dokter : $nama | Spesialis : $spesialis',
    );
  }
}
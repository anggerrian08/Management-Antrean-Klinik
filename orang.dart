// Abstract class sebagai induk dari semua orang
abstract class Orang {
  // Menyimpan nama orang
  String nama;
  // Constructor
  Orang(this.nama);
  // Method abstrak yang wajib diimplementasikan
  // oleh class turunannya
  void tampilkanInfo();
}
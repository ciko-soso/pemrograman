void main() {
  // Variabel menggunakan var
  var nama = 'Afhika';
  var umur = 18;

  print('=== VARIABEL VAR ===');
  print('Nama: $nama');
  print('Umur: $umur');

  // Variabel menggunakan final
  final kota = 'Majene';

  print('\n=== VARIABEL FINAL ===');
  print('Kota: $kota');

  // Variabel menggunakan const
  const phi = 3.14;

  print('\n=== VARIABEL CONST ===');
  print('Nilai Phi: $phi');

  //  Tipe data String
  String pekerjaan = 'Mahasiswa';
  String kalimat = '''Saya sedang belajar
bahasa pemrograman Dart.''';

  print('\n=== TIPE DATA STRING ===');
  print('Pekerjaan: $pekerjaan');
  print(kalimat);

  //  Tipe data int dan double
  int angka = 100;
  double berat = 56.5;

  print('\n=== TIPE DATA ANGKA ===');
  print('Angka: $angka');
  print('Berat: $berat');

  // Tipe data bool
  bool sudahLogin = true;

  print('\n=== TIPE DATA BOOL ===');
  print('Sudah Login: $sudahLogin');

  // Null Safety
  String? alamat;

  alamat = null;

  print('\n=== NULL SAFETY ===');
  print('Alamat: $alamat');

  alamat = 'pinrang';
  print('Alamat setelah diisi: $alamat');
}
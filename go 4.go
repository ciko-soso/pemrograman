void main() {
  // Operator Aritmatika
  int a = 10;
  int b = 5;

  print('=== Operator Aritmatika ===');
  print('Penjumlahan: ${a + b}');
  print('Pengurangan: ${a - b}');
  print('Perkalian: ${a * b}');
  print('Pembagian: ${a / b}');
  print('Pembagian Bulat: ${a ~/ b}');
  print('Modulus: ${a % b}');

  // Operator Perbandingan
  print('\n=== Operator Perbandingan ===');
  print('Sama dengan: ${a == b}');
  print('Tidak sama: ${a != b}');
  print('Lebih besar: ${a > b}');
  print('Lebih kecil: ${a < b}');
  print('Lebih besar sama dengan: ${a >= b}');
  print('Lebih kecil sama dengan: ${a <= b}');

  // Operator Logika
  bool x = true;
  bool y = false;

  print('\n=== Operator Logika ===');
  print('AND: ${x && y}');
  print('OR: ${x || y}');
  print('NOT: ${!x}');

  // Operator Penugasan
  int angka = 10;

  print('\n=== Operator Penugasan ===');
  angka += 2;
  print('Tambah: $angka');

  angka -= 3;
  print('Kurang: $angka');

  angka *= 2;
  print('Kali: $angka');

  angka ~/= 3;
  print('Bagi bulat: $angka');

  angka %= 2;
  print('Modulus: $angka');

  double desimal = 10;
  desimal /= 2;
  print('Pembagian desimal: $desimal');

  // Increment dan Decrement
  int nilai = 5;

  print('\n=== Increment dan Decrement ===');
  nilai++;
  print('Increment: $nilai');

  nilai--;
  print('Decrement: $nilai');

  // Operator Bitwise
  int c = 5;
  int d = 3;

  print('\n=== Operator Bitwise ===');
  print('AND: ${c & d}');
  print('OR: ${c | d}');
  print('XOR: ${c ^ d}');
  print('NOT: ${~c}');
  print('Left Shift: ${c << 2}');
  print('Right Shift: ${c >> 1}');

  // Operator Ternary
  int nilaiUjian = 80;
  String hasil = nilaiUjian >= 75 ? 'Lulus' : 'Tidak Lulus';

  print('\n=== Operator Ternary ===');
  print(hasil);

  // Operator Null-aware
  String? nama;

  print('\n=== Operator Null-aware ===');
  print(nama ?? 'Nama belum diisi');

  nama ??= 'Budi';
  print(nama);

  print(nama?.length);
  print(nama!.length);
}
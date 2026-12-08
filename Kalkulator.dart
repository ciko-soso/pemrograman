import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'One Piece Calculator',
      theme: ThemeData(useMaterial3: true, fontFamily: 'Roboto'),
      home: const HalamanAwal(),
    );
  }
}

// ================= HALAMAN AWAL =================

class HalamanAwal extends StatelessWidget {
  const HalamanAwal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF071D36), Color(0xFF123C5A), Color(0xFF8B2424)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('☠️', style: TextStyle(fontSize: 85)),

              const SizedBox(height: 15),

              const Text(
                'ONE PIECE',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                  color: Colors.amber,
                  letterSpacing: 4,
                ),
              ),

              const Text(
                'PIRATE CALCULATOR',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 3,
                ),
              ),

              const SizedBox(height: 35),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 30),
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.amber, width: 2),
                ),
                child: Column(
                  children: const [
                    Text(
                      'WELCOME ABOARD!',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),

                    SizedBox(height: 25),

                    Icon(Icons.person, size: 55, color: Colors.white),

                    SizedBox(height: 10),

                    Text(
                      'NUR AFHIKA',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'NIM: D0426510',
                      style: TextStyle(fontSize: 18, color: Colors.white70),
                    ),

                    SizedBox(height: 20),

                    Divider(color: Colors.amber),

                    Text(
                      'READY TO FIND YOUR TREASURE?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const KalkulatorPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.sailing),
                label: const Text(
                  'MULAI PETUALANGAN',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                'THE GRAND LINE AWAITS YOU!',
                style: TextStyle(
                  color: Colors.white70,
                  letterSpacing: 2,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= HALAMAN KALKULATOR =================

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  String angka = '0';
  double angkaPertama = 0;
  String operasi = '';
  bool mulaiAngkaBaru = false;

  void tekanTombol(String nilai) {
    setState(() {
      if (nilai == 'AC') {
        angka = '0';
        angkaPertama = 0;
        operasi = '';
        mulaiAngkaBaru = false;
      } else if (nilai == '+' || nilai == '-' || nilai == '×' || nilai == '÷') {
        angkaPertama = double.tryParse(angka) ?? 0;
        operasi = nilai;
        mulaiAngkaBaru = true;
      } else if (nilai == '=') {
        double angkaKedua = double.tryParse(angka) ?? 0;

        double hasil = 0;

        switch (operasi) {
          case '+':
            hasil = angkaPertama + angkaKedua;
            break;

          case '-':
            hasil = angkaPertama - angkaKedua;
            break;

          case '×':
            hasil = angkaPertama * angkaKedua;
            break;

          case '÷':
            if (angkaKedua == 0) {
              angka = 'Tidak bisa dibagi 0';
              operasi = '';
              mulaiAngkaBaru = true;
              return;
            }
            hasil = angkaPertama / angkaKedua;
            break;
        }

        angka = hasil == hasil.roundToDouble()
            ? hasil.toInt().toString()
            : hasil.toString();

        operasi = '';
        mulaiAngkaBaru = true;
      } else if (nilai == '.') {
        if (mulaiAngkaBaru) {
          angka = '0.';
          mulaiAngkaBaru = false;
        } else if (!angka.contains('.')) {
          angka += '.';
        }
      } else {
        if (mulaiAngkaBaru || angka == '0') {
          angka = nilai;
          mulaiAngkaBaru = false;
        } else {
          angka += nilai;
        }
      }
    });
  }

  // DESAIN TOMBOL

  Widget tombol(String teks, {Color? warna}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: SizedBox(
          height: 62,
          child: ElevatedButton(
            onPressed: () => tekanTombol(teks),
            style: ElevatedButton.styleFrom(
              backgroundColor: warna ?? const Color(0xFF173B58),
              foregroundColor: Colors.white,
              elevation: 5,
              shadowColor: Colors.black54,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: warna == null ? Colors.white24 : Colors.amber,
                  width: 1,
                ),
              ),
            ),
            child: Text(
              teks,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071D36),

      appBar: AppBar(
        title: const Text(
          '☠ PIRATE CALCULATOR',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF9B2525),
        foregroundColor: Colors.amber,
        elevation: 5,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF071D36), Color(0xFF123C5A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [
              // BAGIAN DISPLAY

              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(15),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF102A43),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: Colors.amber, width: 2),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black45,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        '⚓ YOUR TREASURE RESULT ⚓',
                        style: TextStyle(
                          color: Colors.amber,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          angka,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 43,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // BAGIAN TOMBOL
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          tombol('AC', warna: const Color(0xFFB52B35)),
                          tombol('÷', warna: const Color(0xFFB97819)),
                          tombol('×', warna: const Color(0xFFB97819)),
                          tombol('-', warna: const Color(0xFFB97819)),
                        ],
                      ),

                      Row(
                        children: [
                          tombol('7'),
                          tombol('8'),
                          tombol('9'),
                          tombol('+', warna: const Color(0xFFB97819)),
                        ],
                      ),

                      Row(
                        children: [
                          tombol('4'),
                          tombol('5'),
                          tombol('6'),
                          tombol('=', warna: const Color(0xFFB52B35)),
                        ],
                      ),

                      Row(
                        children: [
                          tombol('1'),
                          tombol('2'),
                          tombol('3'),
                          tombol('.', warna: const Color(0xFFB97819)),
                        ],
                      ),

                      Row(children: [tombol('0')]),
                    ],
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text(
                  '🏴‍☠️ STRAW HAT PIRATES 🏴‍☠️',
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

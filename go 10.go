package main

import "fmt"

// MEMBUAT STRUCT ALAMAT
type Alamat struct {
	Kota  string
	Jalan string
}

// MEMBUAT STRUCT MAHASISWA
type Mahasiswa struct {
	Nama   string
	Umur   int
	Aktif  bool
	Alamat Alamat
}

// FUNGSI MENGUBAH UMUR MENGGUNAKAN POINTER
func ubahUmur(m *Mahasiswa) {
	m.Umur = 25
}

func main() {

	// MEMBUAT VARIABEL DARI STRUCT
	fmt.Println("=== MEMBUAT VARIABEL STRUCT ===")

	var mhs1 Mahasiswa

	mhs1.Nama = "Afhika"
	mhs1.Umur = 20
	mhs1.Aktif = true

	fmt.Println("Nama:", mhs1.Nama)
	fmt.Println("Umur:", mhs1.Umur)
	fmt.Println("Aktif:", mhs1.Aktif)

	// STRUCT LITERNAL
	fmt.Println("=== STRUCT LITERAL ===")

	mhs2 := Mahasiswa{
		Nama:  "ciko",
		Umur:  23,
		Aktif: false,
	}

	fmt.Println("Data Mahasiswa 2:", mhs2)

	// MENGAKSES FIELD
	fmt.Println("=== MENGAKSES FIELD ===")

	fmt.Println("Nama:", mhs2.Nama)
	fmt.Println("Umur:", mhs2.Umur)
	fmt.Println("Aktif:", mhs2.Aktif)

	// STRUCT DI DALAM STRUCT
	fmt.Println("=== STRUCT DI DALAM STRUCT ===")

	mhs3 := Mahasiswa{
		Nama:  "Nur",
		Umur:  24,
		Aktif: true,
		Alamat: Alamat{
			Kota:  "Majene",
			Jalan: "Jl. Merdeka",
		},
	}

	fmt.Println("Nama:", mhs3.Nama)
	fmt.Println("Umur:", mhs3.Umur)
	fmt.Println("Kota:", mhs3.Alamat.Kota)
	fmt.Println("Jalan:", mhs3.Alamat.Jalan)

	// POINTER KE STRUCT
	fmt.Println("=== POINTER KE STRUCT ===")

	mhs4 := Mahasiswa{
		Nama: "Ali",
		Umur: 21,
	}

	fmt.Println("Umur sebelum diubah:", mhs4.Umur)

	ubahUmur(&mhs4)

	fmt.Println("Umur setelah diubah:", mhs4.Umur)
}
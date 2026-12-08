package main

import "fmt"

// MEMBUAT STRUCT MANUSIA
type Mahasiswa struct {
	Nama string
	Umur int
}

// METHOD SEDERHANA
func (m Mahasiswa) Perkenalan() {
	fmt.Printf("Halo, nama saya %s dan umur saya %d\n", m.Nama, m.Umur)
}

// METHOD DENGAN RETURN VALUE 
func (m Mahasiswa) TahunLahir(tahunSekarang int) int {
	return tahunSekarang - m.Umur
}

// 4. VALUE RECEIVER (hanya mengubah salinan)
func (m Mahasiswa) UbahNamaBaru(nama string) {
	m.Nama = nama
}

//  POINTER RECEIVER (mengubah data asli)
func (m *Mahasiswa) UbahNama(nama string) {
	m.Nama = nama
}

func main() {

	// Membuat objek Mahasiswa
	mhs := Mahasiswa{
		Nama: "ciko",
		Umur: 22,
	}

	// MEMANGGIL METHOD SEDERHANA
	fmt.Println("=== METHOD SEDERHANA ===")
	mhs.Perkenalan()

	// METHOD DENGAN RETURN VALUE
	fmt.Println("=== METHOD RETURN VALUE ===")
	tahun := mhs.TahunLahir(2026)
	fmt.Println("Perkiraan tahun lahir:", tahun)

	//  VALUE RECEIVER
	fmt.Println("=== VALUE RECEIVER ===")
	fmt.Println("Nama sebelum diubah:", mhs.Nama)

	mhs.UbahNamaBaru("Ali")

	fmt.Println("Nama setelah method:", mhs.Nama)

	//  POINTER RECEIVER
	fmt.Println("=== POINTER RECEIVER ===")

	mhs2 := Mahasiswa{
		Nama: "Nur",
		Umur: 23,
	}

	fmt.Println("Nama sebelum diubah:", mhs2.Nama)

	mhs2.UbahNama("cinta")

	fmt.Println("Nama setelah diubah:", mhs2.Nama)
}
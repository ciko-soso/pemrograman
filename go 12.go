package main

import "fmt"

// MEMBUAT INTERFACE
type BisaBerjalan interface {
	Jalan()
}

// 2. MEMBUAT STRUCT MANUSIA
type Manusia struct {
	Nama string
}

// MEMBUAT STRUCT ROBOT
type Robot struct {
	Kode string
}

// METHOD JALAN UNTUK MANUSIA
func (m Manusia) Jalan() {
	fmt.Println(m.Nama, "sedang berjalan")
}

// METHOD JALAN UNTUK ROBOT
func (r Robot) Jalan() {
	fmt.Println("Robot", r.Kode, "berjalan otomatis")
}

// FUNGSI MENGGUNAKAN INTERFACE
func Gerakkan(b BisaBerjalan) {
	b.Jalan()
}

// INTERFACE KOSONG
func CetakData(data interface{}) {
	fmt.Println(data)
}

func main() {

	// Membuat objek Manusia dan Robot
	fmt.Println("=== CONTOH INTERFACE ===")

	m := Manusia{
		Nama: "Andi",
	}

	r := Robot{
		Kode: "RX-01",
	}

	// MENGGUNAKAN INTERFACE 
	fmt.Println("=== MENGGUNAKAN INTERFACE ===")

	Gerakkan(m)
	Gerakkan(r)

	// MENGGUNAKAN INTERFACE KOSONG
	fmt.Println("=== INTERFACE KOSONG ===")

	CetakData("Belajar Golang")
	CetakData(100)
	CetakData(true)
	CetakData(3.14)
}
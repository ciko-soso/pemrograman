package main

import "fmt"

func main() {

	//  ARRAY
	fmt.Println("=== ARRAY ===")

	var angka [3]int

	angka[0] = 10
	angka[1] = 20
	angka[2] = 30

	fmt.Println("Isi array:", angka)
	fmt.Println("Elemen indeks ke-1:", angka[1])

	// Array dengan nilai langsung
	angkaLain := [3]int{10, 20, 30}
	fmt.Println("Array lainnya:", angkaLain)

	//  SLICE
	fmt.Println("=== SLICE ===")

	sliceAngka := []int{10, 20, 30}

	fmt.Println("Isi slice:", sliceAngka)
	fmt.Println("Elemen pertama:", sliceAngka[0])

	// Menambahkan elemen menggunakan append
	sliceAngka = append(sliceAngka, 40)

	fmt.Println("Setelah ditambahkan:", sliceAngka)

	// Membuat slice dari array
	arr := [5]int{1, 2, 3, 4, 5}
	sliceBaru := arr[1:4]

	fmt.Println("Array:", arr)
	fmt.Println("Slice dari array:", sliceBaru)

	// 3. MAP
	fmt.Println("\n=== MAP ===")

	nilai := map[string]int{
		"Afhika": 90,
		"Nur": 85,
	}

	fmt.Println("Nilai Afhika:", nilai["Afhika"])

	// Menambahkan data
	nilai["ciko"] = 88

	fmt.Println("Setelah menambahkan ciko:", nilai)

	// Menghapus data
	delete(nilai, "Nur")

	fmt.Println("Setelah menghapus Nur:", nilai)

	// Memeriksa apakah key tersedia
	val, ok := nilai["Iva"]

	if ok {
		fmt.Println("Ada:", val)
	} else {
		fmt.Println("Tidak ditemukan")
	}
}
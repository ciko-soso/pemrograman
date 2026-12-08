package main

import "fmt"

func main() {
	// IF, ELSE IF, ELSE

    fmt.Println(" === IF, ELSE IF, ELSE ===")
	
	nilai := 92
	
	if nilai >= 90 {
		fmt.Println("nilai A")
	} else if nilai >= 80 {
		fmt.Println("nilai B")
	} else {
		fmt.Println("nilai C atau di bawahnya")
	}

	// SWITCH
	fmt.Println("=== SWITCH ===")

		hari := "Senin"

		switch hari {
		case "Senin":
			fmt.Println("Awal minggu")
		case "sabtu", "Minggu":
			fmt.Println("Weekend!")
		default:
			fmt.Println("Hari biasa")
		}

	// FOR STANDAR
	fmt.Println("=== FOR STANDAR ===")

	for i := 0; i < 5; i++ {
		fmt.Println(i)
	}

	// FOR TANPA KONDISI
	fmt.Println("=== FOR TANPA KONDISI ===")
	 
	for {
		fmt.Println("Terus jalan...")
		break
	}

	//FOR DENGAN RANGE
	fmt.Println("=== FOR DENGAN RANGE ===")

	angka := []int {1, 2, 3, 4}

	for index, value := range angka {
		fmt.Println("index:", index, "nilai:", value)
	}

	//RANGE HANYA MENAMPILKAN NILAI
	fmt.Println("=== RANGE HANYA MENAMPILKAN NILAI ===")

	for _, value := range angka {
		fmt.Println(value)
	}
}
package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"
main :: proc() {
	data, ok := os.read_entire_file("./input", context.allocator)
	defer delete(data)

	counts := make(map[int]int)
	defer delete(counts)

	it := string(data)
	// delete(data)


	for line in strings.split_lines_iterator(&it) {
		key, ok := strconv.parse_int(line)
		if ok != true {
			os.exit(1)
		} else {
			counts[key] += 1
		}
	}


	// DAY ONE
	A, B, C := 0, 0, 0
	Ac, Bc, Cc := 0, 0, 0
	for key, count in counts {
		switch {

		case count > Ac:
			C = B
			Cc = Bc
			B = A
			Bc = Ac
			A = key
			Ac = count

		case count > Bc:
			C = B
			Cc = Bc
			B = key
			Bc = count

		case count > Cc:
			C = key
			Cc = count

		}
	}
	fmt.printfln("%v,%v,%v", A, B, C) // C-like syntax
	fmt.printfln("%v", A * B * C) // C-like syntax


	// DAY TWO
	for key, count in counts {
		switch {
		case count < Ac:
			C = B
			Cc = Bc
			B = A
			Bc = Ac
			A = key
			Ac = count

		case count < Bc:
			C = B
			Cc = Bc
			B = key
			Bc = count

		case count < Cc:
			C = key
			Cc = count

		}
	}
	fmt.printfln("%v,%v,%v", A, B, C) // C-like syntax
	fmt.printfln("%v", A * B * C) // C-like syntax
}

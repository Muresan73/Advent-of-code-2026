
package aoc

import "core:fmt"

import "core:os"
import "core:strings"


main :: proc() {
	data, ok := os.read_entire_file("./input-long", context.allocator)
	defer delete(data)

	if ok != nil {
		fmt.println("read failed")
	}

	line := strings.trim_space(string(data))

	steps: for window in 1 ..= len(line) {
		// m: simd.u8x16
		// avail: simd.boolx16
		buffer := make([dynamic]u8, window)
		mask := make([dynamic]bool, window)
		defer delete(buffer)
		defer delete(mask)


		for index := 0; index < len(line); index += window {


			tmp := make([dynamic]u8, window)
			defer delete(tmp)
			if index + window >= len(line) {
				copy(tmp[:window], line[index:])
			} else {
				copy(tmp[:window], line[index:index + window])
			}
			for i in 0 ..< window {
				if tmp[i] == u8('?') || tmp[i] == 0 {
					tmp[i] = 0
					continue
				}
				if buffer[i] == 0 {
					buffer[i] = tmp[i]
				} else {
					if buffer[i] != tmp[i] {
						continue steps
					}
				}
			}

			// d := simd.from_array(tmp)
			// m = simd.select(avail, m, d)
			// avail = transmute(simd.boolx16)simd.lanes_ne(m, simd.u8x16{})
			// diff := simd.bit_xor(m, d)
			// ok := simd.reduce_or(diff) == 0

		}
		fmt.println(window)
		break
	}

}

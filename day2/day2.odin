package aoc

import "core:fmt"
import "core:os"


main :: proc() {
	data, ok := os.read_entire_file("./input", context.allocator)
	defer delete(data)


	string_data := string(data)

	Walker :: struct {
		data:  []u8,
		index: int,
		next:  int,
	}

	get_char_value :: proc(c: u8) -> int {
		switch c {
		case 'r':
			return 0
		case 'o':
			return 1
		case 'y':
			return 2
		case 'g':
			return 3
		case 'b':
			return 4
		case 'v':
			return 5
		}
		return -1}

	iter_fields :: proc(walker: ^Walker) -> (u8, u8, bool) {

		is_this_the_end := len(walker.data) - 2 > walker.next

		walker.index = walker.next
		walker.next += 1

		return walker.data[walker.index], walker.data[walker.next], is_this_the_end
	}

	it := Walker {
		data  = data,
		index = 0,
		next  = 0,
	}

	initial := get_char_value('r')
	first := get_char_value(data[0])

	acc := (first - initial - 1) %% 6 + 1

	for current, next in iter_fields(&it) {

		location := get_char_value(current)
		target := get_char_value(next)

		steps := (target - location - 1) %% 6 + 1

		acc += steps
	}

	fmt.println(acc)
}

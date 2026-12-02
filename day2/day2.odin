package aoc
import "core:os"
import "core:strings"


main :: proc() {
	data, ok := os.read_entire_file("./input", context.allocator)
	defer delete(data)


	string_data := string(data)

	Walker :: struct {
		data:  string,
		index: int,
		next:  int,
	}

	iter_fields :: proc(walker: ^Walker) -> (u8, u8, bool) {

		is_this_the_end := len(walker.data) - 1 > walker.index

		walker.index = walker.next
		walker.next += 1

		return walker.data[walker.index], walker.data[walker.next], is_this_the_end
	}

	it := Walker {
		data  = strings(data),
		index = 1,
		next  = 1,
	}

	for line in iter_fields(&it) {

	}
}

Day :: enum {
	R,
	O,
	Y,
	G,
	B,
	V,
}

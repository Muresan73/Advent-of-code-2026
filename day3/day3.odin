package aoc

import "core:fmt"
import "core:mem"
import "core:os"
import "core:strings"

load_grid :: proc(path: string) -> (grid: [][]u8, ok: bool) {
	data, err := os.read_entire_file(path, context.allocator)
	if err != nil do return
	defer delete(data)

	rows: [dynamic][]u8
	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		if len(line) == 0 do continue
		row := make([]u8, len(line))
		copy(row, line) // copies the bytes of the string into the row
		append(&rows, row)
	}
	return rows[:], true
}

main :: proc() {
	mtx, ok := load_grid("input")
	defer {
		for row in mtx do delete(row)
		delete(mtx)
	}

	Gen_comb :: struct {
		size:   int,
		x:      int,
		y:      int,
		window: int,
		offset: int,
	}

	iter_window :: proc(state: ^Gen_comb) -> ([4][2]int, bool) {
		a: [2]int = {state.x, state.y + state.offset}
		b: [2]int = {state.x + state.window - state.offset, state.y}
		c: [2]int = {state.x + state.offset, state.y + state.window}
		d: [2]int = {state.x + state.window, state.y + state.window - state.offset}

		if state.offset >= state.window - 1 {
			state.offset = 0
		} else {

			state.offset += 1
			return {a, b, c, d}, true
		}

		state.y += 1

		if state.y + state.window >= state.size {
			state.x += 1
			state.y = 0
		}
		if state.x + state.window >= state.size {
			state.x = 0
			state.y = 0
			state.window += 1
		}
		if state.window >= state.size {
			return {a, b, c, d}, false

		} else {
			return {a, b, c, d}, true
		}
	}


	it := Gen_comb {
		size   = len(mtx),
		window = 1,
	}
	acc := 0
	for block in iter_window(&it) {
		// buf: [256]byte
		// fmt.println(block[0], block[1], block[2], block[3])
		// fmt.println("Please enter some text:")
		// n, err := os.read(os.stdin, buf[:])

		if mtx[block[0].x][block[0].y] == '#' &&
		   mtx[block[1].x][block[1].y] == '#' &&
		   mtx[block[2].x][block[2].y] == '#' &&
		   mtx[block[3].x][block[3].y] == '#' {
			acc += 1
		}
	}
	fmt.println(acc)
}

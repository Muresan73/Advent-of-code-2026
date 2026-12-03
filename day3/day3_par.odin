package aoc

import "base:intrinsics"
import "core:fmt"
import "core:os"
import "core:strings"
import "core:thread"

load_grid :: proc(path: string) -> (grid: [][]u8, ok: bool) {
	data, err := os.read_entire_file(path, context.allocator)
	if err != nil do return
	defer delete(data)

	rows: [dynamic][]u8
	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		if len(line) == 0 do continue
		row := make([]u8, len(line))
		copy(row, line)
		append(&rows, row)
	}
	return rows[:], true
}

Ctx :: struct {
	mtx:   [][]u8,
	size:  int,
	next:  int, // next window size to hand out (atomic)
	total: int, // global result (atomic)
}

// Count all matches for one window size (read-only on the grid, so thread-safe)
count_window :: proc(mtx: [][]u8, size, w: int) -> int {
	acc := 0
	for x in 0 ..< size - w {
		for y in 0 ..< size - w {
			for o in 0 ..< w {
				if mtx[x][y + o] == '#' &&
				   mtx[x + w - o][y] == '#' &&
				   mtx[x + o][y + w] == '#' &&
				   mtx[x + w][y + w - o] == '#' {
					acc += 1
				}
			}
		}
	}
	return acc
}

worker :: proc(t: ^thread.Thread) {
	ctx := (^Ctx)(t.data)
	local := 0
	for {
		w := intrinsics.atomic_add(&ctx.next, 1)
		if w >= ctx.size do break
		local += count_window(ctx.mtx, ctx.size, w)
	}
	intrinsics.atomic_add(&ctx.total, local)
}

main :: proc() {
	mtx, ok := load_grid("input")
	if !ok {
		fmt.eprintln("could not read input")
		return
	}
	defer {
		for row in mtx do delete(row)
		delete(mtx)
	}

	ctx := Ctx {
		mtx  = mtx,
		size = len(mtx),
		next = 1, // window sizes start at 1
	}

	n := max(os.get_processor_core_count(), 1)
	threads := make([]^thread.Thread, n)
	defer delete(threads)

	for i in 0 ..< n {
		t := thread.create(worker)
		t.data = &ctx
		threads[i] = t
		thread.start(t)
	}
	thread.join_multiple(..threads)
	for t in threads do thread.destroy(t)

	fmt.println(ctx.total)
}

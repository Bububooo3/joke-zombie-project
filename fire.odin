package game

import "core:slice"

UpdateFire :: proc() {
	pass: [dynamic][2]int
	defer delete(pass)

	for row, y in map_cells {
		for object, x in row {
			if object != .FIRE || slice.contains(pass[:], {x, y}) {continue}

			if (map_cells[y][x + 1] == .WALL) {
				map_cells[y][x + 1] = .FIRE
				append(&pass, {x + 1, y})
			}

			if (map_cells[y][x - 1] == .WALL) {
				map_cells[y][x - 1] = .FIRE
				append(&pass, {x - 1, y})
			}

			if (map_cells[y + 1][x] == .WALL) {
				map_cells[y + 1][x] = .FIRE
				append(&pass, {x, y + 1})
			}

			if (map_cells[y - 1][x] == .WALL) {
				map_cells[y - 1][x] = .FIRE
				append(&pass, {x, y - 1})
			}

			map_cells[y][x] = .DARK
		}
	}
}

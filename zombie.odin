package game

import "core:slice"
import rl "vendor:raylib"

DrawZombieAt :: proc(cell: rl.Vector2) {
	rl.DrawRectangleV(cell*cell_size, m_cell_size, rl.GREEN)
}

UpdateZombies :: proc() {
	pass: [dynamic][2]int
	defer delete(pass)

	for row, y in map_cells {
		for object, x in row {
			if object != .ZOMBIE || slice.contains(pass[:], {x, y}) {continue}

			// move towards player position
			plr_cell := GetPlayerCoordinateCell()

			if (int(plr_cell.x) > x) && !slice.contains(zom_unwalkable, map_cells[x + 1][y]) {
				map_cells[y][x + 1] = .ZOMBIE
				map_cells[y][x] = .FIRE
				append(&pass, {x + 1, y})
			} else if (int(plr_cell.x) < x) && !slice.contains(zom_unwalkable, map_cells[x - 1][y]) {
				map_cells[y][x - 1] = .ZOMBIE
				map_cells[y][x] = .FIRE
				append(&pass, {x - 1, y})
			} else if (int(plr_cell.y) > y) && !slice.contains(zom_unwalkable, map_cells[x][y + 1]) {
				map_cells[y + 1][x] = .ZOMBIE
				map_cells[y][x] = .FIRE
				append(&pass, {x, y + 1})
			} else if (int(plr_cell.y) < y) && !slice.contains(zom_unwalkable, map_cells[x][y - 1]) {
				map_cells[y - 1][x] = .ZOMBIE
				map_cells[y][x] = .FIRE
				append(&pass, {x, y - 1})
			}
		}
	}
}

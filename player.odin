package game

import "core:math"
import "core:slice"
import rl "vendor:raylib"

GetPlayerCoordinateCell :: proc() -> rl.Vector2 {
	cell_x := f32(math.floor(plr_pos.x / cell_size))
	cell_y := f32(math.floor(plr_pos.y / cell_size))
	return {cell_x, cell_y}
}


MovePlayer :: proc() {
	l_down := rl.IsKeyDown(.LEFT) || rl.IsKeyDown(.A)
	r_down := rl.IsKeyDown(.RIGHT) || rl.IsKeyDown(.D)
	u_down := rl.IsKeyDown(.UP) || rl.IsKeyDown(.W)
	d_down := rl.IsKeyDown(.DOWN) || rl.IsKeyDown(.S)
	dir_x := i32(r_down) - i32(l_down)
	dir_y := i32(d_down) - i32(u_down)
	if dir_x == 0 && dir_y == 0 {
		accum_offset = 0
		return
	}
	accum_offset += plr_speed * rl.GetFrameTime()
	if math.abs(accum_offset) >= cell_size {
		whole_cell_dist := math.trunc(accum_offset / cell_size) * cell_size
		accum_offset -= whole_cell_dist

		my_pos := GetPlayerCoordinateCell()

		if dir_x != 0 {
			if (dir_x < 0) {
				neighbor := map_cells[int(my_pos.y)][int(my_pos.x) - 1]
				if (!slice.contains(unwalkable, neighbor)) {
					plr_pos.x += f32(dir_x) * whole_cell_dist
				}
			} else {
				neighbor := map_cells[int(my_pos.y)][int(my_pos.x) + 1]
				if (!slice.contains(unwalkable, neighbor)) {
					plr_pos.x += f32(dir_x) * whole_cell_dist
				}
			}
		} else if dir_y != 0 {
			if (dir_y < 0) {
				neighbor := map_cells[int(my_pos.y) - 1][int(my_pos.x)]
				if (!slice.contains(unwalkable, neighbor)) {
					plr_pos.y += f32(dir_y) * whole_cell_dist
				}
			} else {
				neighbor := map_cells[int(my_pos.y) + 1][int(my_pos.x)]
				if (!slice.contains(unwalkable, neighbor)) {
					plr_pos.y += f32(dir_y) * whole_cell_dist
				}
			}
		}
	}
}

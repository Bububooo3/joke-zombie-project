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

// AI generated burger sprite
DrawPlayer :: proc(pos: rl.Vector2, size: rl.Vector2) {
	bun_color := rl.Color{218, 155, 76, 255} // Warm golden-brown bun
	lettuce_col := rl.Color{76, 187, 23, 255} // Crisp green lettuce
	patty_color := rl.Color{92, 46, 22, 255} // Dark brown meat patty

	// Top Bun (top 30% of cell, slightly inset horizontally)
	rl.DrawRectangleV(
		{pos.x + size.x * 0.08, pos.y + size.y * 0.05},
		{size.x * 0.84, size.y * 0.28},
		bun_color,
	)

	// Lettuce (thin wavy/wide strip at 33% height)
	rl.DrawRectangleV({pos.x, pos.y + size.y * 0.33}, {size.x, size.y * 0.14}, lettuce_col)

	// Meat Patty (thick middle layer at 47% height)
	rl.DrawRectangleV(
		{pos.x + size.x * 0.04, pos.y + size.y * 0.47},
		{size.x * 0.92, size.y * 0.28},
		patty_color,
	)

	// Bottom Bun (bottom 20% of cell)
	rl.DrawRectangleV(
		{pos.x + size.x * 0.08, pos.y + size.y * 0.75},
		{size.x * 0.84, size.y * 0.20},
		bun_color,
	)
}

PlayerPower :: proc(n: int) {
	p := GetPlayerCoordinateCell()
	px, py := int(p.x), int(p.y)

	for row, y in map_cells {
		for cell, x in row {
			dx, dy := x - px, y - py
			in_radius := dx * dx + dy * dy <= n * n

			if in_radius && cell == .DARK || cell == .WALL {
				map_cells[y][x] = .FLOOR
			} else if !in_radius && cell == .FLOOR {
				map_cells[y][x] = .WALL
			}

			map_cells[2][2] = .ZOMBIE // tradeoff
		}
	}
}

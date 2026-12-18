package game

// import "core:fmt"
import "core:math"
import "core:slice"
import rl "vendor:raylib"

// Helpers
drawMap :: proc() {
	for i := 0; i < 24; i += 1 {
		map_cells[i][0] = .DARK
	}
	for i := 0; i < 24; i += 1 {
		map_cells[i][24] = .DARK
	}
	for i := 0; i <= 24; i += 1 {
		map_cells[0][i] = .DARK
	}
	for i := 0; i <= 24; i += 1 {
		map_cells[24][i] = .DARK
	}

	for row, y in map_cells {
		for object, x in row {
			switch object {
			case .FIRE:
				rl.DrawRectangleV(cell_size * {f32(x), f32(y)}, m_cell_size * .75, rl.RED)
				rl.DrawRectangleV(
					cell_size * {f32(x), f32(y)} + cell_size / 4,
					m_cell_size * .25,
					rl.YELLOW,
				)
			case .WALL:
				rl.DrawRectangleV(cell_size * {f32(x), f32(y)}, m_cell_size, {176, 159, 139, 255})
			case .DARK:
				rl.DrawRectangleV(cell_size * {f32(x), f32(y)}, m_cell_size, rl.BLACK)
			case .FLOOR:
				rl.DrawRectangleV(cell_size * {f32(x), f32(y)}, m_cell_size, rl.WHITE)
			case .ZOMBIE:
				DrawZombieAt({f32(x), f32(y)})
			}
		}
	}
}

CheckWinCondition :: proc() {
    
}

CheckLoseCondition :: proc() {
    // touched by zombie
}

// Main
main :: proc() {
	// Map Cell Init
	for &row in map_cells[8:18] { 	// Floor
		slice.fill(row[8:18], .FLOOR)
	}

	for i := 8; i < 18; i += 1 {
		map_cells[i][7] = .WALL
	}
	for i := 8; i < 18; i += 1 {
		map_cells[i][18] = .WALL
	}
	for i := 7; i <= 18; i += 1 {
		map_cells[7][i] = .WALL
	}
	for i := 7; i <= 18; i += 1 {
		map_cells[18][i] = .WALL
	}

	map_cells[2][2] = .ZOMBIE

	// Signal Init. REMEMBER TO USE DEFER KILL BC HEAP

	// Wow so intuitive
	rl.InitWindow(width, height, "Live Until You Die")

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)
		MovePlayer()
		drawMap()

		visual_pos = rl.Vector2MoveTowards(visual_pos, plr_pos, plr_speed * rl.GetFrameTime())
		DrawPlayer(plr_pos, m_cell_size) // draw plr

		if rl.IsKeyPressed(.SPACE) {
			PlayerPower(4) // swap walls and floors in radius
		}

		tick_accumulator += rl.GetFrameTime()

		if (tick_accumulator >= tick_mult) {
			tick_accumulator = 0
			current_tick += 1

			if current_tick % zom_tick_speed == 0 {
				UpdateZombies()
			}

			if current_tick % fire_tick_speed == 0 {
				UpdateFire()
			}
		}

		rl.EndDrawing()
	}

	rl.CloseWindow()
}

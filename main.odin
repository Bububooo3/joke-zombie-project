package game

import "core:fmt"
import "core:math"
import rl "vendor:raylib"

// Constants
plr_speed :: 512 // pixels per second
cell_size :: 32
width :: 800
height :: 800

// Globals
plr_pos := rl.Vector2{256, 256}
accum_offset: f32 = 0
last_key_snapshot: [4]bool = {false, false, false, false}

// Helpers
onNewGameFrame :: proc() {
	rl.ClearBackground(rl.BLACK)
}

movePlayer :: proc() {
	if ((rl.IsKeyDown(.LEFT) || rl.IsKeyDown(.A)) ||
		   (rl.IsKeyDown(.RIGHT) || rl.IsKeyDown(.D)) ||
		   (rl.IsKeyDown(.UP) || rl.IsKeyDown(.W)) ||
		   ((rl.IsKeyDown(.DOWN) || rl.IsKeyDown(.S)))) {
		accum_offset += plr_speed * rl.GetFrameTime()
	}

	if math.abs(accum_offset) >= cell_size {
		whole_cell_dist := math.trunc(accum_offset / cell_size) * cell_size

		l_down := rl.IsKeyDown(.LEFT) || rl.IsKeyDown(.A)
		r_down := rl.IsKeyDown(.RIGHT) || rl.IsKeyDown(.D)
		u_down := rl.IsKeyDown(.UP) || rl.IsKeyDown(.W)
		d_down := rl.IsKeyDown(.DOWN) || rl.IsKeyDown(.S)

        // if ((rl.IsKeyDown(.LEFT) || rl.IsKeyDown(.A)) && !l_match) {

        // }

		if (l_down) {
			plr_pos.x -= whole_cell_dist
			accum_offset -= whole_cell_dist
		} else if (r_down) {
			plr_pos.x += whole_cell_dist
			accum_offset -= whole_cell_dist
		} else if (u_down) {
			plr_pos.y -= whole_cell_dist
			accum_offset -= whole_cell_dist
		} else if (d_down) {
			plr_pos.y += whole_cell_dist
			accum_offset -= whole_cell_dist
		}
	}

	last_key_snapshot[0] = rl.IsKeyDown(.LEFT) || rl.IsKeyDown(.A)
	last_key_snapshot[1] = rl.IsKeyDown(.RIGHT) || rl.IsKeyDown(.D)
	last_key_snapshot[2] = rl.IsKeyDown(.UP) || rl.IsKeyDown(.W)
	last_key_snapshot[3] = rl.IsKeyDown(.DOWN) || rl.IsKeyDown(.S)
}

drawMap :: proc() {
	rl.DrawRectangle(200, 200, 400, 400, rl.WHITE)
}

// Main
main :: proc() {
	// Wow so intuitive
	rl.InitWindow(width, height, "Live Until You Die")

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		onNewGameFrame()
		movePlayer()
		drawMap()

		rl.DrawRectangle(auto_cast plr_pos.x, auto_cast plr_pos.y, 32, 32, rl.BLUE) // draw plr

		rl.EndDrawing()
	}


	rl.CloseWindow()
}

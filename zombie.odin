package game

import rl "vendor:raylib"

DrawZombieAt :: proc(cell: rl.Vector2) {
	rl.DrawRectangleV(cell, m_cell_size, rl.GREEN)
}

UpdateZombies :: proc() {
	for row, x in map_cells {
		for object, y in map_cells {
			if object != .ZOMBIE {continue}

            // move towards player position
            
		}
	}
}

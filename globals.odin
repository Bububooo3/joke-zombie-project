package game

import rl "vendor:raylib"

// Objects
Objects :: enum {
	FIRE,
	WALL,
	DARK,
	FLOOR,
	ZOMBIE,
}

// Constants
plr_speed :: 512 // pixels per second
cell_size :: 32
m_cell_size: rl.Vector2 : {32.0, 32.0}
width :: 800
height :: 800
unwalkable: []Objects : {.WALL, .DARK, .ZOMBIE, .FIRE}
zom_unwalkable: []Objects : {.WALL, .ZOMBIE, .FIRE}
zom_tick_speed: int : 1
fire_tick_speed: int : 2


// Globals
plr_pos := rl.Vector2{256, 256}
visual_pos := rl.Vector2{256, 256}
accum_offset: f32 = 0
map_cells: [height / cell_size][width / cell_size]Objects = .DARK
current_tick: int = 0
tick_accumulator: f32 = 0
tick_mult: f32 = .5
ongoing := true
you_win := false
final_sfx_db := false

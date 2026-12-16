package main

import "core:math/rand"
import rl "vendor:raylib"

allocate_level_one :: proc(state: ^LevelState, n_targets: int) -> bool {
	state.targets = make([dynamic]Target, n_targets)
	if state.targets != nil {
		state.is_allocated = true
		return true
	}
	state.is_allocated = false
	return false
}

randomize_trainer_targets :: proc(state: ^LevelState) {
	for &target in state.targets {
		target.x = rand.int32_range(0,rl.GetScreenWidth())
		target.y = rand.int32_range(0,rl.GetScreenHeight())
		target.rad = 3.0
		target.color = rl.WHITE
		target.is_hit = false
	}
}

update_level_one :: proc (state: ^LevelState, dt: f32) {
	mouse := rl.GetMousePosition()
	//fmt.println(mouse.x, mouse.y)	
}

draw_level_one :: proc (state: ^LevelState) {
	for target in state.targets {
		if target.is_hit { continue }
		rl.DrawCircle(target.x, target.y, target.rad, target.color)
	}
}

package main

import "core:math/rand"
import rl "vendor:raylib"
import "core:fmt"

allocate_trainer:: proc(state: ^LevelState, n_targets: int) {
	state.targets = make([dynamic]Target, n_targets)
	if state.targets != nil {
		state.is_allocated = true
		return
	}
	state.is_allocated = false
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

trainer_level_one :: proc (state: ^LevelState) {
	mouse := rl.GetMousePosition()
	fmt.println(mouse.x, mouse.y)	
}

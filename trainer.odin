package main

import "core:math/rand"
import rl "vendor:raylib"
import "core:fmt"


allocate_level_one :: proc(state: ^LevelState, n_targets: int) -> bool {
	state.cam.fovy = 65
	state.cam.projection = .PERSPECTIVE
	state.cam.position = {0.0, 0.0, 0.0} 
	state.cam.target = {0.0, 0.0, 0.0}
	state.cam.up = {0.0, 0.0, 0.0}
	state.cmode = .FIRST_PERSON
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
		target.center.x = cast(f32)rand.int32_range(0,rl.GetScreenWidth())
		target.center.y = cast(f32)rand.int32_range(0,rl.GetScreenHeight())
		target.rad = 10.0
		target.color = rl.WHITE
		target.is_hit = false
	}
}

update_level_one :: proc (state: ^LevelState, dt: f32) {
	if rl.IsMouseButtonPressed(.LEFT){
		mouse := rl.GetMousePosition()
		hit := false
		for &target in state.targets {
			if !target.is_hit && rl.CheckCollisionPointCircle(mouse, target.center, target.rad) {
				//once I make it so that balls can't overlap, this should break
				hit = true
				target.is_hit = true
				state.score+=1
			}
		}
		if !hit {
			state.score-=1
		}
	}
	rl.UpdateCamera(&state.cam, state.cmode)
	//fmt.println(mouse.x, mouse.y)	
}

draw_level_one :: proc (state: ^LevelState) {
	rl.BeginMode3D(state.cam)
	score := fmt.ctprintf("Score: %d", state.score)
	rl.DrawText(score, rl.GetScreenWidth()/2, 0, 15, rl.BLACK)
	for target in state.targets {
		if target.is_hit { continue }
		rl.DrawCircle(cast(i32)target.center.x, cast(i32)target.center.y, target.rad, target.color)
	}
}

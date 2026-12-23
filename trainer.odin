package main

import "core:math/rand"
import rl "vendor:raylib"
import "core:fmt"

CrosshairShape :: enum {
	Classic,
	Dot,
	XShape,
	Circle,
}

Crosshair :: struct {
	shape: CrosshairShape,
	width: i32,
	length: i32,
	gap: i32,
	color: rl.Color
}

draw_xhair :: proc(xhair: ^Crosshair){
	switch xhair.shape {
	case .Classic:
		rl.DrawRectangle((rl.GetScreenWidth()/2.0 + xhair.gap) - (xhair.length/2), (rl.GetScreenHeight()/2.0)-(xhair.width/2), xhair.length, xhair.width, xhair.color)
		rl.DrawRectangle((rl.GetScreenWidth()/2.0 - xhair.gap) - (xhair.length/2), (rl.GetScreenHeight()/2.0)-(xhair.width/2), xhair.length, xhair.width, xhair.color)
		rl.DrawRectangle((rl.GetScreenWidth()/2.0) - (xhair.width/2), (rl.GetScreenHeight()/2.0 + xhair.gap) - (xhair.length/2), xhair.width, xhair.length, xhair.color)
		rl.DrawRectangle((rl.GetScreenWidth()/2.0) - (xhair.width/2), (rl.GetScreenHeight()/2.0 - xhair.gap) - (xhair.length/2), xhair.width, xhair.length, xhair.color)
	case .Dot:
	case .XShape:
	case .Circle:
	}
}

allocate_level_one :: proc(state: ^LevelState, n_targets: int) -> bool {
	state.cam.fovy = 65
	state.cam.projection = .PERSPECTIVE
	state.cam.position = {0.0, 5.0, -10.0} 
	state.cam.target = {0.0, 5.0, 10}
	state.cam.up = {0.0, 1.0, 0}
	state.cmode = .FIRST_PERSON
	state.targets = make([dynamic]Target, n_targets)
	if len(state.targets) != 0 {
		state.is_allocated = true
		fmt.println("alloced targets")
		return true
	}
	state.is_allocated = false
	return false
}

randomize_trainer_targets :: proc(state: ^LevelState) {
	for &target in state.targets {
		target.center.x = cast(f32)rand.int32_range(-10,10)
		target.center.y = cast(f32)rand.int32_range(0,10)
		target.center.z = cast(f32)rand.int32_range(8,9) //idk yet
		target.rad = 1 
		target.color = rl.WHITE
		target.is_hit = false
	}
}

update_level_one :: proc (state: ^LevelState, dt: f32) {
	if rl.IsMouseButtonPressed(.LEFT){
		mouse_ray := rl.GetScreenToWorldRay({f32(rl.GetScreenWidth()/2.0), f32(rl.GetScreenHeight()/2.0)}, state.cam)
		hit := false
		for &target in state.targets {
			collision := rl.GetRayCollisionSphere(mouse_ray, target.center, target.rad)
			if !target.is_hit && collision.hit {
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
	rl.DrawGrid(20, 1.0)
	for target in state.targets {
		if target.is_hit { continue }
		rl.DrawSphere(target.center, target.rad, target.color)
	}
	rl.DrawSphere({0,1,0}, 1, rl.RED)
	rl.DrawCube({0, 5, 10}, 20.0,10.0,0.1,rl.BLUE)
	rl.EndMode3D()
	score := fmt.ctprintf("Score: %d", state.score)
	rl.DrawText(score, rl.GetScreenWidth()/2, 0, 15, rl.BLACK)
}

package main

import "core:os"
import "core:fmt"
import rl "vendor:raylib"
import "core:math/rand"
import "core:time"

FPS :: 144

Target :: struct {
	center: rl.Vector3,
	rad: f32,
	color: rl.Color,
	is_hit: bool,
}

LevelState :: struct {
	targets: [dynamic]Target,
	score: int,
	is_allocated: bool,
	cam: rl.Camera3D,
	cmode: rl.CameraMode,
}

GameState :: enum {
	Menu,
	LvlOne,
	LvlReport,
}


rl_setters :: proc() {
	rl.SetTargetFPS(FPS)
	rl.SetExitKey(.Q)	
	rl.DisableCursor()
}

run :: proc() -> int {
	fmt.println("Aim Trainer v1.0.0")
	rl.InitWindow(1600, 900, "Aim Trainer")
	rl.ToggleFullscreen()
	rl_setters()
	game_state := GameState.LvlOne
	lvl_one_state := LevelState{}
	xhair := Crosshair {
		shape = .Classic,
		length = 10,
		width = 5,
		gap = 10,
		color = rl.MAGENTA
	}
	rl.BeginDrawing()
	rl.EndDrawing()

	for !rl.WindowShouldClose() {
		dt := rl.GetFrameTime()

		switch game_state {
		case .Menu: fmt.println("Updating Menu")
		case .LvlOne: 
			if lvl_one_state.is_allocated {
				update_level_one(&lvl_one_state, dt)
			} else {
				if !allocate_level_one(&lvl_one_state, 10) { panic("Could not allocate level one") }
				randomize_trainer_targets(&lvl_one_state)
			}
		case .LvlReport: fmt.println("Updating Report")
		}
		rl.BeginDrawing()
		rl.ClearBackground(rl.GRAY)
		rl.DrawFPS(0, 0)	
		switch game_state {
		case .Menu: fmt.println("Draw Menu")
		case .LvlOne: 
			draw_level_one(&lvl_one_state)
			draw_xhair(&xhair)
		case .LvlReport: fmt.println("Draw Report")
		}
		rl.EndDrawing()
		//for the temp string
        free_all(context.temp_allocator)
	}	
	return 0
}

main :: proc() {
	os.exit(run())
}

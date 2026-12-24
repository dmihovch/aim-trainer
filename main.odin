package main

import gfx "graphics"
import "core:os"
import "core:fmt"
import "core:math/rand"
import "core:time"

FPS :: 144

Target :: struct {
	center: gfx.Vec3,
	rad: f32,
	color: gfx.Color,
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
	trainer := LevelState{}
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
		case .Trainer: 
			if trainer.is_allocated {
				update_level_one(&trainer, dt)
			} else {
				if !allocate_level_one(&trainer, 10) { panic("Could not allocate level one") }
				randomize_trainer_targets(&trainer)
			}
		case .LvlReport: fmt.println("Updating Report")
		}
		rl.BeginDrawing()
		rl.ClearBackground(rl.GRAY)
		rl.DrawFPS(0, 0)	
		switch game_state {
		case .Menu: fmt.println("Draw Menu")
		case .LvlOne: 
			draw_level_one(&trainer)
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

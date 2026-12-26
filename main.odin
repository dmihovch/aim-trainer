package main

import rl "vendor:raylib"
import trnr "trainer"
import plyr "player"
import "core:os"
import "core:fmt"

DEFAULT_SCREEN_WIDTH :: 1280 
DEFAULT_SCREEN_HEIGHT :: 960
FPS :: 144

GameState :: enum {
	Menu,
	Trainer,
	Report,
	Settings,
}

rl_setters :: proc () { 
	rl.DisableCursor()
	rl.ToggleFullscreen()
}

run :: proc() -> int {
	fmt.println("Aim Trainer v1.0.0")
	rl.InitWindow(1600, 900, "Aim Trainer")
	rl.ToggleFullscreen()
	rl_setters()
	game_state := GameState.Trainer
	trainer := trnr.TrainerState{}
	xhair := plyr.Crosshair{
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
				trnr.update_level_one(&trainer, dt)
			} else {
				if !trnr.allocate_level_one(&trainer, 10) { panic("Could not allocate level one") }
				trnr.randomize_trainer_targets(&trainer)
			}
		case .Report: fmt.println("Updating Report")
		case .Settings: fmt.println("Updating Settings")
		}
		rl.BeginDrawing()
		rl.ClearBackground(rl.GRAY)
		rl.DrawFPS(0, 0)	
		switch game_state {
		case .Menu: fmt.println("Draw Menu")
		case .Trainer: 
			trnr.draw_level_one(&trainer)
			plyr.draw_xhair(&xhair)
		case .Report: fmt.println("Draw Report")
		case .Settings: fmt.println("Draw Settings")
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

package main

import "core:os"
import "core:fmt"
import rl "vendor:raylib"
import "core:math/rand"
import "core:time"

FPS :: 144

Target :: struct {
	x: i32,
	y: i32,
	rad: f32,
	color: rl.Color,
	is_hit: bool,
}

LevelState :: struct {
	targets: [dynamic]Target,
	score: int,
	is_allocated: bool,
}

run :: proc() -> int {
	fmt.println("Aim Trainer v1.0.0")
	rl.InitWindow(800, 600, "Aim Trainer")
	//rl.ToggleFullscreen()
	rl.SetTargetFPS(FPS)
	rl.SetExitKey(.Q)	
	rl.SetMouseCursor(.CROSSHAIR)
	for !rl.WindowShouldClose() {
		rl.BeginDrawing()

		rl.ClearBackground(rl.RED)
		rl.DrawFPS(0, 0)	
		trainer_level_one()

		rl.EndDrawing()
	}

	return 0
}

main :: proc() {
	os.exit(run())
}

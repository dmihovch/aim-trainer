package settings

import gfx "../graphics"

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
	color: gfx.Color
}

DeveloperSettings :: struct {
	noclip: bool,
}

PlayerSettings :: struct {
	fov: int,
	xhair: Crosshair,
	sensitivity: f32,
}

TrainerSettings :: struct {
	target_color: gfx.Color,
	target_size_min: i32,
	target_size_max: i32,
	n_targets: i32,
}

AppSettings :: struct {
	fps: u32,
	screen_width: u32,
	screen_height: u32,
}

Settings :: struct {
	player: PlayerSettings,
	game: TrainerSettings,
	app: AppSettings,
	dev: DeveloperSettings,
}

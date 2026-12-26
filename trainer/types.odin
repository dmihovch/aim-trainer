package trainer

import rl "vendor:raylib"

Target :: struct {
	center: rl.Vector3,
	rad: f32,
	color: rl.Color,
	is_hit: bool,
}

TrainerState :: struct {
	targets: [dynamic]Target,
	score: int,
	is_allocated: bool,
	cam: rl.Camera3D,
	cmode: rl.CameraMode,
}

TrainerSettings :: struct {
	target_color: rl.Color,
	target_size_min: i32,
	target_size_max: i32,
	n_targets: i32,
}

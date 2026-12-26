package player

import rl "vendor:raylib"

PlayerSettings :: struct {
	fov: int,
	xhair: Crosshair,
	sensitivity: f32,
}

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

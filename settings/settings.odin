package settings

import plyr  "../player"
import trnr "../trainer"
import app "../app"
import dev "../developer"

Settings :: struct {
	player: plyr.PlayerSettings,
	trainer: trnr.TrainerSettings,
	app: app.AppSettings,
	dev: dev.DeveloperSettings,
}

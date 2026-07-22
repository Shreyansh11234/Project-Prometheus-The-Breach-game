extends Node

## UI Sound Manager — handles all UI audio feedback
## Autoloaded as "UISounds"

var _players: Dictionary = {}

func _ready() -> void:
	var sound_names := ["click", "hover", "alert", "radio_static", "alarm",
		"door_seal", "transmission", "tesseract", "countdown", "explosion"]
	for sn in sound_names:
		var player := AudioStreamPlayer.new()
		player.bus = "Master"
		player.name = sn
		add_child(player)
		_players[sn] = player

func play(sound_name: String) -> void:
	if _players.has(sound_name):
		var player: AudioStreamPlayer = _players[sound_name]
		if player.stream:
			player.play()

func play_click() -> void: play("click")
func play_hover() -> void: play("hover")
func play_alert() -> void: play("alert")
func play_alarm() -> void: play("alarm")
func play_radio_static() -> void: play("radio_static")
func play_door_seal() -> void: play("door_seal")
func play_transmission() -> void: play("transmission")
func play_tesseract() -> void: play("tesseract")

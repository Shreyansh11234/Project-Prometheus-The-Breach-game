extends Control

var narration = [
	{"text": "", "type": "PAUSE", "duration": 0.5},
	{"text": "For thousands of years...", "type": "NARRATOR", "duration": 3.0},
	{"text": "Humanity looked toward the stars searching for answers.", "type": "NARRATOR", "duration": 3.5},
	{"text": "In the year 2126...", "type": "NARRATOR", "duration": 2.5},
	{"text": "We finally discovered a way to bend space itself.", "type": "NARRATOR", "duration": 3.5},
	{"text": "[Scientists working. Quantum computers. Massive particle accelerators.]", "type": "STAGE_DIRECTION", "duration": 3.0},
	{"text": "After decades of research into quantum physics...", "type": "NARRATOR", "duration": 3.0},
	{"text": "Dark energy...", "type": "NARRATOR", "duration": 2.0},
	{"text": "And exotic matter...", "type": "NARRATOR", "duration": 2.0},
	{"text": "The world's greatest scientific minds began Project Prometheus.", "type": "NARRATOR", "duration": 4.0},
	{"text": "[The Prometheus Research Facility. Huge underground complex.]", "type": "STAGE_DIRECTION", "duration": 3.0},
	{"text": "Our goal was simple.", "type": "NARRATOR", "duration": 2.5},
	{"text": "", "type": "PAUSE", "duration": 1.5},
	{"text": "Open humanity's first stable wormhole.", "type": "NARRATOR", "duration": 3.5},
	{"text": "[Countdown: 10... 9... 8...]", "type": "STAGE_DIRECTION", "duration": 3.0},
	{"text": "The experiment succeeded.", "type": "NARRATOR", "duration": 2.5},
	{"text": "[Huge flash. Applause. People cheering.]", "type": "STAGE_DIRECTION", "duration": 2.5},
	{"text": "", "type": "PAUSE", "duration": 1.0},
	{"text": "For exactly...", "type": "NARRATOR", "duration": 2.0},
	{"text": "", "type": "PAUSE", "duration": 1.5},
	{"text": "Seventeen seconds.", "type": "NARRATOR", "duration": 3.0},
	{"text": "[Monitors flashing. Containment warnings. Scientists panic.]", "type": "STAGE_DIRECTION", "duration": 3.0},
	{"text": "We believed we had connected to another point in our universe.", "type": "NARRATOR", "duration": 4.0},
	{"text": "", "type": "PAUSE", "duration": 1.5},
	{"text": "We were wrong.", "type": "NARRATOR", "duration": 3.0},
	{"text": "[Huge shockwave. Emergency lights. Scientists running.]", "type": "STAGE_DIRECTION", "duration": 3.0},
	{"text": "The wormhole had connected to another dimension.", "type": "NARRATOR", "duration": 4.0},
	{"text": "", "type": "PAUSE", "duration": 2.0},
	{"text": "Something...", "type": "NARRATOR", "duration": 2.0},
	{"text": "", "type": "PAUSE", "duration": 1.5},
	{"text": "...came through.", "type": "NARRATOR", "duration": 3.0},
	{"text": "", "type": "PAUSE", "duration": 2.0},
	{"text": "These entities obey laws of physics different from our own.", "type": "NARRATOR", "duration": 4.0},
	{"text": "They can imitate our voices.", "type": "NARRATOR", "duration": 3.0},
	{"text": "Manipulate our minds.", "type": "NARRATOR", "duration": 2.5},
	{"text": "Disappear...", "type": "NARRATOR", "duration": 2.0},
	{"text": "...and appear anywhere.", "type": "NARRATOR", "duration": 2.5},
	{"text": "We cannot predict them.", "type": "NARRATOR", "duration": 2.5},
	{"text": "We cannot understand them.", "type": "NARRATOR", "duration": 2.5},
	{"text": "We can only contain them.", "type": "NARRATOR", "duration": 3.0},
	{"text": "", "type": "PAUSE", "duration": 2.0},
	{"text": "Containment Failure.", "type": "COMPUTER", "duration": 2.5},
	{"text": "Facility Lockdown Initiated.", "type": "COMPUTER", "duration": 2.5},
	{"text": "Security Director Located.", "type": "COMPUTER", "duration": 2.5},
	{"text": "Transferring Command Authority.", "type": "COMPUTER", "duration": 3.0},
	{"text": "", "type": "PAUSE", "duration": 2.0},
	{"text": "[Computer monitors begin turning on. One. Two. Three. Four.]", "type": "STAGE_DIRECTION", "duration": 4.0},
	{"text": "[The control room slowly fades in. Alarms echo throughout the bunker.]", "type": "STAGE_DIRECTION", "duration": 4.0},
	{"text": "Welcome, Security Director.", "type": "COMPUTER", "duration": 3.0},
	{"text": "", "type": "PAUSE", "duration": 1.5},
	{"text": "The future of humanity now depends on you.", "type": "COMPUTER", "duration": 4.0},
	{"text": "", "type": "PAUSE", "duration": 2.0}
]

var current_index = 0
var text_label: Label
var sequence_timer: Timer

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	
	# Black background
	var bg = ColorRect.new()
	bg.color = Color.BLACK
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	
	# Text Label
	text_label = Label.new()
	text_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	text_label.offset_left = -400
	text_label.offset_right = 400
	text_label.offset_top = -100
	text_label.offset_bottom = 100
	text_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	text_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	text_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	add_child(text_label)
	
	# CRT Overlay
	var crt = ColorRect.new()
	crt.set_anchors_preset(Control.PRESET_FULL_RECT)
	crt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var crt_mat = ShaderMaterial.new()
	if ResourceLoader.exists("res://shaders/crt_overlay.gdshader"):
		crt_mat.shader = load("res://shaders/crt_overlay.gdshader")
	crt.material = crt_mat
	add_child(crt)

	# Skip Text (Clean grey-colored text button rendered on top of CRT overlay)
	var skip_btn = Button.new()
	skip_btn.text = "SKIP INTRO >>"
	skip_btn.flat = true
	skip_btn.add_theme_color_override("font_color", Color("#8a9aaa"))
	skip_btn.add_theme_color_override("font_hover_color", Color("#ffb000"))
	skip_btn.add_theme_color_override("font_pressed_color", Color("#ffffff"))
	skip_btn.add_theme_font_size_override("font_size", 16)
	
	skip_btn.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	skip_btn.offset_left = -200
	skip_btn.offset_right = -40
	skip_btn.offset_top = -70
	skip_btn.offset_bottom = -30
	skip_btn.pressed.connect(_on_skip_pressed)
	add_child(skip_btn)
	
	sequence_timer = Timer.new()
	sequence_timer.one_shot = true
	sequence_timer.timeout.connect(_play_next_entry)
	add_child(sequence_timer)
	
	_play_next_entry()

func _play_next_entry() -> void:
	if current_index >= narration.size():
		_on_skip_pressed()
		return
		
	var entry = narration[current_index]
	var entry_text = entry["text"]
	var entry_type = entry["type"]
	var duration = entry["duration"]
	
	current_index += 1
	
	text_label.modulate.a = 0.0
	text_label.visible_ratio = 0.0
	
	if entry_type == "PAUSE":
		sequence_timer.start(duration)
		return
		
	text_label.text = entry_text
	
	if entry_type == "NARRATOR":
		text_label.add_theme_color_override("font_color", Color("#ffb000"))
		text_label.add_theme_font_size_override("font_size", 32)
	elif entry_type == "COMPUTER":
		text_label.add_theme_color_override("font_color", Color("#ffb000"))
		text_label.add_theme_font_size_override("font_size", 28)
	elif entry_type == "STAGE_DIRECTION":
		text_label.add_theme_color_override("font_color", Color("#3a4a5a"))
		text_label.add_theme_font_size_override("font_size", 20)
	
	var tween = create_tween()
	tween.tween_property(text_label, "modulate:a", 1.0, 0.2)
	
	var typing_time = min(duration * 0.7, entry_text.length() * 0.05)
	var type_tween = create_tween()
	type_tween.tween_property(text_label, "visible_ratio", 1.0, typing_time)
	
	var fade_out_tween = create_tween()
	fade_out_tween.tween_property(text_label, "modulate:a", 0.0, 0.5).set_delay(duration - 0.5)
	
	sequence_timer.start(duration)

func _on_skip_pressed() -> void:
	# If clicked before "Welcome, Security Director" (index 51)
	if current_index < 51:
		sequence_timer.stop()
		current_index = 51
		_play_next_entry()
	else:
		get_tree().change_scene_to_file("res://scenes/hud/hud.tscn")

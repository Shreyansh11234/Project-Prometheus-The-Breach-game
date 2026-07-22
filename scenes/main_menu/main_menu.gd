extends Control

var original_title = "PROJECT PROMETHEUS"
var glitch_chars = "!@#$%^&*()_+-=[]{}|;':,.<>/?"

func _ready() -> void:
	# Background
	var bg = ColorRect.new()
	bg.color = Color("#050505")
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	
	# Title
	var title = Label.new()
	title.name = "Title"
	title.text = "PROJECT PROMETHEUS"
	title.add_theme_color_override("font_color", Color("#ffb000"))
	title.add_theme_font_size_override("font_size", 72)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	title.offset_top = 120
	title.offset_bottom = 220
	title.modulate.a = 0
	add_child(title)
	
	# Divider
	var divider = ColorRect.new()
	divider.color = Color("#664400")
	divider.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	divider.offset_left = -200
	divider.offset_right = 200
	divider.offset_top = 230
	divider.offset_bottom = 232
	divider.modulate.a = 0
	add_child(divider)
	
	# Subtitle
	var subtitle = Label.new()
	subtitle.name = "Subtitle"
	subtitle.text = "THE BREACH"
	subtitle.add_theme_color_override("font_color", Color("#ff2244"))
	subtitle.add_theme_font_size_override("font_size", 36)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	subtitle.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	subtitle.offset_top = 250
	subtitle.offset_bottom = 300
	subtitle.modulate.a = 0
	add_child(subtitle)
	
	# Buttons VBox
	var vbox = VBoxContainer.new()
	vbox.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	vbox.offset_left = -140
	vbox.offset_right = 140
	vbox.offset_top = 360
	vbox.add_theme_constant_override("separation", 16)
	add_child(vbox)
	
	var btn_names = ["NEW GAME", "CONTINUE", "SETTINGS", "QUIT"]
	var buttons = []
	for b_name in btn_names:
		var btn = Button.new()
		btn.text = b_name
		btn.custom_minimum_size = Vector2(280, 48)
		
		var style_normal = StyleBoxFlat.new()
		style_normal.bg_color = Color("#0a0a0a", 0.8)
		style_normal.border_color = Color("#664400")
		style_normal.border_width_bottom = 1
		style_normal.border_width_top = 1
		style_normal.border_width_left = 1
		style_normal.border_width_right = 1
		style_normal.corner_radius_top_left = 4
		style_normal.corner_radius_top_right = 4
		style_normal.corner_radius_bottom_left = 4
		style_normal.corner_radius_bottom_right = 4
		btn.add_theme_stylebox_override("normal", style_normal)
		
		var style_hover = StyleBoxFlat.new()
		style_hover.bg_color = Color("#ffb000", 0.15)
		style_hover.border_color = Color("#ffb000")
		style_hover.border_width_bottom = 2
		style_hover.border_width_top = 2
		style_hover.border_width_left = 2
		style_hover.border_width_right = 2
		style_hover.corner_radius_top_left = 4
		style_hover.corner_radius_top_right = 4
		style_hover.corner_radius_bottom_left = 4
		style_hover.corner_radius_bottom_right = 4
		btn.add_theme_stylebox_override("hover", style_hover)
		
		var style_pressed = StyleBoxFlat.new()
		style_pressed.bg_color = Color("#ffb000", 0.3)
		style_pressed.border_color = Color("#ffb000")
		style_pressed.border_width_bottom = 2
		style_pressed.border_width_top = 2
		style_pressed.border_width_left = 2
		style_pressed.border_width_right = 2
		style_pressed.corner_radius_top_left = 4
		style_pressed.corner_radius_top_right = 4
		style_pressed.corner_radius_bottom_left = 4
		style_pressed.corner_radius_bottom_right = 4
		btn.add_theme_stylebox_override("pressed", style_pressed)
		
		btn.add_theme_color_override("font_color", Color("#e0e8f0"))
		btn.add_theme_color_override("font_hover_color", Color("#ffb000"))
		btn.add_theme_color_override("font_pressed_color", Color("#ffb000"))
		
		btn.modulate.a = 0
		vbox.add_child(btn)
		buttons.append(btn)
		
		if b_name == "NEW GAME":
			btn.pressed.connect(_on_new_game_pressed)
		elif b_name == "QUIT":
			btn.pressed.connect(func(): get_tree().quit())
		else:
			btn.pressed.connect(func(): pass)

	# Version Label
	var version = Label.new()
	version.text = "v0.1.0 — CLASSIFIED"
	version.add_theme_color_override("font_color", Color("#5a6a7a"))
	version.add_theme_font_size_override("font_size", 14)
	version.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	version.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	version.offset_top = -30
	version.offset_bottom = -10
	version.modulate.a = 0
	add_child(version)
	
	# CRT Overlay
	var crt = ColorRect.new()
	crt.set_anchors_preset(Control.PRESET_FULL_RECT)
	crt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var crt_mat = ShaderMaterial.new()
	if ResourceLoader.exists("res://shaders/crt_overlay.gdshader"):
		crt_mat.shader = load("res://shaders/crt_overlay.gdshader")
	crt.material = crt_mat
	add_child(crt)
	
	# Glitch Timer
	var glitch_timer = Timer.new()
	glitch_timer.name = "Timer"
	glitch_timer.one_shot = true
	glitch_timer.timeout.connect(_on_glitch)
	add_child(glitch_timer)
	glitch_timer.start(randf_range(2.0, 6.0))
	
	# Animations
	var tween = create_tween()
	tween.tween_property(title, "modulate:a", 1.0, 1.5).set_delay(0.5)
	
	var tween_sub = create_tween()
	tween_sub.tween_property(subtitle, "modulate:a", 1.0, 1.0).set_delay(0.3 + 1.5 + 0.5)
	tween_sub.parallel().tween_property(divider, "modulate:a", 1.0, 1.0)
	
	var tween_btns = create_tween()
	var base_delay = 3.3
	for i in range(buttons.size()):
		tween_btns.tween_property(buttons[i], "modulate:a", 1.0, 0.4).set_delay(base_delay + i * 0.1)
	tween_btns.parallel().tween_property(version, "modulate:a", 1.0, 1.0).set_delay(base_delay + 0.5)

func _on_glitch() -> void:
	var title = get_node("Title") as Label
	if title:
		var glitched = ""
		for i in range(original_title.length()):
			if original_title[i] == " ":
				glitched += " "
			elif randf() < 0.3:
				glitched += glitch_chars[randi() % glitch_chars.length()]
			else:
				glitched += original_title[i]
		title.text = glitched
		
		await get_tree().create_timer(0.1).timeout
		title.text = original_title
	
	var glitch_timer = get_node("Timer")
	if glitch_timer:
		glitch_timer.start(randf_range(2.0, 6.0))

func _on_new_game_pressed() -> void:
	var overlay = ColorRect.new()
	overlay.color = Color.BLACK
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.modulate.a = 0
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(overlay)
	
	var tween = create_tween()
	tween.tween_property(overlay, "modulate:a", 1.0, 1.0)
	await tween.finished
	get_tree().change_scene_to_file("res://scenes/cinematic/opening_cinematic.tscn")

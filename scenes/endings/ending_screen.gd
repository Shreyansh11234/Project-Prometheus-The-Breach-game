extends Control

@export var ending_id: int = 1

var endings := {
	1: {
		"title": "ENDING I",
		"subtitle": "THE LAST TRANSMISSION",
		"category": "CONTAINMENT FAILURE",
		"color": Color("#ff2244"),
		"epilogue": "Sometimes the greatest mistake isn't opening the door...\n...it's failing to close it.",
		"description": "The facility fell. The wormhole continues to expand.\nNo one survived.\n\n72 hours later, military satellites detected\na massive energy anomaly spreading from the facility.\nThe entities have begun to emerge."
	},
	2: {
		"title": "ENDING II",
		"subtitle": "THE LAST SACRIFICE",
		"category": "PROTOCOL OMEGA",
		"color": Color("#ffb000"),
		"epilogue": "The city was lost.\nHumanity was saved.",
		"description": "The quantum containment field expanded across a 10 km radius.\nThe wormhole collapsed. Every entity disappeared.\nThe city was destroyed. The laboratory was erased.\n\nYears later, a memorial stands where the city once existed.\nIts inscription reads:\n\n'They chose humanity over themselves.'"
	},
	3: {
		"title": "ENDING III",
		"subtitle": "THE BEGINNING OF THE END",
		"category": "EMERGENCY SHUTDOWN",
		"color": Color("#ffaa00"),
		"epilogue": "You escaped the facility.\nThe nightmare escaped with you.",
		"description": "The entities escaped the laboratory.\nCities lost communication. Governments collapsed.\nMilitary forces failed.\n\nThe world population began to fall.\n\nSomeone knocks on the shelter door.\nA familiar voice says: 'Director... Open the door.'\n\nTO BE CONTINUED IN\nPROJECT PROMETHEUS II"
	}
}

func _ready() -> void:
	var end_data = endings.get(ending_id, endings[1])
	
	# Background
	var bg = ColorRect.new()
	bg.color = Color.BLACK
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)
	
	# Header
	var header = Label.new()
	header.text = "PROJECT PROMETHEUS: THE BREACH"
	header.add_theme_color_override("font_color", Color("#ffb000"))
	header.add_theme_font_size_override("font_size", 20)
	header.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	header.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	header.offset_top = 40
	header.offset_bottom = 70
	header.modulate.a = 0
	add_child(header)
	
	# Ending Title
	var title = Label.new()
	title.text = end_data["title"]
	title.add_theme_color_override("font_color", end_data["color"])
	title.add_theme_font_size_override("font_size", 56)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	title.offset_top = 100
	title.offset_bottom = 170
	title.modulate.a = 0
	add_child(title)
	
	# Subtitle
	var subtitle = Label.new()
	subtitle.text = end_data["subtitle"]
	subtitle.add_theme_color_override("font_color", end_data["color"])
	subtitle.add_theme_font_size_override("font_size", 32)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	subtitle.offset_top = 170
	subtitle.offset_bottom = 210
	subtitle.modulate.a = 0
	add_child(subtitle)
	
	# Category
	var category = Label.new()
	category.text = "[" + end_data["category"] + "]"
	category.add_theme_color_override("font_color", Color("#5a6a7a"))
	category.add_theme_font_size_override("font_size", 20)
	category.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	category.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	category.offset_top = 220
	category.offset_bottom = 250
	category.modulate.a = 0
	add_child(category)
	
	# Divider
	var divider = ColorRect.new()
	divider.color = Color("#1e1e1e")
	divider.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	divider.offset_left = -300
	divider.offset_right = 300
	divider.offset_top = 270
	divider.offset_bottom = 272
	divider.modulate.a = 0
	add_child(divider)
	
	# Epilogue
	var epilogue = Label.new()
	epilogue.text = end_data["epilogue"]
	epilogue.add_theme_color_override("font_color", Color("#e0e8f0"))
	epilogue.add_theme_font_size_override("font_size", 24)
	epilogue.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	epilogue.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	epilogue.offset_top = 310
	epilogue.offset_bottom = 390
	epilogue.visible_ratio = 0
	epilogue.modulate.a = 0
	add_child(epilogue)
	
	# Description
	var description = Label.new()
	description.text = end_data["description"]
	description.add_theme_color_override("font_color", Color("#5a6a7a"))
	description.add_theme_font_size_override("font_size", 18)
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	description.offset_top = 420
	description.offset_bottom = 570
	description.modulate.a = 0
	add_child(description)
	
	# Return Button
	var btn = Button.new()
	btn.text = "RETURN TO MENU"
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
	
	btn.set_anchors_and_offsets_preset(Control.PRESET_CENTER_BOTTOM)
	btn.offset_left = -140
	btn.offset_right = 140
	btn.offset_top = -100
	btn.offset_bottom = -52
	btn.pressed.connect(_on_return_pressed)
	btn.modulate.a = 0
	add_child(btn)
	
	# Entrance Animation
	var t = create_tween()
	t.tween_property(header, "modulate:a", 1.0, 0.5)
	t.tween_property(title, "modulate:a", 1.0, 0.5)
	t.tween_property(subtitle, "modulate:a", 1.0, 0.5)
	t.tween_property(category, "modulate:a", 1.0, 0.3)
	t.parallel().tween_property(divider, "modulate:a", 1.0, 0.3)
	
	t.tween_property(epilogue, "modulate:a", 1.0, 0.1)
	t.tween_property(epilogue, "visible_ratio", 1.0, 2.0)
	
	t.tween_property(description, "modulate:a", 1.0, 1.0).set_delay(0.5)
	t.tween_property(btn, "modulate:a", 1.0, 0.5)

func _on_return_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn")

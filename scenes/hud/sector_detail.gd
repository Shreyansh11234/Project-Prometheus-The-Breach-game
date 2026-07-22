extends Control

var sector_id: String = ""

var title_lbl: Label
var stat_lbl: Label
var threat_bar: ProgressBar
var sci_lbl: Label
var temp_lbl: Label
var pwr_lbl: Label
var door_lbl: Label
var drone_lbl: Label
var ent_lbl: Label

var therm_bar: ProgressBar
var mot_bar: ProgressBar
var quant_bar: ProgressBar

var panel: PanelContainer

func _ready():
	_build_ui()
	var tween = create_tween()
	panel.scale = Vector2(0.9, 0.9)
	modulate.a = 0
	tween.tween_property(self, "modulate:a", 1.0, 0.3)
	tween.parallel().tween_property(panel, "scale", Vector2.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

func _build_ui():
	var bg = ColorRect.new()
	bg.color = Color(0, 0, 0, 0.7)
	bg.set_anchors_preset(PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(bg)
	
	panel = PanelContainer.new()
	panel.custom_minimum_size = Vector2(700, 500)
	panel.set_anchors_preset(PRESET_CENTER)
	var psb = StyleBoxFlat.new()
	psb.bg_color = Color("#0a0a0a")
	psb.border_color = Color("#ffb000")
	psb.border_width_left = 2; psb.border_width_right = 2; psb.border_width_top = 2; psb.border_width_bottom = 2
	psb.corner_radius_top_left = 6; psb.corner_radius_top_right = 6; psb.corner_radius_bottom_left = 6; psb.corner_radius_bottom_right = 6
	psb.content_margin_left = 20; psb.content_margin_right = 20; psb.content_margin_top = 20; psb.content_margin_bottom = 20
	panel.add_theme_stylebox_override("panel", psb)
	panel.pivot_offset = Vector2(350, 250)
	add_child(panel)
	
	var vbox = VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 15)
	panel.add_child(vbox)
	
	var header = HBoxContainer.new()
	vbox.add_child(header)
	title_lbl = Label.new()
	title_lbl.add_theme_color_override("font_color", Color("#ffb000"))
	title_lbl.add_theme_font_size_override("font_size", 24)
	title_lbl.size_flags_horizontal = SIZE_EXPAND_FILL
	header.add_child(title_lbl)
	
	var close_btn = Button.new()
	close_btn.text = "X"
	close_btn.pressed.connect(_close)
	header.add_child(close_btn)
	
	stat_lbl = Label.new()
	vbox.add_child(stat_lbl)
	
	var threat_hbox = HBoxContainer.new()
	var t_lbl = Label.new()
	t_lbl.text = "THREAT LEVEL:"
	threat_hbox.add_child(t_lbl)
	threat_bar = ProgressBar.new()
	threat_bar.size_flags_horizontal = SIZE_EXPAND_FILL
	var ts = StyleBoxFlat.new()
	ts.bg_color = Color("#ff2244")
	threat_bar.add_theme_stylebox_override("fill", ts)
	threat_hbox.add_child(threat_bar)
	vbox.add_child(threat_hbox)
	
	var grid = GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 40)
	grid.add_theme_constant_override("v_separation", 10)
	vbox.add_child(grid)
	
	sci_lbl = Label.new(); grid.add_child(_make_info_row("SCIENTISTS:", sci_lbl))
	temp_lbl = Label.new(); grid.add_child(_make_info_row("TEMPERATURE:", temp_lbl))
	pwr_lbl = Label.new(); grid.add_child(_make_info_row("POWER:", pwr_lbl))
	door_lbl = Label.new(); grid.add_child(_make_info_row("DOORS:", door_lbl))
	drone_lbl = Label.new(); grid.add_child(_make_info_row("DRONES:", drone_lbl))
	ent_lbl = Label.new(); grid.add_child(_make_info_row("ENTITIES:", ent_lbl))
	
	var sens_lbl = Label.new()
	sens_lbl.text = "SENSOR READINGS"
	sens_lbl.add_theme_color_override("font_color", Color("#664400"))
	vbox.add_child(sens_lbl)
	
	therm_bar = ProgressBar.new(); vbox.add_child(_make_sensor_row("THERMAL", therm_bar))
	mot_bar = ProgressBar.new(); vbox.add_child(_make_sensor_row("MOTION", mot_bar))
	quant_bar = ProgressBar.new(); vbox.add_child(_make_sensor_row("QUANTUM", quant_bar))
	
	var actions = HBoxContainer.new()
	actions.alignment = BoxContainer.ALIGNMENT_CENTER
	actions.add_theme_constant_override("separation", 10)
	vbox.add_child(actions)
	
	var seal = Button.new(); seal.text = "SEAL DOORS"; seal.add_theme_color_override("font_color", Color("#ffaa00")); actions.add_child(seal)
	var pwr = Button.new(); pwr.text = "REROUTE POWER"; pwr.add_theme_color_override("font_color", Color("#ffb000")); actions.add_child(pwr)
	var drone = Button.new(); drone.text = "DEPLOY DRONE"; drone.add_theme_color_override("font_color", Color("#ffb000")); actions.add_child(drone)
	var evac = Button.new(); evac.text = "EVACUATE"; evac.add_theme_color_override("font_color", Color("#ff2244")); actions.add_child(evac)
	
	seal.pressed.connect(func(): if GameState.has_method("get_sector_status_text"): GameState.blast_doors[sector_id] = true; _close())
	pwr.pressed.connect(func(): _close())
	drone.pressed.connect(func(): _close())
	evac.pressed.connect(func(): _close())

func _make_info_row(title: String, val_lbl: Label) -> HBoxContainer:
	var hb = HBoxContainer.new()
	var l = Label.new()
	l.text = title
	l.custom_minimum_size = Vector2(120, 0)
	l.add_theme_color_override("font_color", Color("#5a6a7a"))
	hb.add_child(l)
	hb.add_child(val_lbl)
	return hb

func _make_sensor_row(title: String, bar: ProgressBar) -> HBoxContainer:
	var hb = HBoxContainer.new()
	var l = Label.new()
	l.text = title
	l.custom_minimum_size = Vector2(100, 0)
	hb.add_child(l)
	bar.size_flags_horizontal = SIZE_EXPAND_FILL
	hb.add_child(bar)
	return hb

func set_sector(id: String):
	sector_id = id
	title_lbl.text = id
	if not GameState.sectors.has(id): return
	var dat = GameState.sectors[id]
	
	title_lbl.text = dat.name
	if GameState.has_method("get_sector_status_text"):
		stat_lbl.text = GameState.get_sector_status_text(dat.status)
		stat_lbl.add_theme_color_override("font_color", GameState.get_sector_status_color(dat.status))
	
	threat_bar.value = dat.threat_level
	sci_lbl.text = str(dat.scientists)
	temp_lbl.text = str(dat.temperature) + " °C"
	pwr_lbl.text = "ACTIVE" if dat.power_active else "OFFLINE"
	door_lbl.text = "SEALED" if GameState.blast_doors.get(id, false) else "OPEN"
	drone_lbl.text = "PRESENT" if dat.drone_present else "NONE"
	ent_lbl.text = "DETECTED" if dat.entity_detected else "CLEAR"
	
	therm_bar.value = dat.temperature
	mot_bar.value = 80 if dat.entity_detected else (20 if dat.scientists > 0 else 0)
	quant_bar.value = 95 if dat.entity_detected else 5

func _close():
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.2)
	tween.parallel().tween_property(panel, "scale", Vector2(0.8, 0.8), 0.2).set_trans(Tween.TRANS_SINE)
	tween.tween_callback(queue_free)

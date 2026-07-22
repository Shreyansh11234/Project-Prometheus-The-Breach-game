extends Control

var panel: PanelContainer
var vis_control: Control
var omega_btn: Button

func _ready():
	_build_ui()
	
	var sw = get_viewport_rect().size.x
	panel.position.x = sw
	var tween = create_tween()
	tween.tween_property(panel, "position:x", sw - 450, 0.4).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _build_ui():
	var bg = ColorRect.new()
	bg.color = Color(0, 0, 0, 0.6)
	bg.set_anchors_preset(PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(bg)
	
	panel = PanelContainer.new()
	panel.custom_minimum_size = Vector2(450, 0)
	panel.set_anchors_preset(PRESET_RIGHT_WIDE)
	var psb = StyleBoxFlat.new()
	psb.bg_color = Color("#080c14")
	psb.border_color = Color("#ffb000")
	psb.border_width_left = 2
	psb.content_margin_left = 20; psb.content_margin_right = 20; psb.content_margin_top = 20; psb.content_margin_bottom = 20
	panel.add_theme_stylebox_override("panel", psb)
	add_child(panel)
	
	var vbox = VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 20)
	panel.add_child(vbox)
	
	var header = HBoxContainer.new()
	vbox.add_child(header)
	
	var title_vbox = VBoxContainer.new()
	title_vbox.size_flags_horizontal = SIZE_EXPAND_FILL
	var tl = Label.new()
	tl.text = "TESSERACT"
	tl.add_theme_color_override("font_color", Color("#ffb000"))
	tl.add_theme_font_size_override("font_size", 28)
	title_vbox.add_child(tl)
	var sl = Label.new()
	sl.text = "Tactical Entangled Sentient Supercomputer"
	sl.add_theme_color_override("font_color", Color("#5a6a7a"))
	sl.add_theme_font_size_override("font_size", 12)
	title_vbox.add_child(sl)
	header.add_child(title_vbox)
	
	var close = Button.new()
	close.text = "X"
	close.pressed.connect(_close)
	header.add_child(close)
	
	var stat = Label.new()
	stat.text = "STATUS: ACTIVE"
	stat.add_theme_color_override("font_color", Color("#ffb000"))
	vbox.add_child(stat)
	
	vis_control = Control.new()
	vis_control.custom_minimum_size = Vector2(0, 150)
	vis_control.draw.connect(_on_vis_draw)
	vbox.add_child(vis_control)
	
	var log = RichTextLabel.new()
	log.bbcode_enabled = true
	log.scroll_following = true
	log.custom_minimum_size = Vector2(0, 200)
	log.text = "[color=#ffb000][TESSERACT][/color] System initialized. Analyzing facility status.\n"
	log.text += "[color=#ffb000][TESSERACT][/color] I have been monitoring your decisions, Director.\n"
	log.text += "[color=#ffb000][TESSERACT][/color] You have consistently prioritized human life.\n"
	log.text += "[color=#ffb000][TESSERACT][/color] I am now authorized to assist you.\n"
	log.text += "[color=#ffb000][TESSERACT][/color] Entity movement patterns suggest coordinated behavior.\n"
	vbox.add_child(log)
	
	var pred_lbl = Label.new()
	pred_lbl.text = "PREDICTIONS"
	pred_lbl.add_theme_color_override("font_color", Color("#664400"))
	vbox.add_child(pred_lbl)
	
	vbox.add_child(_make_pred("Entity movement predicted in SECTOR C-3", 83))
	vbox.add_child(_make_pred("Reactor 2 cooling failure imminent", 67))
	vbox.add_child(_make_pred("Communication mimicry detected on CH-4", 91))
	
	var div = ColorRect.new()
	div.custom_minimum_size = Vector2(0, 1)
	div.color = Color("#1e1e1e")
	vbox.add_child(div)
	
	var omeg_lbl = Label.new()
	omeg_lbl.text = "PROTOCOL OMEGA"
	omeg_lbl.add_theme_color_override("font_color", Color("#ff2244"))
	vbox.add_child(omeg_lbl)
	
	var omeg_stat = Label.new()
	omeg_stat.text = "REQUIREMENTS: SCORE > 5000"
	vbox.add_child(omeg_stat)
	
	omega_btn = Button.new()
	omega_btn.text = "ACTIVATE PROTOCOL OMEGA"
	var ob_sb = StyleBoxFlat.new()
	ob_sb.bg_color = Color("#ff2244", 0.2)
	ob_sb.border_color = Color("#ff2244")
	ob_sb.border_width_left = 2; ob_sb.border_width_right = 2; ob_sb.border_width_top = 2; ob_sb.border_width_bottom = 2
	omega_btn.add_theme_stylebox_override("normal", ob_sb)
	omega_btn.add_theme_color_override("font_color", Color("#ff2244"))
	
	if GameState.has_method("can_trigger_omega") and GameState.can_trigger_omega():
		omega_btn.disabled = false
	else:
		omega_btn.disabled = true
		
	omega_btn.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/endings/ending_screen.tscn"))
	vbox.add_child(omega_btn)

func _make_pred(txt: String, conf: int) -> VBoxContainer:
	var vb = VBoxContainer.new()
	var l = Label.new()
	l.text = txt
	vb.add_child(l)
	var pb = ProgressBar.new()
	pb.value = conf
	pb.custom_minimum_size = Vector2(0, 10)
	var s = StyleBoxFlat.new()
	s.bg_color = Color("#ffb000")
	pb.add_theme_stylebox_override("fill", s)
	vb.add_child(pb)
	return vb

func _process(delta):
	if vis_control:
		vis_control.queue_redraw()
	
	if omega_btn and not omega_btn.disabled:
		omega_btn.modulate.a = 0.5 + 0.5 * sin(Time.get_ticks_msec() * 0.005)

func _on_vis_draw():
	if not vis_control: return
	var center = vis_control.size / 2
	var t = Time.get_ticks_msec() * 0.001
	
	for i in range(3):
		var r = 30 + i * 20 + sin(t * 2 + i) * 5
		vis_control.draw_arc(center, r, t * (i+1), TAU + t * (i+1), 32, Color("#ffb000", 0.3), 2)
		
	vis_control.draw_circle(center, 5 + sin(t*4)*2, Color("#ffb000"))

func _close():
	var sw = get_viewport_rect().size.x
	var tween = create_tween()
	tween.tween_property(panel, "position:x", sw, 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_callback(queue_free)

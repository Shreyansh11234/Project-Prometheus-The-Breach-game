extends Node3D

# ============================================================
# PROJECT PROMETHEUS: THE BREACH — CHROMIUM EMBEDDED ENGINE
# Runs the React Web Application directly inside the 3D Bunker Room
# ============================================================

enum ViewMode { ROOM_3D, COMPUTER_3D }
var current_view: int = ViewMode.ROOM_3D

# 3D Camera & Panning
var camera: Camera3D
var cam_rot_y: float = 0.0
var max_rot_y: float = 50.0
var pan_speed: float = 45.0
var pan_edge_zone: float = 130.0

# 3D Lighting & Elements
var emergency_light_left: OmniLight3D
var emergency_light_right: OmniLight3D
var amber_accent_light: OmniLight3D
var sub_viewport: SubViewport
var monitor_mesh: MeshInstance3D
var look_away_btn: Button
var server_leds: Array = []

# Browser references
var cef: GdCEF
var browser: GdBrowserView
var browser_rect: TextureRect
var overlay_canvas: CanvasLayer

func _ready():
	Engine.max_fps = 60
	_setup_3d_environment()
	_setup_browser_engine()

func _setup_3d_environment():
	camera = Camera3D.new()
	camera.position = Vector3(0, 1.45, 2.4)
	add_child(camera)

	var amb_light = DirectionalLight3D.new()
	amb_light.light_color = Color("#141005")
	amb_light.light_energy = 0.3
	amb_light.rotation_degrees = Vector3(-50, 25, 0)
	add_child(amb_light)

	emergency_light_left = OmniLight3D.new()
	emergency_light_left.position = Vector3(-3.5, 2.6, -0.5)
	emergency_light_left.light_color = Color("#ef4444")
	emergency_light_left.light_energy = 3.5
	emergency_light_left.omni_range = 9.0
	add_child(emergency_light_left)

	emergency_light_right = OmniLight3D.new()
	emergency_light_right.position = Vector3(3.5, 2.6, -0.5)
	emergency_light_right.light_color = Color("#ef4444")
	emergency_light_right.light_energy = 3.5
	emergency_light_right.omni_range = 9.0
	add_child(emergency_light_right)

	amber_accent_light = OmniLight3D.new()
	amber_accent_light.position = Vector3(0, 1.2, 0.8)
	amber_accent_light.light_color = Color("#ffb000")
	amber_accent_light.light_energy = 2.0
	amber_accent_light.omni_range = 3.5
	add_child(amber_accent_light)

	_build_2126_room_architecture()

func _build_2126_room_architecture():
	# Floor
	var floor_mesh = MeshInstance3D.new()
	var fbox = BoxMesh.new(); fbox.size = Vector3(12, 0.2, 10)
	floor_mesh.mesh = fbox; floor_mesh.position = Vector3(0, -0.1, 0)
	var mat_floor = StandardMaterial3D.new()
	mat_floor.albedo_color = Color("#06090e"); mat_floor.metallic = 0.8; mat_floor.roughness = 0.3
	floor_mesh.material_override = mat_floor
	add_child(floor_mesh)

	# Glowing Floor Accent Strips
	for fx in [-3.5, 3.5]:
		var strip = MeshInstance3D.new()
		var sbox = BoxMesh.new(); sbox.size = Vector3(0.1, 0.02, 9)
		strip.mesh = sbox; strip.position = Vector3(fx, 0.01, 0)
		var mat_strip = StandardMaterial3D.new()
		mat_strip.albedo_color = Color("#ffb000")
		mat_strip.emission_enabled = true; mat_strip.emission = Color("#ffb000"); mat_strip.emission_energy_multiplier = 2.5
		strip.material_override = mat_strip
		add_child(strip)

	# Ceiling & Girders
	var ceil_mesh = MeshInstance3D.new()
	var cbox = BoxMesh.new(); cbox.size = Vector3(12, 0.2, 10)
	ceil_mesh.mesh = cbox; ceil_mesh.position = Vector3(0, 3.5, 0)
	var mat_ceil = StandardMaterial3D.new(); mat_ceil.albedo_color = Color("#090e16")
	ceil_mesh.material_override = mat_ceil
	add_child(ceil_mesh)

	for gx in [-4.0, -1.5, 1.5, 4.0]:
		var girder = MeshInstance3D.new()
		var gbox = BoxMesh.new(); gbox.size = Vector3(0.3, 0.4, 9.5)
		girder.mesh = gbox; girder.position = Vector3(gx, 3.2, 0)
		var mat_g = StandardMaterial3D.new(); mat_g.albedo_color = Color("#121b28")
		girder.material_override = mat_g
		add_child(girder)

	# Back Wall
	var wall_mesh = MeshInstance3D.new()
	var wbox = BoxMesh.new(); wbox.size = Vector3(12, 3.6, 0.3)
	wall_mesh.mesh = wbox; wall_mesh.position = Vector3(0, 1.7, -3.5)
	var mat_wall = StandardMaterial3D.new(); mat_wall.albedo_color = Color("#0d1420"); mat_wall.metallic = 0.6
	wall_mesh.material_override = mat_wall
	add_child(wall_mesh)

	for wy in [1.0, 2.4]:
		var chan = MeshInstance3D.new()
		var ch_box = BoxMesh.new(); ch_box.size = Vector3(11.5, 0.06, 0.05)
		chan.mesh = ch_box; chan.position = Vector3(0, wy, -3.33)
		var mat_ch = StandardMaterial3D.new()
		mat_ch.albedo_color = Color("#ffb000"); mat_ch.emission_enabled = true; mat_ch.emission = Color("#ffb000"); mat_ch.emission_energy_multiplier = 2.5
		chan.material_override = mat_ch
		add_child(chan)

	# Command Desk & Monitor Frame
	var desk = MeshInstance3D.new()
	var dbox = BoxMesh.new(); dbox.size = Vector3(2.6, 0.12, 1.3)
	desk.mesh = dbox; desk.position = Vector3(0, 0.75, 1.1)
	var mat_desk = StandardMaterial3D.new(); mat_desk.albedo_color = Color("#14120a"); mat_desk.metallic = 0.9
	desk.material_override = mat_desk
	add_child(desk)

	var desk_trim = MeshInstance3D.new()
	var dtbox = BoxMesh.new(); dtbox.size = Vector3(2.64, 0.03, 0.03)
	desk_trim.mesh = dtbox; desk_trim.position = Vector3(0, 0.76, 1.75)
	var mat_dt = StandardMaterial3D.new(); mat_dt.albedo_color = Color("#ffb000"); mat_dt.emission_enabled = true; mat_dt.emission = Color("#ffb000"); mat_dt.emission_energy_multiplier = 3.0
	desk_trim.material_override = mat_dt
	add_child(desk_trim)

	var mon_frame = MeshInstance3D.new()
	var mbox = BoxMesh.new(); mbox.size = Vector3(1.9, 1.15, 0.12)
	mon_frame.mesh = mbox; mon_frame.position = Vector3(0, 1.45, 0.95)
	var mat_mf = StandardMaterial3D.new(); mat_mf.albedo_color = Color("#1f1a0e"); mat_mf.metallic = 0.85
	mon_frame.material_override = mat_mf
	add_child(mon_frame)

	monitor_mesh = MeshInstance3D.new()
	var qmesh = QuadMesh.new(); qmesh.size = Vector2(1.82, 1.07)
	monitor_mesh.mesh = qmesh; monitor_mesh.position = Vector3(0, 1.45, 1.02)
	add_child(monitor_mesh)

	# Floating Holograms
	for hx in [-1.15, 1.15]:
		var holo = MeshInstance3D.new()
		var hq = QuadMesh.new(); hq.size = Vector2(0.4, 0.6)
		holo.mesh = hq; holo.position = Vector3(hx, 1.5, 1.05)
		holo.rotation_degrees = Vector3(0, -15 if hx < 0 else 15, 0)
		var mat_holo = StandardMaterial3D.new(); mat_holo.albedo_color = Color("#ffb000", 0.4); mat_holo.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat_holo.emission_enabled = true; mat_holo.emission = Color("#ffb000"); mat_holo.emission_energy_multiplier = 2.0
		holo.material_override = mat_holo
		add_child(holo)

	# Server Arrays Right
	var server_array = MeshInstance3D.new()
	var sabox = BoxMesh.new(); sabox.size = Vector3(0.9, 3.2, 2.4)
	server_array.mesh = sabox; server_array.position = Vector3(4.5, 1.5, -0.5)
	var mat_sa = StandardMaterial3D.new(); mat_sa.albedo_color = Color("#0f1724")
	server_array.material_override = mat_sa
	add_child(server_array)

	for sy in range(4, 28, 4):
		var led = MeshInstance3D.new()
		var lbox = BoxMesh.new(); lbox.size = Vector3(0.05, 0.08, 0.08)
		led.mesh = lbox; led.position = Vector3(4.03, float(sy) * 0.1, -1.2 + float(sy % 5) * 0.3)
		var mat_led = StandardMaterial3D.new(); mat_led.albedo_color = Color("#ffb000"); mat_led.emission_enabled = true; mat_led.emission = Color("#ffb000"); mat_led.emission_energy_multiplier = 3.0
		led.material_override = mat_led
		add_child(led)
		server_leds.append(mat_led)

func _setup_browser_engine():
	sub_viewport = SubViewport.new()
	sub_viewport.size = Vector2i(1280, 720)
	sub_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(sub_viewport)

	var viewport_tex = sub_viewport.get_texture()
	var mat_screen = StandardMaterial3D.new()
	mat_screen.albedo_texture = viewport_tex
	mat_screen.emission_enabled = true; mat_screen.emission_texture = viewport_tex; mat_screen.emission_energy_multiplier = 0.9
	monitor_mesh.material_override = mat_screen

	# Create TextureRect inside viewport to receive browser texture paint
	browser_rect = TextureRect.new()
	browser_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	browser_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	browser_rect.stretch_mode = TextureRect.STRETCH_SCALE
	sub_viewport.add_child(browser_rect)

	# Initialize GDCEF
	cef = GdCEF.new()
	add_child(cef)
	cef.initialize({"locale": "en-US", "log_severity": "warning"})

	# Create Browser View pointing to Vercel live web app
	browser = cef.create_browser("https://project-prometheus-the-breach.vercel.app/", browser_rect, {"frame_rate": 20})
	browser.resize(Vector2(1280, 720))

	# CanvasLayer overlay for zoom-in view
	overlay_canvas = CanvasLayer.new()
	add_child(overlay_canvas)

	look_away_btn = Button.new()
	look_away_btn.text = "▼  LOOK AWAY  ▼"
	look_away_btn.flat = true
	look_away_btn.add_theme_color_override("font_color", Color("#8a9aaa"))
	look_away_btn.add_theme_color_override("font_hover_color", Color("#ffb000"))
	look_away_btn.add_theme_font_size_override("font_size", 16)
	look_away_btn.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	look_away_btn.offset_top = -40
	look_away_btn.visible = false
	look_away_btn.pressed.connect(_zoom_out_to_room)
	overlay_canvas.add_child(look_away_btn)

func _process(delta):
	# Pan camera in 3D mode
	if current_view == ViewMode.ROOM_3D:
		var mouse_pos = get_viewport().get_mouse_position()
		var view_size = get_viewport().get_visible_rect().size
		var target_rot = 0.0
		if mouse_pos.x < pan_edge_zone:
			target_rot = max_rot_y * ((pan_edge_zone - mouse_pos.x) / pan_edge_zone)
		elif mouse_pos.x > view_size.x - pan_edge_zone:
			target_rot = -max_rot_y * ((mouse_pos.x - (view_size.x - pan_edge_zone)) / pan_edge_zone)
		cam_rot_y = lerp(cam_rot_y, target_rot, delta * 3.0)
		camera.rotation_degrees = Vector3(0, cam_rot_y, 0)
		
	# Random server LED blinks (throttled)
	if Engine.get_process_frames() % 10 == 0:
		for led in server_leds:
			if randf() < 0.1:
				led.emission_energy_multiplier = randf_range(1.0, 4.0)

func _unhandled_input(event: InputEvent):
	if current_view == ViewMode.ROOM_3D and event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_zoom_in_to_computer()

func _input(event):
	if current_view != ViewMode.COMPUTER_3D or not browser: return
	
	if event is InputEventMouseMotion:
		var vp_size = get_viewport().get_visible_rect().size
		var mx = int((event.position.x / vp_size.x) * 1280.0)
		var my = int((event.position.y / vp_size.y) * 720.0)
		browser.set_mouse_moved(mx, my)
		
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				browser.set_mouse_left_down()
			else:
				browser.set_mouse_left_up()
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			if event.pressed:
				browser.set_mouse_right_down()
			else:
				browser.set_mouse_right_up()
				
	elif event is InputEventKey:
		browser.set_key_pressed(event.keycode, event.pressed, event.shift_pressed, event.alt_pressed, event.ctrl_pressed)

func _zoom_in_to_computer():
	current_view = ViewMode.COMPUTER_3D
	look_away_btn.visible = true
	
	# Reparent the browser UI directly to the full-screen canvas so it is pixel-perfect and interactive
	if browser_rect.get_parent() == sub_viewport:
		sub_viewport.remove_child(browser_rect)
		overlay_canvas.add_child(browser_rect)
		overlay_canvas.move_child(browser_rect, 0) # Place under look away button
		
	var tween = create_tween()
	var target_pos = Vector3(0, 1.45, 1.88)
	tween.tween_property(camera, "position", target_pos, 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(camera, "rotation_degrees", Vector3.ZERO, 0.45)

func _zoom_out_to_room():
	current_view = ViewMode.ROOM_3D
	look_away_btn.visible = false
	
	# Reparent back to SubViewport so it projects onto the 3D monitor in the room
	if browser_rect.get_parent() == overlay_canvas:
		overlay_canvas.remove_child(browser_rect)
		sub_viewport.add_child(browser_rect)
		
	var tween = create_tween()
	var target_pos = Vector3(0, 1.45, 2.4)
	tween.tween_property(camera, "position", target_pos, 0.45).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

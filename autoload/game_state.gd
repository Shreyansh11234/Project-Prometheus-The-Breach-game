extends Node

signal door_state_changed(door_id: String, new_state: String)
signal objective_completed(obj_id: String)
signal story_event_progressed(event_index: int)
signal notification_added(title: String, message: String, type: String)
signal storm_started(duration: int)
signal storm_tick(remaining: int)
signal storm_ended()
signal glitch_triggered()
signal power_restored()
signal tesseract_unlocked()
signal boot_sequence_started()
signal final_ending_started(stage: String)
signal game_restarted()
signal messages_updated()
signal objectives_updated()
signal terminal_log_added(text: String)
signal staff_updated()

var doors: Dictionary
var rooms: Dictionary
var quantum: Dictionary
var power: Dictionary
var staff: Array
var messages: Array = []
var objectives: Array = []
var terminal_logs: Array = []
var notifications: Array = []

var current_event_index: int = 0
var game_time_in_seconds: int = 0
var storm_time_remaining: int = -1
var is_booted: bool = true
var is_tesseract_unlocked: bool = false
var is_tesseract_booted: bool = false
var is_glitching: bool = false
var is_ending_triggered: bool = false
var boot_sequence_stage: String = "none"
var final_ending_stage: String = "none"
var has_completed_boot_sequence: bool = false
var is_final_ending_active: bool = false
var selected_message_id: String = ""
var active_tab: String = "DIRECTIVES"

var _tick_timer: float = 0.0

func _ready():
	_init_game_state()

func start_game():
	is_booted = true

func _init_game_state():
	doors = _deep_copy_dict(StoryData.INITIAL_DOORS)
	rooms = _deep_copy_dict(StoryData.INITIAL_ROOMS)
	quantum = _deep_copy_dict(StoryData.INITIAL_QUANTUM)
	power = _deep_copy_dict(StoryData.INITIAL_POWER)
	staff = _deep_copy_array(StoryData.INITIAL_STAFF)
	messages = []
	objectives = []
	terminal_logs = []
	notifications = []
	
	current_event_index = 0
	game_time_in_seconds = 0
	storm_time_remaining = -1
	is_booted = true
	is_tesseract_unlocked = false
	is_tesseract_booted = false
	is_glitching = false
	is_ending_triggered = false
	boot_sequence_stage = "none"
	final_ending_stage = "none"
	has_completed_boot_sequence = false
	is_final_ending_active = false
	selected_message_id = ""
	active_tab = "DIRECTIVES"
	
	_load_event(0)

func _load_event(index: int):
	if index >= StoryData.STORY_EVENTS.size():
		return
	var event = StoryData.STORY_EVENTS[index]
	
	for i in range(objectives.size()):
		objectives[i]["is_active"] = false
		
	for new_obj in event.get("new_objectives", []):
		objectives.append(_deep_copy_dict(new_obj))
	objectives_updated.emit()
	
	for new_msg in event.get("new_messages", []):
		messages.append(_deep_copy_dict(new_msg))
	messages_updated.emit()
	
	if event.has("system_log_text"):
		terminal_logs.append(event["system_log_text"])
		terminal_log_added.emit(event["system_log_text"])

func _process(delta: float):
	if is_booted and not is_tesseract_booted:
		_tick_timer += delta
		if _tick_timer >= 1.0:
			_tick_timer -= 1.0
			game_time_in_seconds += 1
			_tick_simulation()
			_tick_door_malfunctions()
			_tick_storm()
			_cleanup_notifications()

func _cleanup_notifications():
	var current_time = Time.get_ticks_msec()
	var i = notifications.size() - 1
	while i >= 0:
		if current_time - notifications[i]["time_added"] > 7000:
			notifications.remove_at(i)
		i -= 1

func _tick_simulation():
	if not power.get("breakerTripped", false):
		var cooling_door_closed = doors.has("cooling") and doors["cooling"].get("state") == "CLOSED"
		if cooling_door_closed:
			rooms["cooling_sector"]["temperature"] = min(rooms["cooling_sector"]["temperature"] + 4.5, 50.0)
		else:
			rooms["cooling_sector"]["temperature"] = max(rooms["cooling_sector"]["temperature"] - 6.0, -195.0)
		
		var cooling_temp_high = rooms["cooling_sector"]["temperature"] > -120.0
		if cooling_door_closed or cooling_temp_high:
			rooms["reactor_core"]["temperature"] = min(rooms["reactor_core"]["temperature"] + 3.0, 320.0)
		else:
			rooms["reactor_core"]["temperature"] = max(rooms["reactor_core"]["temperature"] - 4.5, 45.0)
		
		for room_id in rooms:
			if room_id != "cooling_sector" and room_id != "reactor_core":
				var is_anomaly = rooms[room_id].get("anomalyDetected", false)
				var fluctuation = randf_range(-1.5, 1.5) if is_anomaly else randf_range(-0.5, 0.5)
				rooms[room_id]["temperature"] += fluctuation
		
		var penalty = 0.0
		var containment_open = doors.has("containment") and doors["containment"].get("state") == "OPEN"
		if containment_open and current_event_index >= 3:
			penalty += 1.4
		if cooling_door_closed and current_event_index >= 5:
			penalty += 1.0
		if cooling_temp_high:
			penalty += 1.2
		if storm_time_remaining > 0:
			penalty += 0.3
			
		quantum["stability"] = clamp(quantum["stability"] + randf_range(-0.2, 0.2) - penalty, 2.0, 100.0)
		
		var dist_add = randf_range(-0.04, 0.04)
		if penalty > 0:
			dist_add += 0.05
		quantum["distortion"] = max(quantum["distortion"] + dist_add, 0.01)
	else:
		quantum["stability"] = clamp(quantum["stability"] - 0.9 + randf_range(-0.1, 0.1), 2.0, 100.0)
		quantum["distortion"] = max(quantum["distortion"] + 0.15, 0.01)

func _tick_door_malfunctions():
	if game_time_in_seconds <= 0:
		return
	var interval = 7 if current_event_index == 6 else 22
	if game_time_in_seconds % interval == 0:
		var active_targets = []
		for obj in objectives:
			if obj.get("is_active", false):
				if obj.get("id") == "open_sectors":
					active_targets.append("sector_alpha")
					active_targets.append("sector_beta")
				elif obj.get("id") == "lock_sector_seven":
					active_targets.append("sector_seven")
				elif obj.get("id") == "seal_containment":
					active_targets.append("containment")
				elif obj.get("id") == "isolate_wing_and_servers":
					active_targets.append("research_wing")
					active_targets.append("server_room")
		
		var eligible_doors = []
		for door_id in doors.keys():
			if not active_targets.has(door_id):
				eligible_doors.append(door_id)
				
		if eligible_doors.size() > 0:
			var target_door = eligible_doors[randi() % eligible_doors.size()]
			var cur_state = doors[target_door].get("state", "CLOSED")
			var new_state = "OPEN" if cur_state == "CLOSED" else "CLOSED"
			doors[target_door]["state"] = new_state
			
			is_glitching = true
			glitch_triggered.emit()
			get_tree().create_timer(0.8).timeout.connect(func(): is_glitching = false)
			
			var msg = "SYSTEM ANOMALY: " + str(doors[target_door].get("name", target_door)) + " forcefully " + new_state.to_lower() + "ed."
			add_notification("Door Malfunction", msg, "alert")
			terminal_logs.append("[ERROR] " + msg)
			terminal_log_added.emit("[ERROR] " + msg)
			door_state_changed.emit(target_door, new_state)

func _tick_storm():
	if storm_time_remaining > 0:
		storm_time_remaining -= 1
		storm_tick.emit(storm_time_remaining)
		if storm_time_remaining <= 0:
			complete_objective("survive_storm")
			storm_ended.emit()

func get_game_time_string() -> String:
	var total_seconds = game_time_in_seconds
	var hours = 13 + (total_seconds / 3600)
	var minutes = (total_seconds % 3600) / 60
	var seconds = total_seconds % 60
	
	return "2126-07-19 %02d:%02d:%02d" % [hours, minutes, seconds]

func handle_update_door_state(door_id: String, new_state: String):
	if doors.has(door_id):
		doors[door_id]["state"] = new_state
		door_state_changed.emit(door_id, new_state)
		
		var log_msg = "> DOOR_OVERRIDE " + door_id + " " + new_state
		terminal_logs.append(log_msg)
		terminal_log_added.emit(log_msg)
		
		check_objective_completion(door_id, new_state)

func handle_read_message(msg_id: String):
	for msg in messages:
		if msg.get("id") == msg_id:
			msg["is_read"] = true
			messages_updated.emit()
			
			var has_active_briefing = false
			for obj in objectives:
				if obj.get("id") == "check_briefing" and obj.get("is_active", false):
					has_active_briefing = true
					break
			if has_active_briefing and msg_id == "msg_vasquez_welcome":
				complete_objective("check_briefing")
			break

func handle_adjust_temperature(room_id: String, delta: float):
	if power.get("breakerTripped", false):
		terminal_logs.append("[ERROR] CANNOT ADJUST TEMPERATURE: BREAKER TRIPPED")
		terminal_log_added.emit("[ERROR] CANNOT ADJUST TEMPERATURE: BREAKER TRIPPED")
		return
		
	if rooms.has(room_id):
		rooms[room_id]["temperature"] = clamp(rooms[room_id]["temperature"] + delta, -273.0, 200.0)
		var log_msg = "> TEMP_ADJUST " + room_id + " " + str(delta)
		terminal_logs.append(log_msg)
		terminal_log_added.emit(log_msg)

func handle_restore_power():
	for door_id in doors:
		doors[door_id]["state"] = "CLOSED"
		door_state_changed.emit(door_id, "CLOSED")
		
	power["gridAlpha"] = true
	power["gridBeta"] = true
	power["auxPower"] = false
	power["fuelCells"] = 85
	power["batteryCharge"] = 100
	power["systemLoad"] = 18500
	power["breakerTripped"] = false
	
	for room_id in rooms:
		rooms[room_id]["power"] = true
		rooms[room_id]["securityLevel"] = "NORMAL"
		
	add_notification("Power Restored", "Main grid re-engaged. Auxiliary systems nominal.", "info")
	complete_objective("restore_power")
	power_restored.emit()

func check_objective_completion(door_id: String, door_state: String):
	for obj in objectives:
		if obj.get("is_active", false):
			var obj_id = obj.get("id")
			if obj_id == "open_sectors":
				var alpha = doors.get("sector_alpha", {}).get("state")
				var beta = doors.get("sector_beta", {}).get("state")
				if alpha == "OPEN" and beta == "OPEN":
					complete_objective(obj_id)
			elif obj_id == "lock_sector_seven":
				if doors.get("sector_seven", {}).get("state") == "EMERGENCY_LOCK":
					complete_objective(obj_id)
			elif obj_id == "seal_containment":
				if doors.get("containment", {}).get("state") == "SEALED":
					complete_objective(obj_id)
			elif obj_id == "isolate_wing_and_servers":
				var wing = doors.get("research_wing", {}).get("state")
				var srv = doors.get("server_room", {}).get("state")
				if wing == "EMERGENCY_LOCK" and srv == "EMERGENCY_LOCK":
					complete_objective(obj_id)

func complete_objective(obj_id: String):
	var found = false
	for obj in objectives:
		if obj.get("id") == obj_id and obj.get("is_active", false):
			obj["is_active"] = false
			obj["is_completed"] = true
			found = true
			break
	if found:
		terminal_logs.append("[SYSTEM] DIRECTIVE FULFILLED: " + obj_id)
		terminal_log_added.emit("[SYSTEM] DIRECTIVE FULFILLED: " + obj_id)
		objective_completed.emit(obj_id)
		objectives_updated.emit()
		
		var timer = get_tree().create_timer(1.2)
		timer.timeout.connect(progress_story_event)

func progress_story_event():
	current_event_index += 1
	if current_event_index >= StoryData.STORY_EVENTS.size():
		is_tesseract_unlocked = true
		tesseract_unlocked.emit()
		add_notification("Tesseract Unlocked", "Project Prometheus is ready for activation.", "priority")
		return
		
	var event = StoryData.STORY_EVENTS[current_event_index]
	
	if current_event_index == 6:
		storm_time_remaining = 180
		storm_started.emit(180)
		add_notification("Temporal Storm", "Anomaly detected. Brace for impact.", "alert")
		
	if current_event_index == 7:
		is_tesseract_unlocked = true
		tesseract_unlocked.emit()
		add_notification("Tesseract Unlocked", "Project Prometheus is ready for activation.", "priority")
		
	if event.has("status_updates"):
		var updates = event["status_updates"]
		if updates.has("doors"):
			for d_id in updates["doors"]:
				if doors.has(d_id):
					if typeof(updates["doors"][d_id]) == TYPE_STRING:
						doors[d_id]["state"] = updates["doors"][d_id]
					elif typeof(updates["doors"][d_id]) == TYPE_DICTIONARY:
						for k in updates["doors"][d_id]:
							doors[d_id][k] = updates["doors"][d_id][k]
					door_state_changed.emit(d_id, doors[d_id].get("state", "CLOSED"))
		if updates.has("rooms"):
			for r_id in updates["rooms"]:
				if rooms.has(r_id):
					for k in updates["rooms"][r_id]:
						rooms[r_id][k] = updates["rooms"][r_id][k]
		if updates.has("quantum"):
			for k in updates["quantum"]:
				quantum[k] = updates["quantum"][k]
		if updates.has("power"):
			for k in updates["power"]:
				power[k] = updates["power"][k]
			if updates["power"].has("breakerTripped") and updates["power"]["breakerTripped"]:
				add_notification("Power Failure", "Main breaker tripped due to anomalous surge.", "alert")
				
	if event.get("glitch", false):
		is_glitching = true
		glitch_triggered.emit()
		get_tree().create_timer(1.5).timeout.connect(func(): is_glitching = false)
		add_notification("System Glitch", "Anomalous interference detected.", "alert")
		
	for i in range(objectives.size()):
		objectives[i]["is_active"] = false
		
	if event.has("new_objectives"):
		for new_obj in event["new_objectives"]:
			objectives.append(_deep_copy_dict(new_obj))
	objectives_updated.emit()
	
	if event.has("new_messages"):
		for new_msg in event["new_messages"]:
			messages.append(_deep_copy_dict(new_msg))
			add_notification("New Message", "Sender: " + new_msg.get("sender", "Unknown"), "info")
	messages_updated.emit()
	
	if event.has("system_log_text"):
		terminal_logs.append(event["system_log_text"])
		terminal_log_added.emit(event["system_log_text"])
		
	story_event_progressed.emit(current_event_index)

func handle_activate_tesseract():
	if not is_tesseract_unlocked:
		return
	is_glitching = true
	glitch_triggered.emit()
	
	var timer = get_tree().create_timer(1.5)
	timer.timeout.connect(func():
		is_glitching = false
		if not has_completed_boot_sequence:
			boot_sequence_stage = "running"
			boot_sequence_started.emit()
		else:
			is_final_ending_active = true
			final_ending_stage = "running"
			final_ending_started.emit("running")
	)

func handle_trigger_emergency_override():
	is_glitching = true
	is_ending_triggered = true
	
	var log_msg = "[EMERGENCY] OVERRIDE INITIATED."
	terminal_logs.append(log_msg)
	terminal_log_added.emit(log_msg)
	
	add_notification("EMERGENCY OVERRIDE", "Protocol zero engaged.", "priority")
	
	var timer = get_tree().create_timer(4.0)
	timer.timeout.connect(func():
		final_ending_stage = "blackout"
		final_ending_started.emit("blackout")
		var timer2 = get_tree().create_timer(3.5)
		timer2.timeout.connect(func():
			final_ending_stage = "credits"
			final_ending_started.emit("credits")
		)
	)

func handle_command_run(cmd_line: String) -> PackedStringArray:
	var tokens = cmd_line.strip_edges().split(" ", false)
	var response = PackedStringArray()
	if tokens.size() == 0:
		return response
		
	var cmd = tokens[0].to_lower()
	
	if cmd == "help":
		response.append("Available commands:")
		response.append("  status        - Display system status")
		response.append("  doors         - List all doors and their states")
		response.append("  override <id> - Override a specific door state")
		response.append("  scan          - Run security scan")
		response.append("  clear         - Clear terminal")
	elif cmd == "status":
		response.append("SYSTEM STATUS:")
		response.append("Power: " + ("TRIPPED" if power.get("breakerTripped", false) else "NOMINAL"))
		response.append("Quantum Stability: " + str(snapped(quantum.get("stability", 0.0), 0.1)) + "%")
		response.append("Quantum Distortion: " + str(snapped(quantum.get("distortion", 0.0), 0.1)))
	elif cmd == "doors":
		response.append("DOOR REGISTRY:")
		for d_id in doors.keys():
			response.append("  " + d_id + ": " + doors[d_id].get("state", "UNKNOWN"))
	elif cmd == "override":
		if tokens.size() < 2:
			response.append("Usage: override <door_id>")
		else:
			var target = tokens[1]
			if not doors.has(target):
				response.append("Error: Invalid door ID '" + target + "'")
			else:
				var cur_state = doors[target].get("state", "CLOSED")
				var new_state = "OPEN" if cur_state == "CLOSED" else "CLOSED"
				handle_update_door_state(target, new_state)
				response.append("Override successful. " + target + " is now " + new_state + ".")
	elif cmd == "scan":
		response.append("Scanning sectors...")
		response.append("Anomaly detected in lower sub-levels.")
		response.append("Multiple unrecognized biosignatures.")
	elif cmd == "clear":
		pass
	else:
		response.append("Unrecognized command: " + cmd)
		
	return response

func handle_restart_game():
	_init_game_state()
	game_restarted.emit()

func add_notification(title: String, message: String, type: String):
	var notif = {
		"id": str(Time.get_ticks_msec()) + "_" + str(randi()),
		"title": title,
		"message": message,
		"type": type,
		"time_added": Time.get_ticks_msec()
	}
	notifications.append(notif)
	notification_added.emit(title, message, type)

func _deep_copy_dict(d: Dictionary) -> Dictionary:
	var copy = {}
	for k in d:
		var v = d[k]
		if typeof(v) == TYPE_DICTIONARY:
			copy[k] = _deep_copy_dict(v)
		elif typeof(v) == TYPE_ARRAY:
			copy[k] = _deep_copy_array(v)
		else:
			copy[k] = v
	return copy

func _deep_copy_array(a: Array) -> Array:
	var copy = []
	for v in a:
		if typeof(v) == TYPE_DICTIONARY:
			copy.append(_deep_copy_dict(v))
		elif typeof(v) == TYPE_ARRAY:
			copy.append(_deep_copy_array(v))
		else:
			copy.append(v)
	return copy

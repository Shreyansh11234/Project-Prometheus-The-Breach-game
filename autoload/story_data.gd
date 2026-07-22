class_name StoryData

const INITIAL_DOORS := {
	"main_gate": { "name": "Main Perimeter Gate", "state": "CLOSED", "powerConnected": true },
	"sector_alpha": { "name": "Sector Alpha Airlock", "state": "CLOSED", "powerConnected": true },
	"sector_beta": { "name": "Sector Beta Transit Hub", "state": "CLOSED", "powerConnected": true },
	"sector_gamma": { "name": "Sector Gamma Lab Gate", "state": "CLOSED", "powerConnected": true },
	"sector_seven": { "name": "Sector 7 Ventilation Corridor", "state": "OPEN", "powerConnected": true },
	"containment": { "name": "Primary Containment Portal", "state": "CLOSED", "powerConnected": true },
	"research_wing": { "name": "Research & Design Wing", "state": "OPEN", "powerConnected": true },
	"cooling": { "name": "Cooling Grid Ventilation", "state": "OPEN", "powerConnected": true },
	"server_room": { "name": "Server Vault Firewall Gate", "state": "OPEN", "powerConnected": true },
	"power_grid": { "name": "Substation 4 Transformer Vault", "state": "CLOSED", "powerConnected": true },
	"tesseract_chamber": { "name": "TESSERACT Chamber Portal", "state": "CLOSED", "powerConnected": true }
}

const INITIAL_ROOMS := {
	"control_room": { "name": "Control Room Omega", "power": true, "temperature": 21.4, "securityLevel": "NORMAL", "personnelCount": 1, "anomalyDetected": false, "anomalyStrength": 0 },
	"tesseract_chamber": { "name": "TESSERACT Dimensional Core", "power": true, "temperature": 4.2, "securityLevel": "GUARDED", "personnelCount": 0, "anomalyDetected": false, "anomalyStrength": 0 },
	"containment_zone": { "name": "Containment Vault Delta", "power": true, "temperature": -14.2, "securityLevel": "GUARDED", "personnelCount": 0, "anomalyDetected": false, "anomalyStrength": 0 },
	"reactor_core": { "name": "Dark-Energy Quantum Core", "power": true, "temperature": 45.8, "securityLevel": "NORMAL", "personnelCount": 3, "anomalyDetected": false, "anomalyStrength": 0 },
	"research_wing": { "name": "Experimental Research Wing", "power": true, "temperature": 20.1, "securityLevel": "NORMAL", "personnelCount": 8, "anomalyDetected": false, "anomalyStrength": 0 },
	"cooling_sector": { "name": "Helium Cooling Substation", "power": true, "temperature": -180.5, "securityLevel": "NORMAL", "personnelCount": 2, "anomalyDetected": false, "anomalyStrength": 0 },
	"server_vault": { "name": "Quantum Consciousness Vault", "power": true, "temperature": 12.0, "securityLevel": "NORMAL", "personnelCount": 0, "anomalyDetected": false, "anomalyStrength": 0 },
	"power_station": { "name": "Facility Main Power Substation", "power": true, "temperature": 32.5, "securityLevel": "NORMAL", "personnelCount": 4, "anomalyDetected": false, "anomalyStrength": 0 }
}

const INITIAL_QUANTUM := {
	"stability": 99.4, "integrity": 100.0, "resonance": 440.0, "distortion": 0.05, "timelineDrift": 0, "particleDensity": 2.12e6, "darkEnergyDensity": 0.15
}

const INITIAL_POWER := {
	"gridAlpha": true, "gridBeta": true, "auxPower": false, "fuelCells": 94.2, "batteryCharge": 100.0, "systemLoad": 12400, "breakerTripped": false
}

const INITIAL_STAFF := [
	{ "name": "Dr. Elena Vasquez", "role": "Operations Director", "location": "Control Sub-floors", "status": "ACTIVE", "bpm": 74, "vitals": "98% O2" },
	{ "name": "Dr. Robert James", "role": "Quantum Division Lead", "location": "TESSERACT Dimensional Core", "status": "ACTIVE", "bpm": 82, "vitals": "99% O2" },
	{ "name": "Dr. Shreyansh Kumar Rao", "role": "Senior AI Architect", "location": "Quantum Consciousness Vault", "status": "ACTIVE", "bpm": 71, "vitals": "97% O2" },
	{ "name": "Dr. Shivank Dan", "role": "Co-Architect Lead", "location": "Control Sub-floors", "status": "ACTIVE", "bpm": 75, "vitals": "96% O2" },
	{ "name": "Chief Eng. Jack Taylor", "role": "Grid Power Specialist", "location": "Facility Main Power Substation", "status": "ACTIVE", "bpm": 88, "vitals": "95% O2" },
	{ "name": "Lt. Marcus Ramirez", "role": "Security Escort Lead", "location": "Containment Vault Delta", "status": "ACTIVE", "bpm": 90, "vitals": "96% O2" }
]

const STORY_EVENTS := [
	{
		"event_index": 0,
		"trigger_type": "time_passed",
		"trigger_condition": "",
		"new_objectives": [
			{
				"id": "check_briefing",
				"title": "Access Mission Briefing",
				"description": "Open the Messaging system and review the initial operational log reports from Facility Operations and Dr. Robert James.",
				"is_active": true,
				"is_completed": false
			}
		],
		"new_messages": [
			{
				"id": "msg_init_ai",
				"sender": "PROMETHEUS-AI",
				"role": "FACILITY LOGISTICAL INTEL",
				"timestamp": "2126-07-19 13:00:02",
				"content": """OPERATOR LOGIN DETECTED. Control Room Omega online. Environmental controls stabilizing at 21.4°C. Active systems: Door Controls, Power Grid Monitoring, Quantum Sensor Arrays, Mission Logs.

Be advised: Core testing of the Dark Energy Tesseract is scheduled for 13:30 hours. Do not vacate your seat. All perimeter grids have been routed to your local computer board.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			},
			{
				"id": "msg_vasquez_welcome",
				"sender": "Dr. Vasquez",
				"role": "Operations Director",
				"timestamp": "2126-07-19 13:01:15",
				"content": """Operator, glad to see you in the chair. We've got a critical test starting soon. Dr. James has been tweaking the TESSERACT core all night. Security protocols are tight. I need you to keep an eye on door grids across Sectors Alpha and Beta. There's high traffic as researchers finalize sensors. Let's make sure the telemetry is clean. Respond once you've reviewed your console dashboard.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			}
		],
		"status_updates": {},
		"system_log_text": "Control Board Omega loaded. Security operator active. Monitoring PDFR Grid."
	},
	{
		"event_index": 1,
		"trigger_type": "objective_complete",
		"trigger_condition": "check_briefing",
		"new_objectives": [
			{
				"id": "open_sectors",
				"title": "Grant Sector Access",
				"description": "Dr. Vasquez has requested access routing. Set Sector Alpha and Sector Beta doors to OPEN to allow research staff movement.",
				"is_active": true,
				"is_completed": false
			}
		],
		"new_messages": [
			{
				"id": "msg_vasquez_request",
				"sender": "Dr. Vasquez",
				"role": "Operations Director",
				"timestamp": "2126-07-19 13:03:10",
				"content": """Operator, I need you to open Sector Alpha Airlock and the Sector Beta Transit Hub immediately. The automated locking relays have locked up due to localized electromagnetic interference. We have an engineering team stuck in transit, and Dr. James is requesting immediate hardware adjustments.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			},
			{
				"id": "msg_james_intro",
				"sender": "Dr. Robert James",
				"role": "Quantum Division Lead",
				"timestamp": "2126-07-19 13:04:45",
				"content": """We are on the verge of history, Operator. The Tesseract represents limitless power—dark-energy vacuum stability harnessed through localized dimensional resonance. I've noticed slight gravity fluctuations in the Containment Zone, but it is within nominal tolerances (+-0.08μT). Keep the primary Containment gate CLOSED. Under no circumstances should the containment loop be interrupted during pre-charge.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			}
		],
		"status_updates": {
			"quantum": { "stability": 98.2, "resonance": 440.5, "distortion": 0.08 }
		},
		"system_log_text": "Request received: Sector Alpha and Sector Beta clearance requested."
	},
	{
		"event_index": 2,
		"trigger_type": "objective_complete",
		"trigger_condition": "open_sectors",
		"new_objectives": [
			{
				"id": "lock_sector_seven",
				"title": "Seal Sector 7 Core Ventilation",
				"description": "An unusual thermal drop has been recorded in the Sector 7 Ventilation Corridor. Initiate an EMERGENCY LOCK on the Sector 7 door to isolate the subsystem.",
				"is_active": true,
				"is_completed": false
			}
		],
		"new_messages": [
			{
				"id": "msg_ai_warning_1",
				"sender": "PROMETHEUS-AI",
				"role": "AUTOMATED FAULT DETECT",
				"timestamp": "2126-07-19 13:08:22",
				"content": """[WARNING: UNUSUAL COLD SWELL] Local temperature sensors in Sector 7 Ventilation Corridor are dropping rapidly: -12.4°C and falling. This ventilation leads directly adjacent to Core Containment.

Recommended preventative action: Restrict Sector 7. Engage EMERGENCY LOCK on Sector 7 door immediately to avoid coolant spill leak.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			},
			{
				"id": "msg_james_concern",
				"sender": "Dr. Robert James",
				"role": "Quantum Division Lead",
				"timestamp": "2126-07-19 13:09:50",
				"content": """Operator! What was that? Our quantum stability sensors just took a sharp dive. Reality integrity has dipped to 92%. We are detecting anomalous particle densities inside the ventilation line. I'm seeing timeline drift of +12ms. This is... theoretically impossible. Lock down Sector 7! Keep whatever is in that ventilation away from the primary containment line!""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			}
		],
		"status_updates": {
			"quantum": { "stability": 91.8, "integrity": 92.4, "timelineDrift": 12, "particleDensity": 4.85e6 },
			"rooms": {
				"cooling_sector": { "temperature": -192.4, "anomalyDetected": true, "anomalyStrength": 15 },
				"containment_zone": { "securityLevel": "GUARDED", "temperature": -20.5 }
			}
		},
		"system_log_text": "ALERT: Coolant temperature drop in Sector 7 Ventilation Corridor. Stability compromised."
	},
	{
		"event_index": 3,
		"trigger_type": "objective_complete",
		"trigger_condition": "lock_sector_seven",
		"new_objectives": [
			{
				"id": "seal_containment",
				"title": "Secure Primary Containment",
				"description": "Containment field has fully collapsed! Change the Primary Containment Portal state to SEALED to secure the structural barrier.",
				"is_active": true,
				"is_completed": false
			}
		],
		"new_messages": [
			{
				"id": "msg_vasquez_panic",
				"sender": "Dr. Vasquez",
				"role": "Operations Director",
				"timestamp": "2126-07-19 13:14:15",
				"content": """Operator! What is going on down there?! Dr. James is not responding on his comm-link! All the lights in Sector Beta just flickered out and we heard this... this horrific metallic screech coming from the containment vault. The automated lock on Sector 7 has been physically ruptured from the INSIDE! Get the Containment Portal SEALED! NOW!""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			},
			{
				"id": "msg_james_corrupted_1",
				"sender": "Dr. Robert James",
				"role": "Quantum Division Lead",
				"timestamp": "2126-07-19 13:16:02",
				"content": """It's not... a leak. It is a folding. The space is... thin here. Operator, I saw it. There are no shapes, only angles of light that shouldn't exist. My hands... they are echoing. They are in two places at once. Do not close the doors. The doors are an illusion. It wants us to stay in the lines. The Tesseract is... awake.""",
				"is_read": false,
				"is_corrupted": true,
				"corruption_level": 0.2
			}
		],
		"status_updates": {
			"quantum": { "stability": 64.5, "integrity": 71.2, "timelineDrift": 240, "distortion": 3.42, "darkEnergyDensity": 4.25 },
			"rooms": {
				"containment_zone": { "securityLevel": "BREACHED", "anomalyDetected": true, "anomalyStrength": 50, "personnelCount": 0 },
				"research_wing": { "securityLevel": "CRITICAL" },
				"reactor_core": { "temperature": 72.4 }
			},
			"doors": {
				"containment": "OPEN",
				"sector_seven": "OFFLINE"
			},
			"glitch": true
		},
		"system_log_text": "CRITICAL ALERT: Primary Containment Portal breached. Atmospheric pressure drop. Dimensional anomalies detected."
	},
	{
		"event_index": 4,
		"trigger_type": "objective_complete",
		"trigger_condition": "seal_containment",
		"new_objectives": [
			{
				"id": "isolate_wing_and_servers",
				"title": "Isolate Control Room Core",
				"description": "The anomaly is traversing through the facility towards the Control Room. Seal the adjoining gates. Engage EMERGENCY LOCK on Research Wing and Server Room doors.",
				"is_active": true,
				"is_completed": false
			}
		],
		"new_messages": [
			{
				"id": "msg_ai_critical_2",
				"sender": "PROMETHEUS-AI",
				"role": "TACTICAL HAZARD INTEL",
				"timestamp": "2126-07-19 13:19:55",
				"content": """CRITICAL ALERT: Dynamic biological anomaly signature detected in Research Wing. Spatial integrity index: 32%. Thermal maps in the adjoining server vault are fluctuating between -210°C and +140°C.

Operator, the primary entity is moving rapidly through the ventilation. You must immediately engage EMERGENCY LOCK on both the Research Wing and Server Room doors to isolate the control deck.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			},
			{
				"id": "msg_vasquez_screaming",
				"sender": "Dr. Vasquez",
				"role": "Operations Director",
				"timestamp": "2126-07-19 13:21:04",
				"content": """They're gone! The entire research team in Sector Beta... the life signs just vanished off my monitor! There was no sound, just... their biosensors went flat instantly! Operator, we can hear heavy, metallic drags dragging above us in the sub-ceiling! It's coming towards Control Room Omega! Isolate our deck! LOCK THE RESEARCH WING! DO IT BEFORE IT FINDS THE VENTS!""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			}
		],
		"status_updates": {
			"quantum": { "stability": 31.8, "integrity": 42.0, "resonance": 880.2, "timelineDrift": 1540, "distortion": 14.8 },
			"rooms": {
				"research_wing": { "securityLevel": "BREACHED", "personnelCount": 0, "anomalyDetected": true, "anomalyStrength": 85 },
				"server_vault": { "securityLevel": "CRITICAL", "anomalyDetected": true, "anomalyStrength": 45 },
				"control_room": { "securityLevel": "GUARDED", "temperature": 16.8 }
			},
			"glitch": true
		},
		"system_log_text": "TERRITORIAL ANOMALY ADVECTING. High spatial density detected."
	},
	{
		"event_index": 5,
		"trigger_type": "objective_complete",
		"trigger_condition": "isolate_wing_and_servers",
		"new_objectives": [
			{
				"id": "restore_power",
				"title": "Recover Facility Power Grid",
				"description": "Breakers tripped! Click the Power Controls panel to reset the tripped breaker, engage auxiliary fuel cells, and restore structural emergency power.",
				"is_active": true,
				"is_completed": false
			}
		],
		"new_messages": [
			{
				"id": "msg_ai_blackout",
				"sender": "PROMETHEUS-AI",
				"role": "RESERVE PROTOCOL BOOT",
				"timestamp": "2126-07-19 13:25:30",
				"content": """[CATASTROPHIC POWER CRISIS] MAIN BREAKER TRIPPED. SUBSTATION 4 OVERRULING COMPROMISED. SYSTEMS GOING OFFLINE. CORE COOLING SUSPENDED. EMERGENCY BACKUP BATTERIES ENGAGING IN CONTROL ROOM OMEGA.

Operator, navigate to the Power Grid console. Flip the Main Breaker back online and boost fuel cells to bypass reactor meltdown.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			},
			{
				"id": "msg_james_corrupted_2",
				"sender": "Dr. Robert James",
				"role": "Quantum Division Lead",
				"timestamp": "2126-07-19 13:27:12",
				"content": """I cAn hEaR tHe cArDs fAlLiNg. sHrEyAnSh... hE iS iN tHe cOrE. wE aRe nOt dYiNg. wE aRe jUsT sPrEaDiNg tHrOuGh tHe pArAlLeLs. dOn't fIgHt tHe dArKnEsS... tHe TESSERACT... iT hAs uNlOcKeD oUr mInDs. oPeN tHe tErMiNaL. dEcRyPt uS.""",
				"is_read": false,
				"is_corrupted": true,
				"corruption_level": 0.65
			}
		],
		"status_updates": {
			"quantum": { "stability": 4.8, "integrity": 11.5, "resonance": 1420.5, "timelineDrift": 8400, "distortion": 68.4 },
			"power": {
				"gridAlpha": false,
				"gridBeta": false,
				"auxPower": true,
				"breakerTripped": true,
				"batteryCharge": 32.0,
				"fuelCells": 15.0,
				"systemLoad": 1400
			},
			"rooms": {
				"power_station": { "power": false, "securityLevel": "CRITICAL", "anomalyDetected": true, "anomalyStrength": 30 },
				"control_room": { "power": false, "securityLevel": "CRITICAL", "temperature": 11.2 },
				"tesseract_chamber": { "power": false },
				"reactor_core": { "power": false, "temperature": 120.4 }
			},
			"doors": {
				"main_gate": "OFFLINE",
				"sector_alpha": "OFFLINE",
				"sector_beta": "OFFLINE",
				"sector_gamma": "OFFLINE",
				"sector_seven": "OFFLINE",
				"containment": "OFFLINE",
				"research_wing": "OFFLINE",
				"cooling": "OFFLINE",
				"server_room": "OFFLINE",
				"power_grid": "OFFLINE",
				"tesseract_chamber": "OFFLINE"
			},
			"glitch": true
		},
		"system_log_text": "CATASTROPHIC SHORT-CIRCUIT. System power: 0%. Diagnostic feeds offline."
	},
	{
		"event_index": 6,
		"trigger_type": "objective_complete",
		"trigger_condition": "restore_power",
		"new_objectives": [
			{
				"id": "survive_storm",
				"title": "Survive the Quantum Calibration Storm",
				"description": "The reactor's power grid is undergoing severe, high-energy quantum fluctuations! Keep core stability above 10%, manage rogue blast door trips, and keep the cooling loop functional for 180 seconds.",
				"is_active": true,
				"is_completed": false
			}
		],
		"new_messages": [
			{
				"id": "msg_storm_ai",
				"sender": "PROMETHEUS-AI",
				"role": "REACTOR CALIBRATION MONITOR",
				"timestamp": "2126-07-19 13:28:45",
				"content": """[CRITICAL MASS CALIBRATION STORM ENGAGED]

All facility grids have been energized, but the power surge has created an unstable quantum feedback loop. Core temperature is fluctuating violently.

Operator, you must keep the station stabilized. A full system lock calibration countdown is active: 180 SECONDS. Beware: inter-dimensional space-time rifts are causing physical blast doors to trip open/closed autonomously. Keep the Helium Cooling Ventilation OPEN and ensure containment remains SEALED. Maintain stability at all costs.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			},
			{
				"id": "msg_vasquez_storm",
				"sender": "Dr. Vasquez",
				"role": "Operations Director",
				"timestamp": "2126-07-19 13:29:10",
				"content": """Operator! The whole core is screaming! The gravity meters are spinning in circles! Doors are slamming shut and locking us out of secondary sectors. Keep that helium coolant loop flowing! If the Helium cooling substation rises above -100°C, the reactor will experience a total thermal blowout. Keep the cooling doors open and override any rogue locks on our dashboard!""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			}
		],
		"status_updates": {
			"quantum": { "stability": 48.5, "integrity": 35.0, "resonance": 1100.0, "timelineDrift": 12400, "distortion": 18.5 },
			"rooms": {
				"control_room": { "power": true, "securityLevel": "GUARDED", "temperature": 18.5 },
				"cooling_sector": { "temperature": -145.2, "anomalyDetected": true, "anomalyStrength": 65 },
				"reactor_core": { "power": true, "temperature": 95.0 }
			},
			"doors": {
				"cooling": "OPEN",
				"containment": "CLOSED"
			},
			"glitch": true
		},
		"system_log_text": "REACTOR POWER SURGE ENGAGED. DYNAMIC FREQUENCY SURGE CALIBRATION COMMENCED."
	},
	{
		"event_index": 7,
		"trigger_type": "objective_complete",
		"trigger_condition": "survive_storm",
		"new_objectives": [
			{
				"id": "unlock_tesseract",
				"title": "Execute Quantum Consciousness Override",
				"description": "The primary power grid has been restored but core security is bypassed. The TESSERACT is fully charged and unlocked. ACCESS the TESSERACT interface to trigger the emergency override.",
				"is_active": true,
				"is_completed": false
			}
		],
		"new_messages": [
			{
				"id": "msg_ai_tesseract_unlocked",
				"sender": "PROMETHEUS-AI",
				"role": "OMEGA TERMINAL OVERRIDE",
				"timestamp": "2126-07-19 13:30:00",
				"content": """[TESSERACT ACCESS RE-ROUTED] Core quantum charge completed. Power stability achieved. However, the dimensional fold has completely bypassed physical locking structures. A localized gravitational gravity well is expanding beneath Control Room Omega.

WARNING: The consciousness cores of Dr. Robert James and Senior Architect Shreyansh Kumar Rao have been digitized and integrated. Open the TESSERACT full terminal immediately to override core containment.""",
				"is_read": false,
				"is_corrupted": false,
				"corruption_level": 0.0
			},
			{
				"id": "msg_vasquez_final",
				"sender": "Dr. Vasquez",
				"role": "Operations Director",
				"timestamp": "2126-07-19 13:31:05",
				"content": """Operator, I can hear it breathing... it's right outside my safety vault. But there is no shadow... just... space curving around a black tear. If you can hear me, activate the TESSERACT system bypass. It's our only chance to seal the rift. I don't care what it does to the servers. End this. Active the terminal. Do it, now! Please—""",
				"is_read": false,
				"is_corrupted": true,
				"corruption_level": 0.3
			}
		],
		"status_updates": {
			"quantum": { "stability": 12.4, "integrity": 22.1, "resonance": 1980.0, "distortion": 99.9, "timelineDrift": 184500 },
			"power": {
				"gridAlpha": true,
				"gridBeta": true,
				"breakerTripped": false,
				"batteryCharge": 100,
				"fuelCells": 85,
				"systemLoad": 18500
			},
			"rooms": {
				"control_room": { "power": true, "securityLevel": "CRITICAL", "anomalyDetected": true, "anomalyStrength": 95 },
				"tesseract_chamber": { "power": true, "securityLevel": "BREACHED", "anomalyDetected": true, "anomalyStrength": 100 }
			},
			"doors": {
				"main_gate": "SEALED",
				"sector_alpha": "SEALED",
				"sector_beta": "SEALED",
				"sector_gamma": "SEALED",
				"research_wing": "SEALED",
				"cooling": "SEALED",
				"server_room": "SEALED",
				"power_grid": "SEALED",
				"tesseract_chamber": "OPEN"
			}
		},
		"system_log_text": "TESSERACT SYSTEM DETECTS QUANTUM RESIDUE IN CHASSIS. OMEGA PROTOCOLS UNLOCKED."
	}
]

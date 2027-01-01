extends Node2D

var screenshake_time = -1
var hidden_UI = false

func get_body():
	return($PlayerBody)

func get_status_effect():
	return($"Non Attached UI Elements/Status_effects")

func set_screenshake(time):
	screenshake_time = time

func _physics_process(_delta: float) -> void:
	if screenshake_time >= 0:
		screenshake_time -= 1
		
		if screenshake_time > 0:
			$Camera2D.position = Vector2(randi_range(-10,10),randi_range(-20,0))
		
		if screenshake_time == 0:
			$Camera2D.position = Vector2(0,-10)

func change_class(cls):
	var current_health_percentage = Global.health/Global.max_health

	Global.attack1t = 0
	Global.attack2t = 0
	Global.attack3t = 0
	Global.attack4t = 0
	Global.attack5t = 0
	Global.ultimatet = 0
	Global.player_class = cls
	$PlayerBody.attacking = false

	Global.check_class()
	Global.stamina = Global.max_stamina
	Global.health = Global.max_health * current_health_percentage
	$PlayerBody/Class_Actions.set_class_items()

func change_trait(trt):
	$PlayerBody/Class_Actions.reset_stam_usage()
	# removes previous trait buff
	if Global.player_trait == "Regenerator":
		Global.bonus_health_regen -= 15.0

	elif Global.player_trait == "Arrogance":
		Global.bonus_power -= 15
		Global.bonus_defense += 5

	elif Global.player_trait == "Glass Tank":
		Global.max_health_adds -= maxi(0, (20 - Global.defense) * 5)

	elif Global.player_trait == "Sturdy Body":
		Global.max_health_adds -= 25
		Global.bonus_power -= 8
		Global.bonus_defense -= 4
		Global.bonus_agility += 4

	elif Global.player_trait == "Smart Mind":
		Global.bonus_intellect -= 12
		Global.crit_chance_adds -= 4
		Global.defense_penetration_adds -= 4

	Global.player_trait = trt

	# adds new trait buff
	if trt == "Regenerator":
		Global.bonus_health_regen += 15.0

	elif Global.player_trait == "Arrogance":
		Global.bonus_power += 15
		Global.bonus_defense -= 5

	elif Global.player_trait == "Sturdy Body":
		Global.max_health_adds += 25
		Global.bonus_power += 8
		Global.bonus_defense += 4
		Global.bonus_agility -= 4

	elif Global.player_trait == "Smart Mind":
		Global.bonus_intellect += 12
		Global.crit_chance_adds += 4
		Global.defense_penetration_adds += 4

	$"Non Attached UI Elements/Inventory".update_trait_description()

func hide_attack_UI(val = true):
	hidden_UI = val
	$"Non Attached UI Elements/MoveList".ignore_filter(val)

func change_zoom(val):
	$Camera2D.zoom = Vector2(val, val)
	$"Non Attached UI Elements".scale = Vector2(1/val, 1/val)

func toggle_dpad():
	if Global.mobile_controls:
		$"Non Attached UI Elements/DpadButtons".visible = true
	else:
		$"Non Attached UI Elements/DpadButtons".visible = false

func _ready() -> void:
	toggle_dpad()

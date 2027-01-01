extends Node2D

var player_class = Global.player_class
@onready var class_node = $brawler

var animation
var hat

var start_stam
var stam_usage = 0

@onready var prog_bars = $"../../Non Attached UI Elements/Prog_Bars"

@onready var player = get_parent()

func stam_usage_check():
	if start_stam - Global.stamina > 0:
		stam_usage += start_stam - Global.stamina

func set_class_items():
	player_class = Global.player_class

	class_node.set_active(false)

	var class_actions = $"."

	for i in range(class_actions.get_child_count()):
		class_actions.get_child(i).visible = false

	if player_class == "brawler":
		class_node = $brawler
		animation = $brawler/skills
		hat = $brawler/hat
		$brawler.visible = true

	elif player_class == "needle":
		class_node = $needle
		animation = $needle/skills
		hat = $needle/hat
		$needle.visible = true

	elif player_class == "reaper":
		class_node = $reaper
		animation = $reaper/skills
		hat = $reaper/hat
		$reaper.visible = true

	elif player_class == "paladin":
		class_node = $paladin
		animation = $paladin/skills
		hat = $paladin/hat
		$paladin.visible = true

	elif player_class == "shadow":
		class_node = $shadow
		animation = $shadow/skills
		hat = $shadow/hat
		$shadow.visible = true
	
	elif player_class == "deadeye":
		class_node = $deadeye
		animation = $deadeye/skills
		hat = $deadeye/hat
		$deadeye.visible = true
		
	elif player_class == "lightning":
		class_node = $lightning
		animation = $lightning/skills
		hat = $lightning/hat
		$lightning.visible = true

	elif player_class == "draco":
		# implement later
		class_node = $brawler
		animation = $brawler/skills
		hat = $draco/hat

	class_node.set_active(true)

func get_description():
	return(class_node.get_description())

func attack_1():
	if Input.is_action_pressed("attack 1") and Global.stun_time == 0 and Global.attack1t == 0 and not player.get_attacking() and Global.player_attacks >= 1:
		start_stam = Global.stamina
		class_node.init_attack_1()
		prog_bars.Update_STAM()
		stam_usage_check()

func attack_2():
	if Input.is_action_pressed("attack 2") and Global.stun_time == 0 and Global.attack2t == 0 and not player.get_attacking() and Global.player_attacks >= 2:
		start_stam = Global.stamina
		class_node.init_attack_2()
		prog_bars.Update_STAM()
		stam_usage_check()

func attack_3():
	if Input.is_action_pressed("attack 3") and Global.stun_time == 0 and Global.attack3t == 0 and not player.get_attacking() and Global.player_attacks >= 3:
		start_stam = Global.stamina
		class_node.init_attack_3()
		prog_bars.Update_STAM()
		stam_usage_check()

func attack_4():
	if Input.is_action_pressed("attack 4") and Global.stun_time == 0 and Global.attack4t == 0 and not player.get_attacking() and Global.player_attacks >= 4:
		start_stam = Global.stamina
		class_node.init_attack_4()
		prog_bars.Update_STAM()
		stam_usage_check()

func attack_5():
	if Input.is_action_pressed("attack 5") and Global.stun_time == 0 and Global.attack5t == 0 and not player.get_attacking() and Global.player_attacks >= 5:
		start_stam = Global.stamina
		class_node.init_attack_5()
		prog_bars.Update_STAM()
		stam_usage_check()

func ultimate():
	if Input.is_action_pressed("ultimate") and Global.ultimatet == 0 and Global.ultimate_charge == 1000 and not player.get_attacking() and Global.ultimate_attack == 1:
		class_node.init_ultimate()
		prog_bars.Update_STAM()

func hat_animations():
	var hat_mode = get_parent().get_hat_mode()
	
	var hat_check = false
	
	if player.get_attacking():
		hat_check = Global.player_dir == -1
	else :
		hat_check = player.get_anim_flip()
	
	hat.speed_scale = (Global.player_spd * 0.035)
	if hat_check:
		hat.flip_h = true
		hat.position.x = 4
	else:
		hat.flip_h = false
		hat.position.x = -4

	hat.play("hat_%s" % hat_mode)

func reset_stam_usage():
	stam_usage = 0

func _ready() -> void:
	set_class_items()

func _physics_process(_delta: float) -> void:
	if Global.player_trait == "Fatigue Maxxing":
		if stam_usage >= 50:
			$"../../Non Attached UI Elements/Status_effects".add_maxxing()
			stam_usage -= 50
	if Global.player_trait == "Gambler's Fallacy":
		if stam_usage >= 20:
			$"../../Non Attached UI Elements/Status_effects".add_gambler(int(stam_usage/20))
			stam_usage -= int(stam_usage/20) * 20
	
	hat_animations()
	attack_1()
	attack_2()
	attack_3()
	attack_4()
	attack_5()
	ultimate()

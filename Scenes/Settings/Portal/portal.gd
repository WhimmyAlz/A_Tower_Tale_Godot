extends Area2D

var entered = false
@onready var base_floor = get_parent().get_parent()

var preload_skelebone = preload("res://Scenes/Mobs/Skelebone/skelebone.tscn")
var preload_nerd = preload("res://Scenes/Mobs/Nerd/nerd.tscn")
var preload_sir_blob = preload("res://Scenes/Bosses/Sir Blob/sir_blob.tscn")
var preload_undead_ranger = preload("res://Scenes/Mobs/Undead_ranger/Undead_ranger.tscn")
var preload_undead_warrior = preload("res://Scenes/Mobs/undead_warrior/undead_warrior.tscn")
var preload_chomper = preload("res://Scenes/Mobs/chomper/chomper.tscn")
var preload_odon = preload("res://Scenes/Bosses/Odon/odon.tscn")
var preload_nell = preload("res://Scenes/Bosses/Nell/Nell.tscn")
var preload_gray_bird = preload("res://Scenes/Mobs/gray_bird/gray_bird.tscn")
var preload_shadow_hand = preload("res://Scenes/Mobs/shadow_hand/Shadow_hand.tscn")
var preload_mourning_ghoul = preload("res://Scenes/Bosses/Mourning Ghoul/Mourning_ghoul.tscn")
var preload_patchworked = preload("res://Scenes/Mobs/patchworked/patchworked.tscn")
var preload_undead_rogue = preload("res://Scenes/Mobs/undead_rogue/undead_rogue.tscn")

static var endless_avaliable_mobs = 2
static var min_max_enemies = [1, 2]

func set_pos(vector2):
	position = vector2

func progress_floor():
	Global.floors += 1
	
	var enemy_list = get_tree().current_scene.get_node("Enemies")
	
	for i in range(enemy_list.get_child_count()):
		if enemy_list.get_child(i).is_in_group("merchant"):
			enemy_list.get_child(i).delete()
	
	var player = get_tree().current_scene.get_node("Player").get_child(0)
	player.reset_regen_amount()
	
	base_floor.bg_add_y_pos()
	
	if Global.difficulty == "easy":
		init_floor_mobs_easy(Global.floors)
	elif Global.difficulty == "normal":
		init_floor_mobs_normal(Global.floors)
	elif Global.difficulty == "endless":
		init_floor_mobs_endless(Global.floors)

func spawn_skeleton(pos, level):
	var skelebone = preload_skelebone.instantiate()
	skelebone.set_pos(pos)
	skelebone.Level = level
	base_floor.add_enemy(skelebone)

func spawn_nerd(pos, level):
	var nerd = preload_nerd.instantiate()
	nerd.set_pos(pos)
	nerd.Level = level
	base_floor.add_enemy(nerd)

func spawn_sir_blob(pos, level):
	var sir_blob = preload_sir_blob.instantiate()
	sir_blob.set_pos(pos)
	sir_blob.Level = level
	base_floor.add_enemy(sir_blob)

func spawn_undead_ranger(pos, level):
	var undead_ranger = preload_undead_ranger.instantiate()
	undead_ranger.set_pos(pos)
	undead_ranger.Level = level
	base_floor.add_enemy(undead_ranger)

func spawn_undead_warrior(pos, level):
	var undead_warrior = preload_undead_warrior.instantiate()
	undead_warrior.set_pos(pos)
	undead_warrior.Level = level
	base_floor.add_enemy(undead_warrior)

func spawn_chomper(pos, level):
	var chomper = preload_chomper.instantiate()
	chomper.set_pos(pos)
	chomper.Level = level
	base_floor.add_enemy(chomper)

func spawn_odon(pos, level):
	var odon = preload_odon.instantiate()
	odon.set_pos(pos)
	odon.Level = level
	base_floor.add_enemy(odon)

func spawn_nell(pos, level):
	var nell = preload_nell.instantiate()
	nell.set_pos(pos)
	nell.Level = level
	base_floor.add_enemy(nell)

func spawn_gray_bird(pos, level):
	var gray_bird = preload_gray_bird.instantiate()
	gray_bird.set_pos(pos)
	gray_bird.Level = level
	base_floor.add_enemy(gray_bird)

func spawn_shadow_hand(pos, level):
	var shadow_hand = preload_shadow_hand.instantiate()
	shadow_hand.set_pos(pos)
	shadow_hand.Level = level
	base_floor.add_enemy(shadow_hand)

func spawn_mourning_ghoul(pos, level):
	var mourning_ghoul = preload_mourning_ghoul.instantiate()
	mourning_ghoul.set_pos(pos)
	mourning_ghoul.Level = level
	base_floor.add_enemy(mourning_ghoul)

func spawn_patchworked(pos, level):
	var patchworked = preload_patchworked.instantiate()
	patchworked.set_pos(pos)
	patchworked.Level = level
	base_floor.add_enemy(patchworked)

func spawn_undead_rogue(pos, level):
	var undead_rogue = preload_undead_rogue.instantiate()
	undead_rogue.set_pos(pos)
	undead_rogue.Level = level
	base_floor.add_enemy(undead_rogue)


func spawn(enemy, level):
	if enemy == "nerd":
		spawn_enemy(preload_nerd, level)
	elif enemy == "skelebone":
		spawn_enemy(preload_skelebone, level)
	elif enemy == "sir_blob":
		spawn_enemy(preload_sir_blob, level)
	elif enemy == "undead_ranger":
		spawn_enemy(preload_undead_ranger, level)
	elif enemy == "undead_warrior":
		spawn_enemy(preload_undead_warrior, level)
	elif enemy == "chomper":
		spawn_enemy(preload_chomper, level)
	elif enemy == "odon":
		spawn_enemy(preload_odon, level)
	elif enemy == "nell":
		spawn_enemy(preload_nell, level)
	elif enemy == "gray_bird":
		spawn_enemy(preload_gray_bird, level)
	elif enemy == "shadow_hand":
		spawn_enemy(preload_shadow_hand, level)
	elif enemy == "mourning_ghoul":
		spawn_enemy(preload_mourning_ghoul, level)
	elif enemy == "patchworked":
		spawn_enemy(preload_patchworked, level)
	elif enemy == "undead_rogue":
		spawn_enemy(preload_undead_rogue, level)

func spawn_enemy(enemy_preload, lvl):
	var enemy = enemy_preload.instantiate()
	enemy.set_pos(Vector2(randi_range(-700, 700), 0))
	enemy.Level = int(lvl)
	get_tree().current_scene.get_node("Enemies").add_child(enemy)

func floor_num_ors(floor_num, list):
	for i in range(len(list)):
		if floor_num == list[i]:
			return(true)
	return(false)

func init_floor_mobs_endless(floor_num):
	var est_power = 225 * (1 + pow(floor_num * 0.25, 2))
	
	if floor_num_ors(floor_num, [3, 5, 7, 11, 12, 14, 17]):
		endless_avaliable_mobs += 1
	if floor_num == 6:
		min_max_enemies = [2, 3]
	if floor_num == 12:
		min_max_enemies = [3, 4]
	if floor_num == 18:
		min_max_enemies = [3, 5]
	if floor_num == 25:
		min_max_enemies = [3, 6]
	
	var target_mobs = randi_range(min_max_enemies[0], min_max_enemies[1])
	
	if target_mobs == 1:
		est_power /= 1.33
	
	var mob_list = ["nerd", "skelebone", "undead_ranger", "undead_warrior", "chomper", "gray_bird", "shadow_hand", "patchworked", "undead_rogue"]
	var mob_dict = {"nerd" : [60, 22], "skelebone" : [80, 16], "undead_ranger" : [95, 18], "undead_warrior" : [105, 25], "chomper" : [140, 30],
	"gray_bird" : [120, 24], "shadow_hand" : [120, 24], "patchworked" : [350, 50], "undead_rogue" : [180, 35]}
	
	var target_mob_power = est_power/target_mobs
	
	var picked_mobs = []
	var picked_levels = []
	
	for i in range(target_mobs):
		picked_mobs.append(mob_list[randi_range(0, endless_avaliable_mobs-1)])
	
	for i in range(target_mobs):
		var level_range = [
		roundi((0.75 * target_mob_power - mob_dict[picked_mobs[i]][0])/mob_dict[picked_mobs[i]][1]),
		roundi((1.25 * target_mob_power - mob_dict[picked_mobs[i]][0])/mob_dict[picked_mobs[i]][1])]

		picked_levels.append(randi_range(level_range[0], level_range[1]))
	
	for i in range(target_mobs):
		spawn(picked_mobs[i], maxi(picked_levels[i], 0))

func init_floor_mobs_normal(floor_num):
	if floor_num == 1:
		spawn_nerd(Vector2(800, 0), 2)
		spawn_skeleton(Vector2(0, 0), 3)
	elif floor_num == 2:
		spawn_skeleton(Vector2(-700, 0), 5)
		spawn_skeleton(Vector2(700, 0), 5)
	elif floor_num == 3:
		spawn_nerd(Vector2(500, 0), 2)
		spawn_skeleton(Vector2(0, 0), 8)
	elif floor_num == 4:
		spawn_nerd(Vector2(500, 0), 3)
		if randi_range(1,10) == 1:
			spawn_undead_warrior(Vector2(0, 0), 2)
		else:
			spawn_skeleton(Vector2(0, 0), 10)
	elif floor_num == 5:
		spawn_sir_blob(Vector2(700, 0), 1)
	elif floor_num == 6:
		spawn_undead_ranger(Vector2(700, 0), 6)
		spawn_undead_ranger(Vector2(-700, 0), 6)
	elif floor_num == 7:
		spawn_skeleton(Vector2(700, 0), 10)
		spawn_undead_ranger(Vector2(-700, 0), 7)
	elif floor_num == 8:
		spawn_nerd(Vector2(800, 0), 10)
		spawn_undead_warrior(Vector2(500, 0), 8)
		spawn_undead_ranger(Vector2(-700, 0), 8)
	elif floor_num == 9:
		spawn_chomper(Vector2(700, 0), 7)
		spawn_undead_ranger(Vector2(-700, 0), 8)
		spawn_skeleton(Vector2(700, 0), 10)
	elif floor_num == 10:
		spawn_odon(Vector2(-700, 0), 1)
		spawn_nell(Vector2(700, 0), 1)
	elif floor_num == 11:
		spawn_nerd(Vector2(700, 0), 9)
		spawn_gray_bird(Vector2(-800, 0), 6)
	elif floor_num == 12:
		spawn_gray_bird(Vector2(-800, 0), 4)
		spawn_gray_bird(Vector2(800, 0), 4)
	elif floor_num == 13:
		spawn_undead_warrior(Vector2(-600, 0), 2)
		spawn_undead_warrior(Vector2(600, 0), 2)
		spawn_chomper(Vector2(0, 0), 7)
		spawn_skeleton(Vector2(-700, 0), 10)
	elif floor_num == 14:
		spawn_nerd(Vector2(800, 0), 20)
		spawn_undead_warrior(Vector2(600, 0), 9)
		spawn_undead_ranger(Vector2(-700, 0), 14)
		spawn_gray_bird(Vector2(-800, 0), 7)
	elif floor_num == 15:
		spawn_mourning_ghoul(Vector2(700, 600), 1)
	elif floor_num == 16:
		spawn_patchworked(Vector2(-600, 0), 4)
	elif floor_num == 17:
		spawn_patchworked(Vector2(-600, 0), 6)
		spawn_patchworked(Vector2(600, 0), 4)
	elif floor_num == 18:
		spawn_undead_rogue(Vector2(-600, 0), 5)
		spawn_patchworked(Vector2(600, 0), 7)
	elif floor_num == 19:
		spawn_undead_rogue(Vector2(-700, 0), 21)
		spawn_undead_warrior(Vector2(-600, 0), 11)
		spawn_undead_warrior(Vector2(600, 0), 21)
		spawn_undead_ranger(Vector2(700, 0), 17)
	else:
		get_tree().change_scene_to_file("res://Splash_Loading screens/demoEndScreen.tscn")


func init_floor_mobs_easy(floor_num):
	if floor_num == 1:
		spawn_nerd(Vector2(800, 0), 1)
		spawn_skeleton(Vector2(0, 0), 1)
	elif floor_num == 2:
		spawn_skeleton(Vector2(-700, 0), 2)
		spawn_skeleton(Vector2(700, 0), 2)
	elif floor_num == 3:
		spawn_nerd(Vector2(500, 0), 2)
		spawn_skeleton(Vector2(0, 0), 5)
	elif floor_num == 4:
		spawn_nerd(Vector2(500, 0), 2)
		if randi_range(1,10) == 1:
			spawn_undead_warrior(Vector2(0, 0), 0)
		else:
			spawn_skeleton(Vector2(0, 0), 6)
	elif floor_num == 5:
		spawn_sir_blob(Vector2(700, 0), 0)
	elif floor_num == 6:
		spawn_undead_ranger(Vector2(700, 0), 3)
		spawn_undead_ranger(Vector2(-700, 0), 3)
	elif floor_num == 7:
		spawn_skeleton(Vector2(700, 0), 6)
		spawn_undead_ranger(Vector2(-700, 0), 4)
	elif floor_num == 8:
		spawn_nerd(Vector2(800, 0), 10)
		spawn_undead_warrior(Vector2(500, 0), 4)
		spawn_undead_ranger(Vector2(-700, 0), 5)
	elif floor_num == 9:
		spawn_chomper(Vector2(700, 0), 2)
		spawn_undead_ranger(Vector2(-700, 0), 5)
		spawn_skeleton(Vector2(700, 0), 6)
	elif floor_num == 10:
		spawn_odon(Vector2(-700, 0), 0)
		spawn_nell(Vector2(700, 0), 0)
	elif floor_num == 11:
		spawn_nerd(Vector2(700, 0), 6)
		spawn_gray_bird(Vector2(-800, 0), 3)
	elif floor_num == 12:
		spawn_gray_bird(Vector2(-800, 0), 1)
		spawn_gray_bird(Vector2(800, 0), 2)
	elif floor_num == 13:
		spawn_undead_warrior(Vector2(-600, 0), 0)
		spawn_undead_warrior(Vector2(600, 0), 0)
		spawn_chomper(Vector2(0, 0), 2)
		spawn_skeleton(Vector2(-700, 0), 6)
	elif floor_num == 14:
		spawn_nerd(Vector2(800, 0), 12)
		spawn_undead_warrior(Vector2(600, 0), 5)
		spawn_undead_ranger(Vector2(-700, 0), 8)
		spawn_gray_bird(Vector2(-800, 0), 4)
	elif floor_num == 15:
		spawn_mourning_ghoul(Vector2(700, 600), 0)
	elif floor_num == 16:
		spawn_patchworked(Vector2(-600, 0), 1)
	elif floor_num == 17:
		spawn_patchworked(Vector2(-600, 0), 2)
		spawn_patchworked(Vector2(600, 0), 1)
	elif floor_num == 18:
		spawn_undead_rogue(Vector2(-600, 0), 2)
		spawn_patchworked(Vector2(600, 0), 3)
	elif floor_num == 19:
		spawn_undead_rogue(Vector2(-700, 0), 10)
		spawn_undead_warrior(Vector2(600, 0), 6)
		spawn_undead_warrior(Vector2(600, 0), 10)
		spawn_undead_ranger(Vector2(700, 0), 8)
	else:
		get_tree().change_scene_to_file("res://Splash_Loading screens/demoEndScreen.tscn")



func _physics_process(_delta: float) -> void:
	if Global.stun_time == 0 and entered and Input.is_action_just_released("interact"):
		
		var Misc_child_count = get_tree().current_scene.get_node("Misc").get_child_count()
		
		if Misc_child_count > 0:
			for i in range(Misc_child_count):
				if get_tree().current_scene.get_node("Misc").get_child(i-1).is_in_group("portal_despawned"):
					get_tree().current_scene.get_node("Misc").get_child(i-1).queue_free()
		
		progress_floor()
		base_floor.reset_portal_limiter()
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	var collider = body
	if collider.is_in_group("player"):
		entered = true
		$EToInteract.visible = true

func _on_body_exited(body: Node2D) -> void:
	var collider = body
	if collider.is_in_group("player"):
		entered = false
		$EToInteract.visible = false

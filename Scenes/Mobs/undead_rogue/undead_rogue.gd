extends enemyBase

var shard = preload("res://Scenes/Mobs/undead_rogue/dark_shard.tscn")

var stats_offset = Vector2(170, 0)
var shots = 0

@onready var undead_rogue_animation = $UndeadRogueSprite

func set_description():
	description = "[b]Undead Rogue[/b]\nLevel: %d\n\n[i]\"Insert quote sometime\"[/i]\n\nHealth: %d\nDamage: %d\nDefense: %d\nDefense Penetration: %d\n\nDescription:\nAnother another long dead adventurer.. Throws an extra bomb every third attack.\n\nDrops:\n1-3 Essence of Regret (99%%)\n3-6 Bone Fragment (100%%)\n%d-%d xp" % [Level, Health, Damage, Defense, Defense_pen, xp_range[0], xp_range[1]]

func set_pos(pos):
	position = pos

func move(animation):
	undead_rogue_animation = animation
	animation.speed_scale = Speed * 0.25
	face_player(animation)
	
	if self.is_on_floor():
		if abs(self.position.x - player.position.x) > 900:
			self.position.x += Speed * direction
			animation.play("walk")
		elif abs(self.position.x - player.position.x) < 700:
			self.position.x -= Speed * direction
			animation.play("walk")
		else:
			animation.play("idle")
	else:
		animation.play("idle")

	set_direction(self, player)

func throw():
	var projectile = shard.instantiate()
	
	projectile.set_pos(position + Vector2(direction * -10, -140))
	projectile.set_velocity_y(-3 - abs(self.position.x - player.position.x) * 0.015)
	projectile.set_damage(Damage)
	projectile.set_direction(direction)
	projectile.set_defense_pen(Defense_pen)
	get_tree().current_scene.get_node("Projectiles").add_child(projectile)

func throw_double():
	var projectile = shard.instantiate()
	
	projectile.set_pos(position + Vector2(direction * -10, -140))
	projectile.set_speed(11)
	projectile.set_velocity_y(-3 - abs(self.position.x - player.position.x) * 0.015)
	projectile.set_damage(Damage)
	projectile.set_direction(direction)
	projectile.set_defense_pen(Defense_pen)
	get_tree().current_scene.get_node("Projectiles").add_child(projectile)
	
	var projectile2 = shard.instantiate()
	
	projectile2.set_pos(position + Vector2(direction * -10, -140))
	projectile2.set_speed(6)
	projectile2.set_velocity_y(-3 - abs(self.position.x - player.position.x) * 0.0125)
	projectile2.set_damage(Damage)
	projectile2.set_direction(direction)
	projectile2.set_defense_pen(Defense_pen)
	get_tree().current_scene.get_node("Projectiles").add_child(projectile2)

func on_death():
	if death_rewards == 1:
		player.gain_xp(randi_range(xp_range[0], xp_range[1]))
		check_class_misc()
		player.add_item("Bone Fragment", randi_range(3,6))
		if 99 >= randi_range(1, 100):
			player.add_item("Essence of Regret", randi_range(1, 3), Color.CORAL)
	death_rewards = 0
	queue_free()

func set_level_stats():
	# Reminder to self:
	# Level is display level while level is used functionally
	var level = Level - 1
	
	if check_stats_unchanged():
		xp_range = [10, 16]
		Health = 150 + (level * 40)
		Max_Health = 150 + (level * 40)
		Speed = 4
		Damage = 25 + (level * 2)
		Defense_pen = 0
		Defense = 1

	Name = "Undead Rogue"
	update_hp_bar()
	$HealthBar.set_name_size(18)
	
	set_description()

	update_display_name(Name)
	$EnemyStatsList.set_offset(stats_offset)
	$EnemyStatsList.set_size(3)
	$EnemyStatsList.set_text(description)

## dto is damage text offset
func set_dto():
	damage_text_offset = Vector2(-40, -300)

func _physics_process(_delta: float) -> void:
	
	if attackt >= 0 and attackt <= 199:
		if stunnedf == 0:
			move($UndeadRogueSprite)
			attackt += 1
		else:
			undead_rogue_animation.play("idle")
			undead_rogue_animation.pause()
			stunnedf -= 1
		
	elif attackt >= 200 and attackt <= 265:
		if attackt == 201:
			set_direction(self, player)
			face_player(undead_rogue_animation)
			$UndeadRogueSprite.play("attack")
		
		if attackt == 240:
			if shots == 2:
				throw_double()
				shots = 0
			else:
				throw()
			shots += 1
	
		attackt += 1
	if attackt >= 265:
		attackt = 0
		
	take_all_status_effects()
	
	check_phase()
	spawn_frames()
	friction()
	vert_velocities()
	move_and_slide()
	
	if mouse_over:
		update_description()

func update_description():
	set_description()
	$EnemyStatsList.set_text(description)
	$EnemyStatsList.fix_pos()

func _on_stats_collider_mouse_entered() -> void:
	$EnemyStatsList.visible = true
	mouse_over = true
	update_description()

func _on_stats_collider_mouse_exited() -> void:
	mouse_over = false
	$EnemyStatsList.visible = false

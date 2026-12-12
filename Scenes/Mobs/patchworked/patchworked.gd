extends enemyBase

var bone = preload("res://Scenes/Mobs/Skelebone/bone.tscn")

var stats_offset = Vector2(200, -30)

@onready var patchworked_animation = $PatchworkedSprite

func set_description():
	description = "[b]Patchworked[/b]\nLevel: %d\n\n[i]\"Let. Us. Free.\"[/i]\n\nHealth: %d\nDamage: %d\nDefense: %d\nDefense Penetration: %d\n\nDescription:\nA living amalgamation of stitched flesh.\n\nDrops:\n2-4 Essence of Regret (33%%)\nBone fragment (1-5)\n%d-%dxp" % [Level, Health, Damage, Defense, Defense_pen, xp_range[0], xp_range[1]]

func set_pos(pos):
	position = pos

func move(animation):
	patchworked_animation = animation

	animation.speed_scale = Speed * 0.5
	if self.is_on_floor():
		animation.play("walk")
	else:
		animation.play("idle")

	if animation.frame >= 4 and animation.frame <= 5:
		if self.is_on_floor(): # only move the skeleton x position if on ground
			self.position.x += Speed * direction
	face_player(animation)

	set_direction(self, player)

func throw_bone():
	var projectile = bone.instantiate()
	var proj_position = self.position + Vector2(self.direction * 6, -100)
	var proj_speed = 10 + abs(self.position.x - player.position.x) * 0.005
	var proj_lifetime = 90
	
	projectile.init(proj_position, proj_speed, self.direction, proj_lifetime)
	projectile.set_damage(Damage)
	get_tree().current_scene.get_node("Projectiles").add_child(projectile)

func on_death():
	if death_rewards == 1:
		player.gain_xp(randi_range(xp_range[0], xp_range[1]))
		check_class_misc()
		player.add_item("Bone Fragment", randi_range(1, 5))
		player.add_item("Essence of Regret", randi_range(2, 4), Color.CORAL)
	death_rewards = 0
	queue_free()

func set_level_stats():
	# Reminder to self:
	# Level is display level while level is used functionally
	var level = Level - 1
	
	if check_stats_unchanged():
		xp_range = [15, 18]
		Health = 900 + (level * 150)
		Max_Health = 900 + (level * 150)
		Defense = 3
		Speed = 2
		Damage = 30 + (level * 3)

	Name = "Patchworked"
	update_hp_bar()
	
	set_description()

	update_display_name(Name)
	$EnemyStatsList.set_offset(stats_offset)
	$EnemyStatsList.set_size(2.75)
	$EnemyStatsList.set_text(description)

## dto is damage text offset
func set_dto():
	damage_text_offset = Vector2(-80, -250)

func _physics_process(_delta: float) -> void:
	
	if attackt >= 0 and attackt <= 300:
		if stunnedf == 0:
			if attackt > 150:
				move($PatchworkedSprite)
			else:
				patchworked_animation.play("idle")
			attackt += 1
		else:
			patchworked_animation.play("idle")
			patchworked_animation.pause()
			stunnedf -= 1
		
	elif attackt >= 300 and attackt <= 380:
		if attackt == 315:
			face_player(patchworked_animation)
			$PatchworkedSprite.play("attack")
		
		if attackt == 365:
			throw_bone()
	
		attackt += 1
	if attackt >= 380:
		attackt = 0
	
	take_all_status_effects()
	
	check_phase()
	spawn_frames()
	friction()
	vert_velocities()
	move_and_slide()
	
	if mouse_over:
		update_description()

func take_stun(stun_time):
	var reduced_stuntime = int(stun_time * 0.75)
	
	if shock_stacks == 0 or stunnedf == 0: 
		stunnedf = reduced_stuntime
	else:
		stunnedf += int(reduced_stuntime * (shock_stacks/100))

func take_knockback(kb, dir):
	self.velocity.x += kb * dir * 75 # 100 cuz kb too weak otherwise (want to use lower values)

func take_knockbackY(kb):
	if self.velocity.y == 15 and kb < 0:
		self.velocity.y += kb * 37.5 # during stunned, this affects the enemy a lot less
	else:
		self.velocity.y += kb * 75 # 100 cuz kb too weak otherwise (want to use lower values)

func take_shock():
	pass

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

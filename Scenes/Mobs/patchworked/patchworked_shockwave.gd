extends Area2D

var size = 1
var proj_speed = Vector2(0,0)
var direction = -1
var proj_life_time = 15
var damage = 0
var defense_pen = 0
var hitnum = 1

var velocity_vector

func set_pos(pos):
	position = pos

func set_speed(speed):
	proj_speed = speed

func set_direction(dir):
	direction = dir
	if dir == -1:
		$AnimatedSprite2D.flip_h = true

func set_size(sz):
	size = sz

func set_damage(value):
	damage = value

func set_defense_pen(value):
	defense_pen = value

func _ready() -> void:
	scale = Vector2(size, size)

func _physics_process(_delta: float) -> void:
	proj_life_time -= 1
	if proj_life_time <= 0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	var collider = body

	if collider.is_in_group("player") and collider.is_in_group("attackable") and hitnum == 1:
		
		var dmg_multi
		
		if $AnimatedSprite2D.frame < 3:
			dmg_multi = 2
		else:
			dmg_multi = 1
		
		collider.take_damage(damage * dmg_multi, defense_pen)
		
		if collider.position.x > position.x:
			direction = 1
		else:
			direction = -1
		
		collider.take_knockback(15, direction)
		collider.take_stun(45)
		hitnum = 0

func _on_animated_sprite_2d_frame_changed() -> void:
	if $AnimatedSprite2D.frame == 3:
		$CollisionShape2D.disabled = true
		$CollisionShape2D2.disabled = false
		$CollisionShape2D3.disabled = false

extends Area2D

var size = 1
var speed = 10
var direction 
var proj_life_time = 300
var damage = 15
var defense_pen = 0

var speed_multi = 1
var velocity_y = -15
var velocity_vector = Vector2(30, 0)
var stun_time = 45
var hitnum = 1
var oneshot = 1
## position
func set_direction(dir) -> void:
	direction = dir
	
	if dir == -1:
		$AnimatedSprite2D.flip_h = true

func set_pos(pos):
	position = pos

func set_damage(value):
	damage = value

func set_velocity_y(val):
	velocity_y = val

func set_speed(val):
	speed = val

func set_defense_pen(value):
	defense_pen = value

func _ready() -> void:
	self.scale.x = size
	self.scale.y = size

func _physics_process(_delta: float) -> void:
	proj_life_time -= 1
	velocity_vector = Vector2(direction * speed, velocity_y)
	
	if oneshot == 1:
		rotation += 0.2
		position += velocity_vector
		velocity_y += 0.4
	else:
		rotation = 0
		if $Area2D/AnimatedSprite2D.frame > 5:
			hitnum = 0
	
	if proj_life_time <= 0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	var collider = body
	if (collider.is_in_group("player") and collider.is_in_group("attackable")) or collider.is_in_group("ground"):
		$Area2D.monitoring = true
		$Area2D/AnimatedSprite2D.play()
		$AnimatedSprite2D.visible = false
		oneshot = 0
		proj_life_time = 45

func _on_area_2d_body_entered(body: Node2D) -> void:
	var collider = body
	if collider.is_in_group("player") and collider.is_in_group("attackable") and hitnum != 0:
		collider.take_damage(damage, defense_pen)
		
		if collider.position.x > position.x:
			direction = 1
		else:
			direction = -1
		
		collider.take_knockback(14, direction)
		collider.take_stun(stun_time)
		hitnum = 0

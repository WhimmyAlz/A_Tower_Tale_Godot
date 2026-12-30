extends Node2D

var preload_portal = preload("res://Scenes/Settings/Portal/Portal.tscn")
var merchant_preload = preload("res://Scenes/Bosses/Merchant/merchant.tscn")

var portal_limiter = 1

var change_floort = 0

func set_random_tiles():
	var list_of_tile_ids = [6, 7, 8, 9, 10]
	
	for i in range(30):
		var random_tile = list_of_tile_ids[randi_range(0, len(list_of_tile_ids)-1)]
		$Enviroment/Walls_and_sprites/Tower_Sprite.set_cell(Vector2(0,-i), random_tile, Vector2i(0, 0))

func reset_portal_limiter():
	portal_limiter = 1

func bg_change_anim():
	$Enviroment/Background.position.y = (Global.floors * 1890) - (1890 * 0.05 * change_floort)
	$Enviroment/Walls_and_sprites/Tower_Sprite.position.y = (-2860.0 + (Global.floors * 1890)) - (1890 * 0.05 * change_floort)

func bg_add_y_pos():
	#$Enviroment/Background.position.y = Global.floors * 1890
	#$Enviroment/Walls_and_sprites/Tower_Sprite.position.y = -2860.0 + (Global.floors * 1890)
	change_floort = 20

func add_enemy(emy):
	$Enemies.add_child(emy)

func spawn_merchant():
	var merchant = merchant_preload.instantiate()
	merchant.set_pos(Vector2(-700, 670))
	merchant.Level = Global.floors
	add_enemy(merchant)

func spawn_portal():
	var portal = preload_portal.instantiate()
	portal.set_pos(Vector2(-85, 606))
	self.get_node("Enviroment").add_child(portal)

func _ready() -> void:
	set_random_tiles()

func _physics_process(_delta: float) -> void:
	if change_floort > 0:
		change_floort -= 1
		bg_change_anim()
		
	if $Enemies.get_child_count() == 0 and portal_limiter == 1:
		spawn_portal()
		spawn_merchant()
		
		if not Global.trait_Inventory.is_empty():
			var aura_farmer = preload("res://Scenes/Others/Aura Farmer/Aura_farmer.tscn").instantiate()
			aura_farmer.set_pos(Vector2(750, 0))
			get_tree().current_scene.get_node("Misc").add_child(aura_farmer)
		portal_limiter = 0

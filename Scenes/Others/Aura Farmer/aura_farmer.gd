extends CharacterBody2D

var entered
@onready var player = get_tree().current_scene.get_node("Player").get_child(0)

var action_id = ""

func set_pos(val):
	position = val

func getName():
	return("Aura Farmer")

func _ready() -> void:
	velocity.y = 200
	$Dialogue.set_parent(self)

func _physics_process(_delta: float) -> void:
	
	if entered and Input.is_action_just_pressed("interact"):
		if $Dialogue.visible:
			$Dialogue.visible = false
			player.get_parent().hide_attack_UI()
		else:
			$Dialogue.visible = true
			player.get_parent().hide_attack_UI(false)
		action_id = ""
		for i in range($Dialogue/FlowContainer.get_child_count()):
			$Dialogue/FlowContainer.get_child(i).queue_free()
		$Dialogue/FlowContainer.visible = false
		$Dialogue.update_texts("...", ["YO PLS HELP!!", "Who is u lil bro?", "ur helmet looks uncomfortable."])
	
	velocity.y += 25
	move_and_slide()

func action(val):
	if val == 1:
		if action_id == "":
			$Dialogue.update_texts("Trait help huh?", ["yea"])
			action_id = "trait help"
		elif action_id == "trait help":
			$Dialogue.update_texts("", ["Nevermind..."])
			action_id = "trait helping"
			$Dialogue/FlowContainer.visible = true
			var buttonNone = preload("res://Scenes/Others/Aura Farmer/trait_button.tscn").instantiate()
			buttonNone.set_button_text("None")
			$Dialogue/FlowContainer.add_child(buttonNone)
			for i in range(len(Global.trait_Inventory)):
				if Global.trait_Inventory.keys()[i] != Global.player_trait:
					var button = preload("res://Scenes/Others/Aura Farmer/trait_button.tscn").instantiate()
					button.set_button_text(Global.trait_Inventory.keys()[i])
					$Dialogue/FlowContainer.add_child(button)
		elif action_id == "damn.." or action_id == "..." or action_id == "trait helping":
			_on_area_2d_body_exited(player)
			$EToInteract.visible = true
			entered = true
	elif val == 2:
		if action_id == "":
			$Dialogue.update_texts("You got the right to say that?", ["damn.. my bad."])
			action_id = "damn.."
	elif val == 3:
		if action_id == "":
			$Dialogue.update_texts("YOU look uncomfortable.\n                                                                     \nBut yeah, it's a few sizes too big", ["..."])
			action_id = "..."

func _on_area_2d_body_entered(body: Node2D) -> void:
	var collider = body
	if collider.is_in_group("player"):
		entered = true
		$EToInteract.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	var collider = body
	if collider.is_in_group("player"):
		entered = false
		$EToInteract.visible = false
		$Dialogue.visible = false

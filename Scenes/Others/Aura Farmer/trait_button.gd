extends Button

@onready var player = get_tree().current_scene.get_node("Player").get_child(0)

func set_button_text(val):
	text = val

func _on_pressed() -> void:
	player.get_parent().change_trait(text)
	if text != "None":
		player.remove_trait(text)
	get_parent().get_parent()._on_button_1_pressed()

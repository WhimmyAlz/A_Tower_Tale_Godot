extends Control

var parent

func set_parent(prt):
	parent = prt

func update_sizing():
	$HBoxContainer/Button1/button1text.size = $HBoxContainer/Button1.size - Vector2(30, 20)
	$HBoxContainer/Button2/button2text.size = $HBoxContainer/Button2.size - Vector2(30, 20)
	$HBoxContainer/Button3/button3text.size = $HBoxContainer/Button3.size - Vector2(30, 20)

func update_texts(main, buttons):
	$Main_dialogue/mainText.text = main
	$Main_dialogue/mainText.visible_characters = 0
	
	$HBoxContainer/Button1/button1text.text = buttons[0]
	
	$HBoxContainer/Button1.visible = false
	$HBoxContainer/Button2.visible = false
	$HBoxContainer/Button3.visible = false
	
	
	if len(buttons) < 2:
		$HBoxContainer/Button2/button2text.text = ""
	else:
		$HBoxContainer/Button2/button2text.text = buttons[1]
	
	if len(buttons) < 3:
		$HBoxContainer/Button3/button3text.text = ""
	else:
		$HBoxContainer/Button3/button3text.text = buttons[2]

func show_buttons():
	$HBoxContainer/Button1.visible = true
	
	if $HBoxContainer/Button2/button2text.text != "":
		$HBoxContainer/Button2.visible = true
	
	if $HBoxContainer/Button3/button3text.text != "":
		$HBoxContainer/Button3.visible = true


func _ready() -> void:
	$Main_dialogue/name.text = "[b]%s" % get_parent().getName()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	global_position = Vector2(-1000, -50)
	
	if $Main_dialogue/mainText.visible_characters < len($Main_dialogue/mainText.text):
		$Main_dialogue/mainText.visible_characters += 1
	else:
		show_buttons()
		update_sizing()

func _on_button_1_pressed() -> void:
	if parent.has_method("action"):
		parent.action(1)


func _on_button_2_pressed() -> void:
	if parent.has_method("action"):
		parent.action(2)


func _on_button_3_pressed() -> void:
	if parent.has_method("action"):
		parent.action(3)

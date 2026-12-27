extends Node2D

var console_text
var command_lib = {"stats" : 0, "setHealth" : 1, "setStamina" : 1, "spawn" : 2, "help" : 0, "fetchMobs" : 0, "kill" : 1, "mass" : 2, "keep" : 0, "addItem" : 1, "class" : 1, "list" : 1, "setXp" : 1, "change" : 2,
"trait" : 1, } # has a command name then amount of arguments
var track_increment = 0
var auto_close = true
var keep_ = false
var keep_delay = 1

var change_saves = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

@onready var player = get_parent().get_parent().get_child(0)

## Fast track through commands
func fast_track():
	var command_list = command_lib.keys()
	
	if Input.is_action_just_pressed("Console_up") or Input.is_action_just_pressed("Console_down"):
		if $LineEdit.text == "":
			$LineEdit.text = " "
		if $LineEdit.text.substr(1, len($LineEdit.text)-2) not in command_lib:
			$LineEdit.text = "/" + command_list[0] + " "
			track_increment = 0
	
		elif Input.is_action_just_pressed("Console_up") and track_increment < len(command_list)-1:
			track_increment += 1
			$LineEdit.text = "/" + command_list[track_increment] + " "
		elif Input.is_action_just_pressed("Console_down") and track_increment > 0:
			track_increment -= 1
			$LineEdit.text = "/" + command_list[track_increment] + " "
		$LineEdit.caret_column = len($LineEdit.text)

## Closes and clears the console
func close():
	if not keep_:
		$LineEdit.clear()
	$".".hide()

## Clears but doesn't close the console
func nc_clear():
	auto_close = false
	if not keep_:
		$LineEdit.clear()
	$LineEdit.edit()

## Opens and begins editing the console
func open():
	keep_delay = 1
	$".".show()
	$LineEdit.edit()

## Toggles the console's open and clsoed state based on current state
func console_toggle():
	if Input.is_action_just_pressed("Console"):
		if $".".visible:

			if len($LineEdit.text) == 0:
				close()
		elif Input.is_action_pressed("shift"):
			open()

## When console message is sent, logs the message, checks for command and if command is valid, then call the command usage function
func console_return_and_collect():
	if Input.is_action_just_pressed("Console") and len($LineEdit.text) > 0:
		console_text = $LineEdit.text
		log_text(console_text)
		
		if console_text[0] == "/":
			var command = find_and_return()
			var return_val
			if command != null:
				
				# if command_usage is successful, return true, else false
				return_val = command_usage(command)
				if return_val and auto_close:
					close()
				else:
					$LineEdit.edit()
		else:
			$LineEdit.clear()
			$LineEdit.edit()

## Searches to see if command is valid and returns the command and it's arguments if it is
func find_and_return():
	var full_command = console_text.substr(1) # removes "/" of command

	# removes an extra space if there is one
	# Note: only removes one extra space
	if len(full_command) > 0:
		if full_command[len(full_command)-1] == " ":
			full_command = full_command.substr(0, len(full_command)-1)

	var split_command = full_command.split(" ") # splits command by spaces
	var command = split_command[0]

	if command in command_lib:
		return(full_command.split(" ")) # returns command and args in list form. [command, arguments]

	log_text("Error: Command not found\n")
	$LineEdit.edit()
	return(null)

## logs the text into the console
func log_text(txt):
	$Console_log.text += "\n" + str(txt)

## Contains many commands that are ran based on whichever argument was provided
func command_usage(txt):
	var command = txt
	if command[0] == "stats":
		return(stats(command))
	elif command[0] == "setHealth":
		return(set_health(command))
	elif command[0] == "setStamina":
		return(set_stamina(command))
	elif command[0] == "spawn":
		return(spawn(command))
	elif command[0] == "help":
		return(help(command))
	elif command[0] == "fetchMobs":
		return(fetch_mobs(command))
	elif command[0] == "kill":
		return(kill_mobs(command))
	elif command[0] == "mass":
		return(mass(command))
	elif command[0] == "keep":
		return(keep(command))
	elif command[0] == "addItem":
		return(add_item(command))
	elif command[0] == "class":
		return(Cclass(command))
	elif command[0] == "list":
		return(list(command))
	elif command[0] == "setXp":
		return(set_xp(command))
	elif command[0] == "change":
		return(change(command))
	elif command[0] == "trait":
		return(set_trait(command))

## returns true or false based on correct amounts of arguments
func arg_check(commands, args, log_statement=true):
	if len(commands)-1 == args:
		return(true)
	elif log_statement:
		log_text("Error: Bad argument amount. Requires ({args}) Argument.\n".format({"args" : args}))
		return(false)
	else:
		return(false)

## Displays some basic game stats
func stats(command):
	var correct_args = arg_check(command, 0)
	nc_clear()
	
	if correct_args:
		log_text("FPS: {fps}".format({"fps" : Engine.get_frames_per_second()}))
		return(true)
	else:
		return(false)

## Sets the health of the player
func set_health(command):
	var correct_args = arg_check(command, 1)
	auto_close = true

	if correct_args:
		var valid = command[1].is_valid_float()
		if float(command[1]) <= 0.0 or not valid:
			log_text("Error: Bad argument type. Requires (Positive int/float: amount) Argument.")
			return(false)
		else:
			Global.health = int(command[1])
			$"../Prog_Bars".Update_HP()
			return(true)
	else:
		return(false)

## Sets the health of the player
func set_stamina(command):
	var correct_args = arg_check(command, 1)
	auto_close = true

	if correct_args:
		var valid = command[1].is_valid_float()
		if float(command[1]) <= 0.0 or not valid:
			log_text("Error: Bad argument type. Requires (Positive int/float: amount) Argument.")
			return(false)
		else:
			Global.stamina = int(command[1])
			$"../Prog_Bars".Update_STAM()
			return(true)
	else:
		return(false)

## Spawns an enemy
func spawn(command):
	var correct_args = arg_check(command, 2)
	auto_close = true

	var skelebone = preload("res://Scenes/Mobs/Skelebone/skelebone.tscn")
	var nerd = preload("res://Scenes/Mobs/Nerd/nerd.tscn")
	var sir_blob = preload("res://Scenes/Bosses/Sir Blob/sir_blob.tscn")
	var merchant = preload("res://Scenes/Bosses/Merchant/merchant.tscn")
	var undead_ranger = preload("res://Scenes/Mobs/Undead_ranger/Undead_ranger.tscn")
	var undead_warrior = preload("res://Scenes/Mobs/undead_warrior/undead_warrior.tscn")
	var chomper = preload("res://Scenes/Mobs/chomper/chomper.tscn")
	var odon = preload("res://Scenes/Bosses/Odon/odon.tscn")
	var nell = preload("res://Scenes/Bosses/Nell/Nell.tscn")
	var gray_bird = preload("res://Scenes/Mobs/gray_bird/gray_bird.tscn")
	var shadow_hand = preload("res://Scenes/Mobs/shadow_hand/Shadow_hand.tscn")
	var mourning_ghoul = preload("res://Scenes/Bosses/Mourning Ghoul/Mourning_ghoul.tscn")
	var patchworked = preload("res://Scenes/Mobs/patchworked/patchworked.tscn")
	var undead_rogue = preload("res://Scenes/Mobs/undead_rogue/undead_rogue.tscn")
	if correct_args:
		var valid = command[2].is_valid_int()
		if int(command[1]) >= 0 and not valid:
			log_text("Error: Bad argument type. Requires (lowercase str:enemy name) and (positive int:enemy level) Argument.")
			return(false)
		else:
			if command[1] == "nerd":
				spawn_enemy(nerd, command[2])
			elif command[1] == "skelebone":
				spawn_enemy(skelebone, command[2])
			elif command[1] == "sir_blob":
				spawn_enemy(sir_blob, command[2])
			elif command[1] == "merchant":
				spawn_enemy(merchant, command[2])
			elif command[1] == "undead_ranger":
				spawn_enemy(undead_ranger, command[2])
			elif command[1] == "undead_warrior":
				spawn_enemy(undead_warrior, command[2])
			elif command[1] == "chomper":
				spawn_enemy(chomper, command[2])
			elif command[1] == "odon":
				spawn_enemy(odon, command[2])
			elif command[1] == "nell":
				spawn_enemy(nell, command[2])
			elif command[1] == "gray_bird":
				spawn_enemy(gray_bird, command[2])
			elif command[1] == "shadow_hand":
				spawn_enemy(shadow_hand, command[2])
			elif command[1] == "mourning_ghoul":
				spawn_enemy(mourning_ghoul, command[2])
			elif command[1] == "patchworked":
				spawn_enemy(patchworked, command[2])
			elif command[1] == "undead_rogue":
				spawn_enemy(undead_rogue, command[2])
			else:
				log_text("Enemy name not found. Use [color=gray]list 3[/color] to get enemy list.")
				return(false)
			return(true)
		
	else:
		return(false)

## shows all commands
func help(command):
	var correct_args = arg_check(command, 0)
	nc_clear()

	if correct_args:
		var formatted_commands = str(command_lib.keys()).replace(",", "\n").substr(1, len(str(command_lib.keys()))-2)
		log_text("\nHere are all the commands:\n%s" % formatted_commands)
		return(true)
	else:
		return(false)

## shows all commands
func keep(command):
	var correct_args = arg_check(command, 0)
	nc_clear()
	if correct_args:
		if keep_:
			log_text("Keep: Inactive")
			keep_ = false
		else:
			log_text("Keep: Active")
			keep_ = true
		return(true)
	else:
		return(false)

## spawns an enemy at (0, 0)
func spawn_enemy(enemy_preload, lvl):
	var enemy = enemy_preload.instantiate()
	enemy.set_pos(Vector2(0, 0))
	enemy.Level = int(lvl)
	get_tree().current_scene.get_node("Enemies").add_child(enemy)

## gathers all mobs in the enemies node and outputs in console
func fetch_mobs(command):
	var correct_args = arg_check(command, 0)
	nc_clear()

	if correct_args:
		var enemy_list = get_tree().current_scene.get_node("Enemies")
		log_text("Here are all the enemies in order:")
		for i in range(enemy_list.get_child_count()):
			log_text("Index %d: %s" % [i, str(enemy_list.get_child(i))])
		return(true)
	else:
		return(false)

## kills mobs in enemies node based on index provided or all mobs if parameter is All
func kill_mobs(command):
	var correct_args = arg_check(command, 1)
	auto_close = true
	
	var enemy_list = get_tree().current_scene.get_node("Enemies")
	var valid = false

	if correct_args:
		if command[1].is_valid_int():
			if enemy_list.get_child_count()-1 >= int(command[1]):
				valid = true
			else:
				valid = false
		elif (command[1] == "All" or command[1] == "."):
			valid = true

		if valid and not (command[1] == "All" or command[1] == "."):
			log_text("Killed %s" % enemy_list.get_child(int(command[1])))
			enemy_list.get_child(int(command[1])).on_death()
			return(true)
		elif valid and (command[1] == "All" or command[1] == "."):
			for i in range(enemy_list.get_child_count()):
				log_text("Killed %s" % enemy_list.get_child(i))
				enemy_list.get_child(i).on_death()
			return(true)
		else:
			log_text("Error: Bad argument type. Requires valid index Argument. Use fetchMobs command for indexes or use All argument.")
			return(false)

## runs the same command x amount of times
func mass(command):
	var correct_args = arg_check(command, 2)
	
	var valid_arg1 = false
	var valid_arg2 = false
	
	if correct_args:
		if command[2].is_valid_int():
			if int(command[2]) > 1:
				valid_arg2 = true
		
		if command[1].begins_with("[") and command[1].ends_with("]"):
			valid_arg1 = true
		
		if valid_arg1 and valid_arg2:
			var cmd = command[1]

			cmd = cmd.trim_prefix("[").trim_suffix("]")
			cmd = cmd.split(",")
			
			for i in range(int(command[2])):
				command_usage(cmd)
			return(true)
		else:
			if not valid_arg1:
				log_text("Argument 1 was incorrect. Requires (list) argument.")
			if not valid_arg2:
				log_text("Argument 2 was incorrect. Requires (int>1) argument")
	else:
		if not correct_args:
			log_text("Error: Bad argument type. Requires (list) argument and (int) argument.\nFormat: /mass [command,arg1,arg2,...] amount.\nReminder: Argument 1 (list) should not contain spaces, use commas to seperate arguments")

			
		return(false)

## adds an item
func add_item(command):
	var correct_args = arg_check(command, 1)
	auto_close = true

	var valid = false
	if command[1].replace("_", " ") in Global.item_colors:
		valid = true

	if correct_args and valid:
		player.add_item(command[1].replace("_", " "))
		log_text("Added %s 1x" % command[1])
		log_text("Inventory: %s" % Global.Inventory)
		return(true)
	else:
		log_text("Error: Bad argument type. Requires (string: valid item) Argument. Use [color=gray]list 1[/color] to get item list.")
		return(false)

## changes player class
func Cclass(command):
	var correct_args = arg_check(command, 1)
	auto_close = true

	if correct_args:
		var valid = false
		if command[1] in Global.class_list:
			valid = true
		if not valid:
			log_text("Error: Bad argument type. Requires (string: valid class) Argument. Use [color=gray]list 2[/color] to get class list.")
			return(false)
		else:
			player.get_parent().change_class(command[1])
			return(true)
	else:
		return(false)

## lists some lists
func list(command):
	var correct_args = arg_check(command, 1)
	nc_clear()
	
	if correct_args:
		if command[1] == "1":
			var formatted_list = "\n[b]Items List[/b]"
			for i in range(len(Global.item_colors.keys())):
				formatted_list += "\n%s" % Global.item_colors.keys()[i].replace(" ", "_")
			log_text(str(formatted_list))
		elif command[1] == "2":
			var formatted_list = "\n[b]Class List[/b]"
			for i in range(len(Global.class_list)):
				formatted_list += "\n%s" % Global.class_list[i]
			log_text(str(formatted_list))
		elif command[1] == "3":
			var formatted_list = "\n[b]Enemies List[/b]"
			for i in range(len(Global.enemies_list)):
				formatted_list += "\n%s" % Global.enemies_list[i]
			log_text(str(formatted_list))
		elif command[1] == "4":
			var formatted_list = "\n[b]Traits List[/b]"
			for i in range(len(Global.trait_list)):
				formatted_list += "\n%s" % Global.trait_list[i].replace(" ", "_")
			log_text(str(formatted_list))
		else:
			log_text("Invalid list, input list command without arguments to see list arguments.")
		return(true)
	elif arg_check(command, 0, false):
		log_text("Usage: Find lists.\nArgument Usage:\n1 - Items\n2 - Classes\n3 - Enemies\n4 - Traits")
		return(false)
	else:
		log_text("Error: Bad argument amount. Requires (Int: list ID) argument.")
		return(false)

## Sets the health of the player
func set_xp(command):
	var correct_args = arg_check(command, 1)
	auto_close = true

	if correct_args:
		var valid = command[1].is_valid_int()
		if not valid:
			log_text("Error: Bad argument type. Requires (Positive int: amount) Argument.")
			return(false)
		else:
			Global.player_XP = int(command[1])
			return(true)
	else:
		return(false)

## changes something
func change(command):
	var correct_args = arg_check(command, 2)
	auto_close = true
	
	log_text("[color=red]WARNING!! USING THIS COMMAND MAY CAUSE BUGS. USE WITH CAUTION.[/color]")
	var change_inputs = ["power", "crit_rate", "crit_damage", "str", "dex", "int", "agi", "def", "dpen", "regen", "sregen", "jumps", "reset 0"]
	
	if correct_args:
		var valid = command[2].is_valid_int()
		
		if not valid:
			log_text("Error: Bad argument type. Requires (Str: change input, Int: amount) arguments.")
			return(false)
		else:
			if command[1] == "power":
				change_saves[0] = int(command[2]) - (Global.power - Global.bonus_power)
				Global.bonus_power = int(command[2]) - (Global.power - Global.bonus_power)
				log_text("Power set to %s" % command[2])

			elif command[1] == "crit_rate":
				change_saves[1] = int(command[2]) - (Global.crit_chance - Global.crit_chance_adds)
				Global.crit_chance_adds = int(command[2]) - (Global.crit_chance - Global.crit_chance_adds)
				log_text("Crit rate set to %s" % command[2])

			elif command[1] == "crit_damage":
				change_saves[2] = float(command[2])/100 - (Global.crit_damage - Global.crit_damage_adds) 
				Global.crit_damage_adds = float(command[2])/100 - (Global.crit_damage - Global.crit_damage_adds) 
				log_text("Crit damage set to %s" % command[2])

			elif command[1] == "str":
				change_saves[3] = int(command[2]) - (Global.strength - Global.bonus_strength)
				Global.bonus_strength = int(command[2]) - (Global.strength - Global.bonus_strength)
				log_text("Str set to %s" % command[2])

			elif command[1] == "dex":
				change_saves[4] = int(command[2]) - (Global.dexterity - Global.bonus_dexterity)
				Global.bonus_dexterity = int(command[2]) - (Global.dexterity - Global.bonus_dexterity)
				log_text("Dex set to %s" % command[2])

			elif command[1] == "int":
				change_saves[5] = int(command[2]) - (Global.intellect - Global.bonus_intellect)
				Global.bonus_intellect = int(command[2]) - (Global.intellect - Global.bonus_intellect)
				log_text("Int set to %s" % command[2])

			elif command[1] == "agi":
				change_saves[6] = int(command[2]) - (Global.agility - Global.bonus_agility)
				Global.bonus_agility = int(command[2]) - (Global.agility - Global.bonus_agility)
				log_text("Int set to %s" % command[2])

			elif command[1] == "def":
				change_saves[7] = int(command[2]) - (Global.defense - Global.bonus_defense)
				Global.bonus_defense = int(command[2]) - (Global.defense - Global.bonus_defense)
				log_text("Defenese set to %s" % command[2])

			elif command[1] == "dpen":
				change_saves[8] = int(command[2]) - (Global.defense_penetration - Global.defense_penetration_adds)
				Global.defense_penetration_adds = int(command[2]) - (Global.defense_penetration - Global.defense_penetration_adds)
				log_text("Defenese Penetration set to %s" % command[2])

			elif command[1] == "regen":
				change_saves[9] = int(command[2]) - (Global.health_regen_value - Global.bonus_health_regen)
				Global.bonus_health_regen = int(command[2]) - (Global.health_regen_value - Global.bonus_health_regen)
				log_text("Health Regen set to %s%%" % command[2])

			elif command[1] == "sregen":
				change_saves[10] = Global.stamina_regen_multi - 1
				Global.stamina_regen_multi = int(command[2])
				log_text("Stamina Regen multi set to %s" % command[2])

			elif command[1] == "jumps":
				change_saves[11] = int(command[2]) - (Global.max_jumps - Global.jump_adds)
				Global.jump_adds = int(command[2]) - (Global.max_jumps - Global.jump_adds)
				log_text("Max jumps set to %s" % command[2])

			elif command[1] == "reset" and command[2] == "0":
				Global.bonus_power -= change_saves[0]
				Global.crit_chance_adds -= change_saves[1]
				Global.crit_damage_adds -= change_saves[2]
				Global.bonus_strength -= change_saves[3]
				Global.bonus_dexterity -= change_saves[4]
				Global.bonus_intellect -= change_saves[5]
				Global.bonus_agility -= change_saves[6]
				Global.bonus_defense -= change_saves[7]
				Global.defense_penetration_adds -= change_saves[8]
				Global.bonus_health_regen -= change_saves[9]
				Global.stamina_regen_multi -= change_saves[10]
				Global.jump_adds -= change_saves[11]
				change_saves = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

			else:
				log_text("input for change not found. Enter no arguments for help.")
			return(true)
	elif arg_check(command, 0, false):
		log_text("Error: Requires (Str: change input, Int: amount) arguments.\nChange inputs: %s" % str(change_inputs))
		return(false)
	else:
		log_text("Error: Bad argument type. Requires (Str: change input, Int: amount) arguments.")
		return(false)

## sets trait
func set_trait(command):
	var correct_args = arg_check(command, 1)
	auto_close = true
	
	var formatted_list = []
	
	for i in range(len(Global.trait_list)):
		formatted_list.append(Global.trait_list[i].replace(" ", "_"))
	
	if correct_args:
		var valid = false
		if command[1] in formatted_list:
			valid = true
		if not valid:
			log_text("Error: Bad argument type. Requires (string: valid trait) Argument. Use [color=gray]list 4[/color] to get trait list.")
			return(false)
		else:
			player.get_parent().change_trait(command[1].replace("_", " "))
			return(true)
	else:
		return(false)

func _ready() -> void:
	$Console_log.scroll_following = true

func _physics_process(_delta: float) -> void:
	if visible == true and Global.stun_time < 2:
		get_parent().get_parent().get_node("PlayerBody").take_stun(2)
	console_toggle()
	if keep_delay == 0:
		console_return_and_collect()
	keep_delay = 0
	fast_track()

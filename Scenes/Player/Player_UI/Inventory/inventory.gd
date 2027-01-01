extends Node2D

# Needed stats: Level, xp, Health, Stamina, Power, Crit Rate, Crit Damage, STR, AGI, INT, DEF, DPEN, HP Regen, STAM Regen, Jumps
@onready var stats_label = $stastList/stats
@onready var player = $"../.."

func update_stats():
	var regen_amount_percentage = (player.get_child(0).get_regen_amount() * 100)/Global.max_health
	var Misc
	if Global.player_class == "reaper":
		Misc = "Souls: %d" % Global.Souls
	else:
		Misc = ""
	
	# displayed texts
	var listed_stats = [
	"[b]Floor %s[/b]\n" % Global.floors,
	"Exp %d\n\n" % Global.player_XP,
	"Health: %d/%d\n" % [Global.health, Global.max_health],
	"Stamina: %d/%d\n\n" % [Global.stamina, Global.max_stamina],
	"Crit Rate: %.1f%%\n" % Global.crit_chance,
	"Crit Damage: %.1f%%\n\n" % (Global.crit_damage * 100),
	"Power: %d\n" % Global.power,
	"Strength: %d\n" % Global.strength,
	"Dexterity: %d\n" % Global.dexterity,
	"Intellect: %d\n" % Global.intellect,
	"Agility: %d\n\n" % Global.agility,
	"Defense: %d\n" % Global.defense,
	"Defense penetration: %d\n\n" % Global.defense_penetration,
	"Health regen: %0.01f%%/%0.01f%%\n" % [regen_amount_percentage, Global.health_regen_value],
	"Stamina regen: %.01fx\n\n" % (1 + Global.stamina_regen_multi),
	"Player weight: %d\n" % Global.player_weight,
	"Max jumps: %d\n\n" % Global.max_jumps,
	"%s" % Misc
	]
	
	stats_label.text = listed_stats[0]
	for i in range(1, len(listed_stats)):
		stats_label.text += listed_stats[i]

func toggle_inventory():
	if self.visible:
		self.visible = false
	else:
		self.visible = true
		$stastList/statsListSprite.play("start")

func update_item_inventory():
	$ItemInventory/item_inventory.text = "[b]- Items -\n\n"
	for i in range(len(Global.Inventory.keys())):
		var current_item = Global.Inventory.keys()[i]
		var item_amount = Global.Inventory[current_item]
		var item_color = "white"
		if current_item in Global.item_colors:
			item_color = Global.item_colors[current_item]
		if item_color == "black":
			$ItemInventory/item_inventory.text += "[color=black][outline_size=10][outline_color=white]%s (%d)[/outline_color][/outline_size][/color]\n" % [current_item, item_amount]
		else:
			$ItemInventory/item_inventory.text += "[color=%s]%s (%d)[/color]\n" % [item_color, current_item, item_amount]

func update_trait_description():
	var description = "[b]Trait - %s[/b]\n" % Global.player_trait
	if Global.player_trait == "None":
		description += "Lol you ain't got nothing.\n\nPerks: non-summoned enemies have a 2% chance to drop a trait stick. (cuz I felt bad)."
	elif Global.player_trait == "Get up!":
		description += "\"You can't keep me down!\" - You [font_size=12](Probably)[/font_size]\n\nPerks: Your stun time cannot go beyond 0.5s."
	elif Global.player_trait == "Regenerator":
		description += "...\n\nPerks:\n+15% flat health regen"
	elif Global.player_trait == "Gambler's Fallacy":
		description += "LET IT RIDE.\n\nPerks: Increases your crit chance by 1% each time you use 20 stamina. Resets on crit."
	elif Global.player_trait == "Arrogance":
		description += "...\n\nPerks:\n+15 power\n-5 defense\n-50% stun time"
	elif Global.player_trait == "Fatigue Maxxing":
		description += "max max max max max\n\nPerks: +2 power for 7s each time you spend 50 stamina. Maxes out at 15 stacks."
	elif Global.player_trait == "Glass Tank":
		description += "...\n\nPerks: +5 max health for every defense point below 20"
	elif Global.player_trait == "Sturdy Body":
		description += "...\n\nPerks:\n+8 power\n+4 defense\n+25 max health\n-4 agility"
	elif Global.player_trait == "Smart Mind":
		description += "...\n\nPerks:\n+12 intelelct\n+4 defense penetration\n+4 crit chance"
	$Trait/Trait_label.text = description

func _ready() -> void:
	update_stats()

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("inventory"):
		toggle_inventory()
	
	if visible:
		update_stats()

func _on_stats_list_sprite_animation_finished() -> void:
	if $stastList/statsListSprite.animation == "start":
		$stastList/statsListSprite.play("loop")

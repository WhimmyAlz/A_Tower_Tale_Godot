extends Node

var cursor_normal = preload("res://Global/cursor/cursor2/cursor1.png")
var cursor_pressed = preload("res://Global/cursor/cursor2/cursor2.png")
var gore = null
var mobile_controls = false
var difficulty = "normal"

var player

signal variable_changed(variable, val)

var floors := 0

var instant_chat = false
var death_position
# Notes: Abyssal/chaos cult revolves around the occult/abyss/ energy

var player_class := "brawler"
var class_list = ["brawler", "needle", "reaper", "paladin", "shadow", "deadeye", "lightning"]

var player_trait := "None"
var trait_list = ["None", "Get up!", "Regenerator", "Gambler's Fallacy", "Arrogance", "Fatigue Maxxing", "Glass Tank", "Sturdy Body", "Smart Mind"]
var non_conditional_traits = ["Get up!", "Regenerator", "Gambler's Fallacy", "Arrogance", "Fatigue Maxxing", "Glass Tank", "Sturdy Body", "Smart Mind"]

var player_XP := 0

var max_jumps := 1
var flight := 0
var jump_power := 1500
var jump_limit := 100

var player_spd = 10
var player_weight := 50
var player_dir := 1

# Combat stats
var strength := 2
var agility := 2
var dexterity := 2
var intellect := 2

var bonus_strength := 0
var bonus_agility := 0
var bonus_dexterity := 0
var bonus_intellect := 0

var power := 0 # damage % is based on this
var defense := 0: # reduces damage by 1 (min 1)
	set(val):
		defense = val
		variable_changed.emit("defense", val)

var defense_penetration := 0 # ignores X amount of defense
var max_stamina := 1.0
var stamina := 1.0
var max_health := 100.0:
	set(val):
		max_health = val
		variable_changed.emit("max_health", val)

var health := 100.0:
	set(val):
		health = val
		variable_changed.emit("health", val)

var max_health_adds := 0
var health_regen_value := 15.0 # % of max health healed naturally per floor
var crit_chance := 0.0 # chance to land crit
var crit_chance_adds := 0.0
var crit_damage := 1.25 # damage multi from crits
var crit_damage_adds := 0.0 # damage multi from crits

var player_attacks = 1
var ultimate_attack = 0

# cooldowns
var attack1t := 0
var attack2t := 0
var attack3t := 0
var attack4t := 0
var attack5t := 0
var ultimatet := 0

var attack1_max_t
var attack2_max_t
var attack3_max_t
var attack4_max_t
var attack5_max_t
var ultimate_max_t

var ultimate_charge := 0

# Buffs
var speed_multi : float = 0
var jump_multi : float = 0
var jump_adds : int = 0
var bonus_health_regen : float = 0
var stamina_regen_multi : float = 0
var bonus_power : int = 0
var bonus_defense : int = 0
var defense_penetration_adds : int = 0

var has_halo := false

# Misc
# Rarity: common-white, uncommon-coral, rare-lawn_green, super_rare-red, epic-aqua, Mythic-purple, Legendary-Black
var Inventory := {}
var trait_Inventory := {}
static var item_colors := {"Bone Fragment": "white", "Glasses": "coral", "Orange Slime": "lawn_green", "Weapon Parts": "lawn_green", "Shadow Essence": "red", "Essence of Fire": "red", "Soul of Darkness": "black",
"Basement Key": "purple", "Essence of Regret": "coral", "Trait Stick (Get up!)" : "lawn_green", "Trait Stick (Regenerator)" : "lawn_green", "Trait Stick (Gambler's Fallacy)" : "lawn_green", "Trait Stick (Arrogance)" : "lawn_green",
"Trait Stick (Fatigue Maxxing)" : "lawn_green", "Trait Stick (Glass Tank)" : "lawn_green", "Trait Stick (Sturdy Body)" : "lawn_green", "Trait Stick (Smart Mind)" : "lawn_green"}

static var item_IDs = {"Bone Fragment" : 0, "Glasses" : 1, "Orange Slime" : 2, "Weapon Parts" : 3, "Shadow Essence" : 4, "Essence of Fire" : 5, "Soul of Darkness" : 6, "Basement Key" : 7, "Essence of Regret" : 8, "Trait Stick (Get up!)" : 9,
"Trait Stick (Regenerator)" : 10, "Trait Stick (Gambler's Fallacy)" : 11, "Trait Stick (Arrogance)" : 12, "Trait Stick (Fatigue Maxxing)" : 13, "Trait Stick (Glass Tank)" : 14, "Trait Stick (Sturdy Body)" : 15, "Trait Stick (Smart Mind)" : 16
}

var enemies_list = ["nerd", "merchant", "skelebone", "sir blob", "undead ranger", "undead warrior", "chomper", "nell", "odon", "gray bird", "shadow hand", "mourning ghoul", "patchworked", "undead rogue"]

var Gravity := 50
var stun_time := 0
var Souls = 0


func reset_stats():
	floors = 0
	
	player_class = "brawler"
	player_trait = "None"
	player_XP = 0
	
	max_jumps = 1
	flight = 0
	jump_power = 1500
	jump_limit = 100
	
	player_spd = 10
	player_weight = 50
	player_dir = 1
	
	strength = 2
	agility = 2
	dexterity = 2
	intellect = 2
	
	bonus_strength = 0
	bonus_agility = 0
	bonus_dexterity = 0
	bonus_intellect = 0
	
	power = 0
	defense = 0
	defense_penetration = 0
	max_stamina = 1
	stamina = 1
	max_health = 1
	max_health_adds = 0
	health = 1
	health_regen_value = 15
	crit_chance = 0
	crit_chance_adds = 0
	crit_damage = 0
	crit_damage_adds = 0
	
	player_attacks = 1
	ultimate_attack = 0
	
	attack1t = 0
	attack2t = 0
	attack3t = 0
	attack4t = 0
	attack5t = 0
	ultimatet = 0
	
	attack1_max_t = null
	attack2_max_t = null
	attack3_max_t = null
	attack4_max_t = null
	attack5_max_t = null
	ultimate_max_t = null
	
	ultimate_charge = 0
	
	speed_multi = 0
	jump_multi = 0
	jump_adds = 0
	bonus_health_regen = 0
	stamina_regen_multi = 0
	bonus_power = 0
	bonus_defense = 0
	defense_penetration_adds = 0
	
	has_halo = false
	
	Inventory = {}
	trait_Inventory = {}
	Gravity = 50
	stun_time = 0
	Souls = 0

## Sets stats for Brawler [class:0]
func class_stats_brawler():
	flight = 0
	max_jumps = 1 + jump_adds
	jump_power = round(1600 * (1 + jump_multi))
	jump_limit = 100 # must be more than 0

	player_spd = round((0.2 * agility) * (1 + speed_multi))
	player_weight = 25

	power = 18 + bonus_power
	crit_chance = 5 + crit_chance_adds
	crit_damage = 1.25 + crit_damage_adds
	defense = 5 + bonus_defense
	defense_penetration = 0 + defense_penetration_adds

	max_health = 300 + max_health_adds
	max_stamina = 110

	strength = 24 + bonus_strength
	agility = 60 + bonus_agility
	dexterity = 6 + bonus_dexterity
	intellect = 4 + bonus_intellect

## Sets stats for Needle [class:1]
func class_stats_needle():
	flight = 0
	max_jumps = 2 + jump_adds
	jump_power = round(1400 * (1 + jump_multi))
	jump_limit = 1000 # must be more than 0

	player_spd = round((0.2 * agility) * (1 + speed_multi))
	player_weight = 15

	power = 20 + bonus_power
	crit_chance = 18 + crit_chance_adds
	crit_damage = 1.5 + crit_damage_adds
	defense = 0 + bonus_defense
	defense_penetration = 5 + defense_penetration_adds

	max_health = 210 + max_health_adds
	max_stamina = 180

	strength = 8 + bonus_strength
	agility = 75 + bonus_agility
	dexterity = 30 + bonus_dexterity
	intellect = 6 + bonus_intellect

## Sets stats for Reaper [class:2]
func class_stats_reaper():
	flight = 0
	max_jumps = 1 + jump_adds
	jump_power = round(1500 * (1 + jump_multi))
	jump_limit = 100 # must be more than 0

	player_spd = round((0.2 * agility) * (1 + speed_multi))
	player_weight = 20

	power = 20 + bonus_power + int(0.5 * Souls)
	crit_chance = 10 + crit_chance_adds
	crit_damage = 1.25 + crit_damage_adds
	defense = 0 + bonus_defense
	defense_penetration = 0 + defense_penetration_adds + int(0.25 * Souls)

	max_health = 250 + max_health_adds
	max_stamina = 250

	strength = 15 + bonus_strength
	agility = 70 + bonus_agility + int(Souls * 0.25)
	dexterity = 25 + bonus_dexterity
	intellect = 25 + bonus_intellect

## Sets stats for Paladin [class:3]
func class_stats_paladin():
	flight = 0
	max_jumps = 1 + jump_adds
	jump_power = round(1300 * (1 + jump_multi))
	jump_limit = 100 # must be more than 0

	player_spd = round((0.2 * agility) * (1 + speed_multi))
	player_weight = 40

	power = 20 + bonus_power
	crit_chance = 2 + crit_chance_adds
	crit_damage = 1.25 + crit_damage_adds
	defense = 10 + bonus_defense
	defense_penetration = 0 + defense_penetration_adds

	max_health = 350 + max_health_adds
	max_stamina = 200

	strength = 20 + bonus_strength
	agility = 45 + bonus_agility
	dexterity = 1 + bonus_dexterity
	intellect = 20 + bonus_intellect

## Sets stats for Shadow [class:4]
func class_stats_shadow():
	flight = 0
	max_jumps = 1 + jump_adds
	jump_power = round(1600 * (1 + jump_multi))
	jump_limit = 1000 # must be more than 0

	player_spd = round((0.2 * agility) * (1 + speed_multi))
	player_weight = 15

	power = 30 + bonus_power
	crit_chance = 10 + crit_chance_adds
	crit_damage = 1.25 + crit_damage_adds
	defense = 1 + bonus_defense
	defense_penetration = 10 + defense_penetration_adds

	max_health = 245 + max_health_adds
	max_stamina = 160


	strength = 10 + bonus_strength
	agility = 75 + bonus_agility
	dexterity = 25 + bonus_dexterity
	intellect = 20 + bonus_intellect

## Sets stats for Deadeye [class:5]
func class_stats_deadeye():
	flight = 0
	max_jumps = 1 + jump_adds
	jump_power = round(1600 * (1 + jump_multi))
	jump_limit = 100 # must be more than 0

	player_spd = round((0.2 * agility) * (1 + speed_multi))
	player_weight = 12

	power = 20 + bonus_power
	crit_chance = 20 + crit_chance_adds
	crit_damage = 1.25 + crit_damage_adds
	defense = 0 + bonus_defense
	defense_penetration = 0 + defense_penetration_adds

	max_health = 220 + max_health_adds
	max_stamina = 150

	strength = 6 + bonus_strength
	agility = 63 + bonus_agility
	dexterity = 26 + bonus_dexterity
	intellect = 8 + bonus_intellect

## Sets stats for Lightning [class:6]
func class_stats_lightning():
	flight = 0
	max_jumps = 1 + jump_adds
	jump_power = round(1500 * (1 + jump_multi))
	jump_limit = 100 # must be more than 0

	player_spd = round((0.2 * agility) * (1 + speed_multi))
	player_weight = 18

	power = 30 + bonus_power
	crit_chance = 8 + crit_chance_adds
	crit_damage = 1.25 + crit_damage_adds
	defense = 0 + bonus_defense
	defense_penetration = 0 + defense_penetration_adds

	max_health = 230 + max_health_adds
	max_stamina = 200


	strength = 8 + bonus_strength
	agility = 80 + bonus_agility
	dexterity = 16 + bonus_dexterity
	intellect = 28 + bonus_intellect

## Sets stats for Draco [class:10]
func class_stats_draco():
	flight = 1
	max_jumps = 12 + (jump_adds * 3)
	jump_power = round(1050 * (1 + jump_multi))
	jump_limit = 350 # must be more than 0

	player_spd = round((0.1 * agility) * (1 + speed_multi))
	player_weight = 30

	power = 35 + bonus_power
	crit_chance = 0 + crit_chance_adds
	crit_damage = 1.25 + crit_damage_adds
	defense = 15
	defense_penetration = 0 + defense_penetration_adds

	max_health = 250 + max_health_adds
	max_stamina = 320

	strength = 4 + bonus_strength
	agility = 70 + bonus_agility
	dexterity = 4 + bonus_dexterity
	intellect = 4 + bonus_intellect

func check_class():
	if player_class == "brawler":
		class_stats_brawler()
	elif player_class == "needle":
		class_stats_needle()
	elif player_class == "reaper":
		class_stats_reaper()
	elif player_class == "paladin":
		class_stats_paladin()
	elif player_class == "shadow":
		class_stats_shadow()
	elif player_class == "deadeye":
		class_stats_deadeye()
	elif player_class == "lightning":
		class_stats_lightning()
	elif player_class == "draco":
		class_stats_draco()
	
	health_regen_value = 15.0 + bonus_health_regen

func cursor():
	if Input.is_action_pressed("left_click"):
		Input.set_custom_mouse_cursor(cursor_pressed, Input.CURSOR_ARROW, Vector2(8, 8))
	if Input.is_action_just_released("left_click"):
		Input.set_custom_mouse_cursor(cursor_normal, Input.CURSOR_ARROW, Vector2(8, 8))


func on_var_changed(variable, _val):
	if variable == "defense":
		if player_trait == "Glass Tank":
			max_health_adds = maxi(0, (20 - defense) * 5)

	if variable == "max_health" or variable == "health":
		if player != null:
			player.update_hp_bar()

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	class_stats_brawler()
	health = max_health
	
	if not variable_changed.is_connected(on_var_changed):
		variable_changed.connect(on_var_changed)

func _physics_process(_delta: float):
	check_class()
	cursor()

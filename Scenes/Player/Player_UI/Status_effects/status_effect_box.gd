extends Control

var status = ""
var status_level = 0
var lifetime := 0
var color = Color.WHITE
var description = ""
var text_size = 48

func set_description():
	if status == "Berserk":
		description = "+10 Strength\n+15 Agility\n+100% Stamina regen\n\nSecond and fourth attacks of the brawler class inflicts fire."
	elif status == "River Styx":
		description = "Creates an area that lets you regen at 4hp/s and creates explosions on random enemies."
	elif status == "Defensive Stance":
		description = "You gain 10 * X amount of defense where X is the status level"
	elif status == "Stunned":
		description = "You are currently a vegetable"
	elif status == "Fire":
		description = "Lose 1/2 fire level amount of health every 1/4 second. Ignores 10 defense."
	elif status == "Shock":
		description = "Stun time can now be added instead of overwritten. Take 1% of stun time for each stack of shock you have. Take 1 damage every 1/6s"
	elif status == "Venom":
		description = "Lose 5 health every 1/3 second. Ignores 25 defense."
	elif status == "Bleeding":
		description = "Lose 1% of max health every 1/2 second. Ignores 1000 defense."
	elif status == "Deathmark":
		description = "Lose 20% of max health if 1000 stacks are reached. Ignores 1000 defense."
	elif status == "Needle Stacks":
		description = "Stacks are consumed to make your attacks stronger. Caps out at 10 stacks."
	elif status == "Retribution":
		description = "Stacks are consumed to give various benefits. Caps out at 200 stacks."
	elif status == "Borrowed Time":
		description = "Quickly heals damage that has been dealt to you while active. The combined damage will be dealt to you at the end of the buff but reduced by the amount of retribution you have."
	elif status == "Iframes":
		description = "Attacks phase through you."
	elif status == "Fatigue Maxxing":
		description = "Gives you 2 power per stack."
	elif status == "Gambler's Fallacy":
		description = "Gives you 1% crit chance per stack."
	$description/RichTextLabel.text = description

func set_status(txt):
	status = txt

func set_status_level(value):
	status_level = value

func get_status():
	return(status)

func set_time(value):
	lifetime = value

func set_text_size(value):
	text_size = value

func update_desc():
	if status_level == 1:
		$RichTextLabel.text = "[b][font_size=%d]%s[/font_size][/b]\n[color=white]%.2fs[/color]" % [text_size, status, float(lifetime)/60]
	elif status_level == int(status_level):
		$RichTextLabel.text = "[b][font_size=%d]%s %.d[/font_size][/b]\n[color=white]%.2fs[/color]" % [text_size, status, int(status_level), float(lifetime)/60]
	else:
		$RichTextLabel.text = "[b][font_size=%d]%s %.1f[/font_size][/b]\n[color=white]%.2fs[/color]" % [text_size, status, status_level, float(lifetime)/60]

func delete():
	queue_free()

func set_color(col):
	color = col
	$RichTextLabel.set("theme_override_colors/default_color", color)

func _process(_delta: float) -> void:
	if lifetime > 0:
		update_desc()
		lifetime -= 1

	if lifetime == 0:
		delete()

func _on_box_area_mouse_entered() -> void:
	set_description()
	$description.visible = true

func _on_box_area_mouse_exited() -> void:
	$description.visible = false

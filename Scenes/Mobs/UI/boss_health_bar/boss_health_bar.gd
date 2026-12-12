extends Control

var parent

func update_value(hp):
	$TextureProgressBar.value = hp

func update_max_value(hp):
	$TextureProgressBar.max_value = hp

func update_name(txt):
	$RichTextLabel.text = "[b]%s[/b]" % txt

func set_title(txt):
	$RichTextLabel2.text = "[b]- %s -[/b]" % txt

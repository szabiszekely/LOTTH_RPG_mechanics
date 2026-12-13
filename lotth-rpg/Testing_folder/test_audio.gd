extends Node2D

@onready var audio_module: AudioModule = $AudioModule

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("1"):
		audio_module._add_sound(self,"action_selected",-6)
	if event.is_action_pressed("2"):
		audio_module._add_sound(self,"shitty_hit",-6)
	if event.is_action_pressed("3"):
		audio_module._add_sound(self,"shitty_hit_2",-6)

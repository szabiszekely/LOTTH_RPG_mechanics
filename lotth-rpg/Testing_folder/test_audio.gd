extends Node2D

@onready var audio_module: AudioModule = $AudioModule
@onready var test_position: Marker2D = $"Test Position"

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("1"):
		audio_module._add_sound(test_position,"action_selected",-6)
	if event.is_action_pressed("2"):
		audio_module._add_sound(test_position,"shitty_hit",-6)
	if event.is_action_pressed("3"):
		audio_module._add_sound(test_position,"shitty_hit_2",-6)

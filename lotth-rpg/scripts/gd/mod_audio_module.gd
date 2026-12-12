extends Node
class_name AudioModule

var GET_AUDIO_NODE: AudioStreamPlayer2D


func _add_sound(source,sound):
	var sfx = load("res://assets/audio/"+sound+".mp3")
	var instance = GET_AUDIO_NODE
	source.add_child(instance)

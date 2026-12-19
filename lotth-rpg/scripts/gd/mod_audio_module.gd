extends Node

class_name AudioModule



var sfx_audio: Array = []



func _ready() -> void:
	sfx_audio = $"Sound Channels".get_children()



func _add_sound(source,sound:String,volume: float = 0.0):
	var instance
	for i:AudioStreamPlayer2D in sfx_audio:
		if i.stream == null:
			#print(i)
			instance = i
			break
			
	var sfx = load("res://assets/audio/sfx_"+sound+".mp3")
	#print(sfx,"\n", instance,"\n", source)
	instance.stream = sfx
	instance.volume_db = volume
	if source is not Node or not Control:
		instance.global_position = source.global_position
	instance.play()
	await instance.finished
	instance.global_position = Vector2(0,0)
	instance.stream = null
	instance.volume_db = 0
	#instance.position = Vector2(0,0)

#

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("1"):
		_add_sound(self,"hit",-10)
	if event.is_action_pressed("2"):
		_add_sound(self,"highlight",-10)

extends Node
class_name AudioModule


func _add_sound(source,sound:String,volume: float):
	var GET_AUDIO_NODE: AudioStreamPlayer2D = AudioStreamPlayer2D.new()
	var sfx = load("res://assets/audio/sfx_"+sound+".mp3")
	var instance = GET_AUDIO_NODE
	#print(sfx,"\n", instance,"\n", source)
	instance.stream = sfx
	instance.volume_db = volume
	source.add_child(instance)
	instance.play()
	await instance.finished
	instance.queue_free()

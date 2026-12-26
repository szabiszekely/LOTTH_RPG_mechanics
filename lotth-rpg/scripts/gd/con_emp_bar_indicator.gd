extends Control
class_name EMP_Bar_system

@warning_ignore("unused_signal")
signal emp_animation_finished

@export var assined_characters: Character_Controller 
#@onready var emp_meter: ColorRect = $EMP_Meter
@onready var emp_meter: ColorRect = $BG/EMP_Meter
@onready var godess_head: Sprite2D = $godess_head
var tween_emp: Tween
# this is similar to the reworked Bar_system
# so tl:dr read that

func _ready() -> void:
	print(assined_characters.Fight_stats.MAX_EMP)
	emp_meter.material.set_shader_parameter("segment_count", assined_characters.Fight_stats.MAX_EMP)
	emp_meter.set_max_value(assined_characters.Fight_stats.MAX_EMP,false)
	if assined_characters.Fight_stats.MAX_EMP <= 5:
		emp_meter.material.set_shader_parameter("segment_gap",-0.59)
	

	emp_meter.set_bar_value(0,false)
	godess_head.frame = 0

func _increase_emp(amount,in_a_row:float):
		
	in_a_row = (in_a_row)/10
	emp_meter.increase_bar_value(amount)
	
	print(in_a_row," ",1+in_a_row)
	SoundManager.play_varied("battle","EMP",1+in_a_row)
	if emp_meter.is_full():
		assined_characters.spareable = true
		godess_head.frame = 1
	

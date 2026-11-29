extends Control

@export var var_Reset_Remembering: Reset_Remembering

@onready var bg_light: TextureRect = $BG_light
@onready var bg: TextureRect = $BG
@onready var Left_siluette: Panel = $ColorRect
@onready var Right_siluette: Panel = $ColorRect2
@onready var stars: Panel = $Stars

@onready var lotth_tittle_screen: TextureRect = $LotthTittleScreen
@onready var Beta: TextureRect = $LotthAlpha
@onready var Press_start: RichTextLabel = $RichTextLabel2
@onready var how_to_move: Sprite2D = $HowToMove
@onready var how_to_cancle: Sprite2D = $HowToCancle
@onready var enter_battle: Button = $"Enter Battle"
@onready var audio: AudioStreamPlayer2D = $audio

@onready var Soul: AnimatedSprite2D = $AnimatedSprite2D

var tween: Tween
var _started = true

func _ready() -> void:
	#Dialogic.signal_event.connect(_on_dialogic_signal)
	var_Reset_Remembering = Data.RESRC_RESET_SAVES
		
	#Dialogic.VAR.set_variable("times_visited",var_Reset_Remembering["Him_type_flags"]["flag0"])
	#Dialogic.VAR.set_variable("remember",var_Reset_Remembering["Him_type_flags"]["flag2"])
	#Dialogic.VAR.set_variable("your_name",var_Reset_Remembering["Him_type_flags"]["playerName"])
	enter_battle.disabled = true
	enter_battle.modulate = Color.TRANSPARENT

	
	_Press_start_animation(1.25)
	lotth_tittle_screen.material.set_shader_parameter("work", true);
	bg_light.modulate = Color.TRANSPARENT
	stars.material.set_shader_parameter("star_brightness",0)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and _started:
		_started = false
		_Press_start_animation(0.1)
		await get_tree().create_timer(0.5).timeout
		if tween:
			tween.kill()
		Press_start.queue_free()
		tween = create_tween().set_parallel(true)
		tween.tween_method(set_strength_value, 0.009, 0.15, 1.5); 
		tween.tween_method(set_noise_scale_value, 5.0, 40.0, 1.5); 
		tween.tween_method(set_color_alpha_value, 1.0, 0.0, 3); 
		await tween.finished
		enter_battle.grab_focus()
		enter_battle.disabled = false
		tween = create_tween()
		tween.tween_property(enter_battle,"modulate",Color.WHITE,3)



func set_strength_value(value: float):
	lotth_tittle_screen.material.set_shader_parameter("sway_strength", value);
	Beta.material.set_shader_parameter("sway_strength", value);
	how_to_move.material.set_shader_parameter("sway_strength", value);
	how_to_cancle.material.set_shader_parameter("sway_strength", value);

func set_noise_scale_value(value: float):
	lotth_tittle_screen.material.set_shader_parameter("noise_scale", value);
	Beta.material.set_shader_parameter("noise_scale", value);
	how_to_move.material.set_shader_parameter("noise_scale", value);
	how_to_cancle.material.set_shader_parameter("noise_scale", value);

func set_color_alpha_value(value: float):
	lotth_tittle_screen.material.set_shader_parameter("color_alpha", value);
	Beta.material.set_shader_parameter("color_alpha", value);
	how_to_move.material.set_shader_parameter("color_alpha", value);
	how_to_cancle.material.set_shader_parameter("color_alpha", value);



func _Press_start_animation(time:float):
	tween = get_tree().create_tween().set_loops(-1)
	tween.tween_property(Press_start,"modulate",Color.TRANSPARENT,time)
	tween.tween_property(Press_start,"modulate",Color.WHITE,time)
	


func _on_enter_battle_pressed() -> void:
	audio.play()
	await get_tree().create_timer(5).timeout 
	get_tree().change_scene_to_file("res://scenes/scn_battle_scene_1.tscn")

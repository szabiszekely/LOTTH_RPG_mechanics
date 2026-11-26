extends Control

@export var var_Reset_Remembering: Reset_Remembering

@onready var bg_light: TextureRect = $BG_light
@onready var bg: TextureRect = $BG
@onready var Left_siluette: Panel = $ColorRect
@onready var Right_siluette: Panel = $ColorRect2
@onready var stars: Panel = $Stars

@onready var lotth_tittle_screen: TextureRect = $LotthTittleScreen
@onready var Beta: TextureRect = $LotthBeta
@onready var Press_start: RichTextLabel = $RichTextLabel2
@onready var how_to_move: Sprite2D = $HowToMove
@onready var how_to_cancle: Sprite2D = $HowToCancle

@onready var Soul: AnimatedSprite2D = $AnimatedSprite2D

var _started = false

var tween: Tween
var tween_2: Tween
var star_tween: Tween
var star_tween_2: Tween
var star_value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Dialogic.signal_event.connect(_on_dialogic_signal)
	var_Reset_Remembering = Data.RESRC_RESET_SAVES
		
	Dialogic.VAR.set_variable("times_visited",var_Reset_Remembering["Him_type_flags"]["flag0"])
	Dialogic.VAR.set_variable("remember",var_Reset_Remembering["Him_type_flags"]["flag2"])
	Dialogic.VAR.set_variable("your_name",var_Reset_Remembering["Him_type_flags"]["playerName"])
	
	
	_Press_start_animation(1.25)
	lotth_tittle_screen.material.set_shader_parameter("work", true);
	bg_light.modulate = Color.TRANSPARENT
	stars.material.set_shader_parameter("star_brightness",0)
	
	#print(var_Reset_Remembering.Him_type_flags["playerName"]," ",var_Reset_Remembering.Him_type_flags["flag1"])
	
	if var_Reset_Remembering.checkHimTypeFlagAt("flag1",0):
		Soul.modulate = Color.TRANSPARENT
		set_star_warp(0)
		set_star_core_strength(0)
		
	_quick_save()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and !_started:
		if var_Reset_Remembering.checkHimTypeFlagAt("flag1",1) and var_Reset_Remembering.checkHimTypeFlagAt("flag3",1):
			var_Reset_Remembering.modifyHimTypeFlagAt("flag0",var_Reset_Remembering["Him_type_flags"]["flag0"]+1)

		_started = true
		_Press_start_animation(0.1)
		await get_tree().create_timer(0.5).timeout
		if tween:
			tween.kill()
		Press_start.queue_free()
		tween_2 = get_tree().create_tween().set_parallel(true)
		tween_2.tween_method(set_strength_value, 0.009, 0.15, 1.5); 
		tween_2.tween_method(set_noise_scale_value, 5.0, 40.0, 1.5); 
		tween_2.tween_method(set_color_alpha_value, 1.0, 0.0, 3); 
		await tween_2.finished
		
		
		if var_Reset_Remembering.checkHimTypeFlagAt("flag1",0):
			Dialogic.timeline_ended.connect(_a_speaker_end)
			Dialogic.start("a_speaker")
		elif var_Reset_Remembering.checkHimTypeFlagAt("flag1",1) and var_Reset_Remembering.checkHimTypeFlagAt("flag3",0):
			_siluets_out(1)
			await get_tree().create_timer(1.3).timeout
			get_tree().change_scene_to_file("res://scenes/scn_your_home.tscn")
		else:
			_siluets_out(1)
			Dialogic.timeline_ended.connect(_a_reunion_end)
			Dialogic.start("a_reunion")


	#if event.is_action_pressed("1"):
		#Dialogic.VAR.set_variable("times_visited",5)
		##Dialogic.VAR.set_variable("remember",0)

func _a_speaker_end():
	var_Reset_Remembering.modifyHimTypeFlagAt("flag1",1)
	var_Reset_Remembering.modifyHimTypeFlagAt("playerName",Dialogic.VAR.get_variable("your_name"))
	#print(var_Reset_Remembering.Him_type_flags["playerName"]," ",var_Reset_Remembering.Him_type_flags["flag1"])
	_quick_save()
	get_tree().change_scene_to_file("res://scenes/scn_your_home.tscn")
	
func _a_reunion_end():
	get_tree().change_scene_to_file("res://scenes/scn_your_home.tscn")

func _quick_save():
	var_Reset_Remembering.shadowSaveFlagsHim()


func _on_dialogic_signal(argument:String):
	match argument:
		"answer":
			if tween:
				tween.kill()
			star_tween = create_tween()
			star_tween.tween_method(set_star_bright, 0.0, 1, 1.5)
			await star_tween.finished
			star_tween = create_tween()
			star_tween.set_loops(-1) 
			star_tween.tween_method(set_star_bright, 1.0, 0.2, 3)
			star_tween.tween_method(set_star_bright, 0.2, 1, 1.5)
			
		"pulling_close":
		#"warp" # 1
		#"tunnel" # 0.223
		#"auto_speed" #1
		#"core_strength" # 3 
		#"flash" # 1
			star_tween.kill()
			star_tween = create_tween()
			star_tween.tween_method(set_star_bright, star_value, 1, 1)
			await star_tween.finished
			star_tween_2 = create_tween().set_parallel(true)
			star_tween_2.tween_method(set_star_warp, 0.0, 1, 4) 
			star_tween_2.tween_method(set_star_tunnel, 0.0, 0.223, 2) 
			#star_tween_2.tween_method(set_star_auto_speed, 0.0, 1, 4) 
			set_star_auto_speed(1)
			star_tween_2.tween_method(set_star_core_strength, 0.0, 3, 20) 
			star_tween_2.tween_method(set_star_flash, 0.0, 1, 5).set_delay(10) 
			await get_tree().create_timer(13).timeout
			_siluets_out(3)
			await star_tween_2.finished
			star_tween = create_tween().set_parallel(true)
			star_tween.tween_method(set_star_flash, 1.0, 0, 3)
			star_tween.tween_property(Soul,"modulate",Color.WHITE,3)
			set_star_bright(0)
			set_star_tunnel(0)
			set_star_auto_speed(0)
			set_star_core_strength(0.2)
			
		">Him Remember":
			var_Reset_Remembering.modifyHimTypeFlagAt("flag2",1)
			pass
			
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

func set_star_bright(value:float):
	star_value = value
	stars.material.set_shader_parameter("star_brightness",value)

func set_star_warp(value:float):
	stars.material.set_shader_parameter("warp",value)

func set_star_tunnel(value:float):
	stars.material.set_shader_parameter("tunnel",value)

func set_star_auto_speed(value:float):
	stars.material.set_shader_parameter("auto_speed",value)

func set_star_core_strength(value:float):
	stars.material.set_shader_parameter("core_strength",value)

func set_star_flash(value:float):
	stars.material.set_shader_parameter("flash",value)

func set_star_opacity(value:float):
	stars.material.set_shader_parameter("opacity",value)
			

func _siluets_out(time:float):
	tween = get_tree().create_tween().set_parallel(true)
	tween.tween_property(Left_siluette,"position",Vector2(-300,0),time)
	tween.tween_property(Right_siluette,"position",Vector2(1640,0),time)

func _light_out_BG():
	bg_light.modulate = Color.WHITE

func _Press_start_animation(time:float):
	tween = get_tree().create_tween().set_loops(-1)
	tween.tween_property(Press_start,"modulate",Color.TRANSPARENT,time)
	tween.tween_property(Press_start,"modulate",Color.WHITE,time)
	
	

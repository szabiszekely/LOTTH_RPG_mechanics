extends Control

@onready var bg: TextureRect = $BG
@onready var stars: Panel = $Stars
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var star_value


func _ready() -> void:
	Dialogic.start("a_home_left_welcome")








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

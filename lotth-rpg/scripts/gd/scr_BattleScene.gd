extends Node2D
class_name BattleMain

@onready var RefrenceNode:CrossRoad = get_tree().get_root().get_child(-1).get_node("RefrenceCrossRoad")

@onready var player_group: Player_group = RefrenceNode.PlayerGroup
@onready var enemy_group: Enemy_group = RefrenceNode.EnemyGroup
@onready var initiative: new_Initiative = RefrenceNode.InitiativeHandler
@export var var_Reset_Remembering: Reset_Remembering
@export_enum("a_tutorial","battle_1","battle_2","battle_3","stat_baller","HIDE")var which_battle: String = "stat_baller"

var current_turn: int = 0

func _ready() -> void:
	#var_Reset_Remembering.shadowLoadFlagsWorld()
#
	#for i in enemy_group.enemies:
		#var fs = i.Fight_stats
		#if !var_Reset_Remembering.World_type_flags.isInEnemyBeastiery(fs):
			#var_Reset_Remembering.World_type_flags.updateEnemyBeastiery(fs,0)
	Dialogic.VAR.set_variable("current_turn",0)
	initiative._getting_groups(player_group,enemy_group)
	initiative._get_the_index_with_order()
	initiative._get_player_and_enemy_spearated()
	player_group._player_start_choosing()
	RefrenceNode.DialogicControl._begining_setup()
	_ready_child()
	await SoundManager.loaded
	if SoundManager.has_loaded:
		SoundManager.play("battle","battleStart")
	await MusicManager.loaded
	if MusicManager.has_loaded:
		MusicManager.play("combat","music")
		MusicManager.enable_stem("melody")
		MusicManager.enable_stem("wind_1")
		MusicManager.stop(0.1)
	

func _reset():
	player_group._get_me_some_of_that_gd_children_player()
	enemy_group._get_me_some_of_that_gd_children_enemy()
	initiative._getting_all_rolls(initiative.all_rolls,initiative.place_holder_source)
	initiative._get_the_index_with_order()
	initiative.all_actions.clear()
	for i in initiative.all_rolls.size():
		initiative.index_order[i][1].your_turn = false
	initiative.initiative_index = 0
	initiative.sorted_player.clear()
	initiative.sorted_enemies.clear()
	initiative._get_player_and_enemy_spearated()
	player_group._player_start_choosing()
	for i in player_group.player:
		i.Bar._reset_action_indicator()
		i.movement_restriction = false
	Dialogic.VAR.set_variable("current_turn",Dialogic.VAR.get_variable("current_turn")+1)
	print(Dialogic.VAR.get_variable("current_turn"))
	if which_battle != "HIDE":
		RefrenceNode.DialogicControl._start_dialog(which_battle)
	else:
		RefrenceNode.DialogicControl._vanish_dialog()
	



func _full_reset():
	initiative._roll_reset()
	player_group._get_me_some_of_that_gd_children_player()
	enemy_group._get_me_some_of_that_gd_children_enemy()
	initiative._get_the_index_with_order()
	initiative.all_actions.clear()
	for i in initiative.all_rolls.size():
		initiative.index_order[i][1].your_turn = false
	initiative.initiative_index = 0
	initiative.sorted_player.clear()
	initiative.sorted_enemies.clear()
	initiative._get_player_and_enemy_spearated()
	player_group._player_start_choosing()
	for i in player_group.player:
		i.Bar._reset_action_indicator()
	
func _ready_child():
	pass

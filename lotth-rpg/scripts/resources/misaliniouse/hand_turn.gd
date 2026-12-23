extends Node
class_name Turn_Handler

@onready var RefrenceNode: CrossRoad = get_tree().get_root().get_child(-1).get_node("RefrenceCrossRoad")

# Have to get the position where the characters will move
# It needs to access the other handlers and scripts that are important
# It is need to play it out in order one after another
@onready var ability_func = RefrenceNode.AbiHandler
@onready var Action_button_handler = RefrenceNode.ActHandler
@onready var Menu = RefrenceNode.Menu
@onready var enemy_group = RefrenceNode.EnemyGroup
@onready var player_group = RefrenceNode.PlayerGroup
@onready var initiative = RefrenceNode.InitiativeHandler
@onready var main_scene = RefrenceNode.MainNode

@onready var ability: Node = $Ability
@onready var action: Node = $Action
@onready var bagpack: Node = $Bagpack
@onready var run: Node = $Run
@onready var movement: Node = $Movement


var baseTiming: float
var battleEnd: bool = false
var battleEnd_Gold: int = 0
var battleEnd_Soul: int = 0
var battleEnd_Item: Dictionary = {}
var battleEnd_Won_or_Lost: bool = true


# [Key , Sub_Key , From Character ,To Character, Data 1, Data 2, Data 3]
# ["attack", 2 , Player1, Player2, HP]
func _ready() -> void:
	baseTiming = initiative.timeSpentBetweenTurns 

# this helps to determin if the character is still alive or not
func _Does_opponent_exist(list:Array,is_this_heal):
	#Dialogic.end_timeline()
	var grab_a_different_character
	
	if list[3] == null:
		if list[3] in is_this_heal:
			if list[2].Fight_stats.Friend_or_Foe == 0:
				grab_a_different_character = player_group.player.pick_random()
				list.pop_at(3)
				list.insert(3,grab_a_different_character)
				return list
			else:
				grab_a_different_character = enemy_group.enemies.pick_random()
				list.pop_at(3)
				list.insert(3,grab_a_different_character)
				return list
			
		else:
			if list[2].Fight_stats.Friend_or_Foe == 0:
				grab_a_different_character = enemy_group.enemies.pick_random()
				list.pop_at(3)
				list.insert(3,grab_a_different_character)
				return list
			else:
				grab_a_different_character = player_group.player.pick_random()
				list.pop_at(3)
				list.insert(3,grab_a_different_character)
				return list


func _actions(stack):
	MusicManager.enable_stem("wind_2")
	MusicManager.disable_stem("wind_1")

	Menu.menu_can_be_canled = false
	var play_out_action = [] ## all characters action in initiative order
	var all_running_characters = [] ## all running characters
	RefrenceNode.Order._show_pointer()
	#-------------------------------------------
	for i in initiative.all_rolls: # sort all characters by initiative
		for j in stack:
			if i[-1] == j[2]:
				play_out_action.append(j)
	#-------------------------------------------
	for i in play_out_action: # Running away, collect all
		if i[0] == "run":
			all_running_characters.append(i)
	
	if all_running_characters != []:
		run._get_all_character_break_out_total(all_running_characters)
		run._Run_Turn()
	#-------------------------------------------
	if initiative.doTrapForLoop: ## Trap loop if running started
		await initiative.stopLoop
		initiative.doTrapForLoop = false
	
	await Engine.get_main_loop().create_timer(initiative.timeSpentBetweenTurns/2).timeout
	#------------------START of FOR CYCLE-------------------------
	for i in play_out_action: #go through the list and do what everything does
		
		if i[2] == null or i[2].CharacterIsOut:# pass the died characters
					i = ["pass_character"]
		elif i[2] != null or !i[2].CharacterIsOut:
			#if initiative.all_rolls[order_index][-1] != i[2]:
			if i[2].your_turn_particle_and_outline:
				i[2]._character_outline_show()
			enemy_group._get_me_some_of_that_gd_children_enemy()
			player_group._get_me_some_of_that_gd_children_player()
	#-------------------------------------------
		#["atk",0,enemy_it_self,target,i,Data.get_card_stats_exists(i),Data.get_card_turn_timer(i)]
		match i[0]:
			"movement":
				movement._Movement_Turn(i)

			"atk":
				ability._Ability_Turn(i)
				
			"bag":
				bagpack._Bagpack_Turn(i)

			"act":
				action._Action_Turn(i)
			"TEST":
				print("WORKING!!")
				
			"pass_character":
				print("Character is unavailable")
	#-------------------------------------------
		if initiative.doTrapForLoop:
			await initiative.stopLoop
			initiative.doTrapForLoop = false
		
		await Engine.get_main_loop().create_timer(initiative.timeSpentBetweenTurns).timeout
	#-------------------------------------------
		Menu.vanish()
		initiative.timeSpentBetweenTurns = baseTiming
		RefrenceNode.Order._slide_down_the_order(len(initiative.all_rolls))
		#if i[0] != "pass_character":
		i[2]._character_outline_hide()
	#------------------END of FOR CYCLE-------------------------
	for i in initiative.all_rolls:
		if i[-1] != null:
			if i[-1].CharacterIsOut:
				i[-1].CanGetTheFinalBlow = true
	#-------------------------------------------
	# Remove turn from stat boost at the end of the turn
	for i in play_out_action:
		if i[2] != null:
			if i[2].Fight_stats.Stat_Boosts != null:
				var temp_remover = []
				for j in i[2].Fight_stats.Stat_Boosts:
					j[-1] = j[-1] - 1
					if j[-1] == 0:
						temp_remover.append(j)
				for n in temp_remover:
					#print(i[2].Fight_stats.Header_Array)
					i[2].Fight_stats.Header_Array.erase(n[0])
					i[2].Fight_stats.Stat_Boosts.erase(n)
				i[2].Fight_stats._Apply_Stats()
				i[2].Fight_stats.In_Defense = false
	#-------------------------------------------
	if !battleEnd:
		RefrenceNode.Order._slide_down_the_order(len(initiative.all_rolls))
		stack.clear()
		initiative.initiative_index = 0
		initiative.action_start = false
		await Engine.get_main_loop().create_timer(initiative.timeSpentBetweenTurns).timeout
		main_scene._reset()
		await Engine.get_main_loop().create_timer(1.5).timeout
		RefrenceNode.Order._reset_back_to_the_start()
		Menu.menu_can_be_canled = true
	else:
		var instance:Victory_Screen = preload("res://scenes/con_victory_screen.tscn").instantiate()
		RefrenceNode.UI.add_child(instance)
		instance.gold_gained = battleEnd_Gold ## Automatic money gain
		instance.soul_gained = battleEnd_Soul
		instance.items_gained = battleEnd_Item
		instance.won_or_lost = battleEnd_Won_or_Lost
		instance._write()
		instance._victory_screen_fade_in()
	MusicManager.enable_stem("wind_1")
	MusicManager.disable_stem("wind_2")

	#-------------------------------------------

extends Node2D
class_name Enemy_group

@onready var RefrenceNode:CrossRoad = get_tree().get_root().get_child(-1).get_node("RefrenceCrossRoad")

@onready var menu = RefrenceNode.Menu
@onready var act_options = RefrenceNode.ActButtonHandler
@onready var menu_system = RefrenceNode.Menu
@onready var initiative = RefrenceNode.InitiativeHandler
@onready var player = RefrenceNode.PlayerGroup
@onready var turn_handler = RefrenceNode.TurnHandler


var card_againts_enemies
var item_againts_enemies
var item_uuid_againts_enemies
var p_actions

var enemies: Array = []
var all_e_action: Array = []

var sub_e_index: int = 0
var e_index: int = 0
var all_play_out_e: int = 100

var start_choosing = false
var enemy_turn_end = false

func _ready() -> void:
	_get_me_some_of_that_gd_children_enemy()
	_get_second_children()
	
# if its the enemies turn then I set up everything here
func _start_enemy_section(player_actions):
	all_play_out_e = 0
	for i in initiative.sorted_enemies:
		all_play_out_e += i.MaxPlayOutOptions
	all_e_action.clear()
	enemy_turn_end = false
	e_index = 0
	p_actions = player_actions
	initiative.sorted_enemies[e_index].your_turn = true
	
func _process(_delta: float) -> void:
	if not menu.visible and start_choosing == true and len(enemies) != 1:
		# when pressed one derections than it moves up or down in the list and if that list is out of context 
		# than it loops back around!
		if enemies[sub_e_index].spareable:
			enemies[sub_e_index].focus.material.set_shader_parameter("outline_color",Color("ffc400"))
			enemies[sub_e_index].focus.get_node("GPUParticles2D").show()
		else:
			enemies[sub_e_index].focus.material.set_shader_parameter("outline_color",Color.TRANSPARENT)
			enemies[sub_e_index].focus.get_node("GPUParticles2D").hide()
			
			
		if Input.is_action_just_pressed("ui_up") or Input.is_action_just_pressed("ui_left"):
			if sub_e_index > 0:
				sub_e_index -= 1
				switch_focus(sub_e_index, sub_e_index+1)
			else:
				sub_e_index = enemies.size() -1
				switch_focus(sub_e_index,0)
		
		if Input.is_action_just_pressed("ui_down") or Input.is_action_just_pressed("ui_right"):
			if sub_e_index < enemies.size() - 1:
				sub_e_index += 1
				switch_focus(sub_e_index, sub_e_index-1)
			else:
				sub_e_index = 0
				switch_focus(sub_e_index,enemies.size() - 1)
				
		# When you press space it will check on which menu should it bring up and than execute it!
		if Input.is_action_just_pressed("ui_accept") and start_choosing == true:
			_player_action_to_enemy()
					
	elif not menu.visible and start_choosing == true and len(enemies) == 1:
		if Input.is_action_just_pressed("ui_accept") and start_choosing == true:
			_player_action_to_enemy()
	
	# if the enemies have the max amount of actions played out, then we add the players 
	# and enemies actions into the all_actions array, and we let the _actions play out
	if all_play_out_e == len(all_e_action) and !enemy_turn_end:
		enemy_turn_end = true

		for i in p_actions:
			initiative.all_actions.append(i)
		for i in all_e_action:
			initiative.all_actions.append(i)
		initiative.action_start = true
		turn_handler._actions(initiative.all_actions)



func _player_action_to_enemy():
	# the enemy has its own act options other than check,focus and guard and than that is send to act_options where it gets added!
	
		
	if menu_system.act == true:
		menu_system.act = false
		menu_system.current_state = menu_system.Menu_state.ACTIONS
		#print(Data.get_actions_of_enemy(enemies[index].Fight_stats.Id))
		act_options.act_add_actions(Data.get_actions_of_enemy(enemies[sub_e_index].Fight_stats.Id))
		enemies[sub_e_index]._unfocus_indicator()
		enemies[sub_e_index].cam_target.enabled = false
		start_choosing = false
		_reset_focus()
	
	# every player have their own abilities and thus when this option show up all of their option gets
	# signed to a ability button
	if menu_system.abi == true:
		menu_system.abi = false
		player.all_p_actions.push_back(["atk",0,initiative.sorted_player[player.p_index],enemies[sub_e_index],card_againts_enemies,Data.get_card_stats_exists(card_againts_enemies),Data.get_card_turn_timer(card_againts_enemies)])
		_reset_focus()
		initiative.sorted_player[player.p_index]._play_out_tick_down()
		if initiative.sorted_player[player.p_index].PlayOutOptions != 0:
			call_menu_appear()
	# the bag conntent is stored in a save file and when selected it will bring out all of the options from
	# the save file
	if menu_system.bag == true:
		menu_system.bag = false
		if Data.get_item_emp_type(item_againts_enemies):
			player.all_p_actions.push_back(["bag",2,initiative.sorted_player[player.p_index],enemies[sub_e_index],item_againts_enemies,menu.bagpack_choice,Data.get_item_stats_exists(item_againts_enemies),item_uuid_againts_enemies,Data.get_item_turn_timer(item_againts_enemies)])
			RefrenceNode.BagHandler.inventory.set_item_disabled(RefrenceNode.BagHandler._uuid_to_index(item_uuid_againts_enemies),true)
		else:
			player.all_p_actions.push_back(["bag",1,initiative.sorted_player[player.p_index],enemies[sub_e_index],item_againts_enemies,menu.bagpack_choice,Data.get_item_stats_exists(item_againts_enemies),item_uuid_againts_enemies,Data.get_item_turn_timer(item_againts_enemies)])
			RefrenceNode.BagHandler.inventory.set_item_disabled(RefrenceNode.BagHandler._uuid_to_index(item_uuid_againts_enemies),true)
		_reset_focus()
		initiative.sorted_player[player.p_index]._play_out_tick_down()
		if initiative.sorted_player[player.p_index].PlayOutOptions != 0:
			call_menu_appear()



# han you start choosing the enemy you reset the focus and focus on the first enemy!
func _start_choosing():
	_reset_focus()
	enemies[0]._focus_indicator()
	start_choosing = true
	
# clears all index and set it self to the first enemy! 
func _reset_focus():
	sub_e_index = 0
	start_choosing = false
	for enemy in enemies:
		enemy._unfocus_indicator()
	
# this is where you switch indicator focus from on enemy and switch to the next!
func switch_focus(x, y):
	enemies[x]._focus_indicator()
	enemies[y]._unfocus_indicator()


func call_menu_appear():
	menu.menu_index = 0
	menu.switching_buttons()
	menu.current_state = menu.Menu_state.MENU

func _get_second_children():
	await get_tree().process_frame
	_get_me_some_of_that_gd_children_enemy()
	
# callable function to get all the children even after the _ready function
func _get_me_some_of_that_gd_children_enemy():
	enemies = get_children()

func _get_all_spare_able():
	var temp: Array = []
	for i in enemies:
		temp.append(i.spareable)
	return temp

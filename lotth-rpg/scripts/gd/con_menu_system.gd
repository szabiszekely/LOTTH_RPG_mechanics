extends PanelContainer
class_name Menu_system

@onready var RefrenceNode:CrossRoad = get_tree().get_root().get_child(-1).get_node("RefrenceCrossRoad")

# Export values !
@onready var enemy_group = RefrenceNode.EnemyGroup
@onready var player_group = RefrenceNode.PlayerGroup
@onready var get_the_children: HBoxContainer = $MarginContainer/HBoxContainer
@export var Mouse_camera_toggler: Mouse_Camera
@onready var Initiative = RefrenceNode.InitiativeHandler
@onready var Main_node = RefrenceNode.MainNode

# Buttons!
@onready var abilities: Button = $MarginContainer/HBoxContainer/Abilities
@onready var action: Button = $MarginContainer/HBoxContainer/Action
@onready var movement: Button = $MarginContainer/HBoxContainer/Movement
@onready var bagpack: Button = $MarginContainer/HBoxContainer/Bagpack
@onready var run: Button = $MarginContainer/HBoxContainer/Run

# Panels !
@onready var ability_card_choice = RefrenceNode.AbiCard
@onready var action_choice = RefrenceNode.ActButtonHandler
@onready var bagpack_choice = RefrenceNode.BagHandler
@onready var run_choice = RefrenceNode.RunHandler

# Miscellaneous !
@onready var menu: Control = $"."

# all states
enum Menu_state {
	MENU,
	ABILITES,
	ACTIONS,
	MOVEMENT,
	BAG,
	RUN,
	CHOOSING_ENEMIES,
	CHOOSING_PLAYERS,
	ALL_GONE
}
# and memory states
enum Memory_state {
	MENU,
	ABILITES,
	ACTIONS,
	MOVEMENT,
	BAG,
	RUN,
	CHOOSING_ENEMIES,
	CHOOSING_PLAYERS,
	ALL_GONE
}

var menu_container = true
var abi_container = false
var act_container = false
var move_container = false
var bag_container = false
var run_container = false
var choose_enemy_container = false
var choose_player_container = false

var menu_can_be_canled = true
var current_state
var current_memory_state
var menu_buttons: Array = []
var menu_index: int = 0
var movement_reminder

var abi = false
var act = false
var bag = false


func _ready() -> void:
	_disable_focus()
	menu_buttons = get_the_children.get_children()
	if RefrenceNode.MainNode.which_battle != "HIDE":
		RefrenceNode.DialogicControl._start_dialog(RefrenceNode.MainNode.which_battle)
	else:
		RefrenceNode.DialogicControl._vanish_dialog()

	
func _process(_delta: float) -> void:
	#print(current_state)
	current_memory_state = current_state
	match current_state:
		# bring up the menu and a static dialouge box
		Menu_state.MENU:
			if menu_container == true:
				if same(enemy_group._get_all_spare_able()):
					RefrenceNode.RunHandler.button_blink()
				
				if RefrenceNode.MainNode.which_battle != "HIDE":
					RefrenceNode.DialogicControl._start_dialog("stat_baller")
					RefrenceNode.DialogicControl._appear_dialog()
				menu_container = false
		# Bring up the abilities and replaces all of the empty buttons with the ones in the current player deck
		Menu_state.ABILITES:
			if abi_container == true:
				abi = true
				menu.show()
				ability_card_choice.deck = player_group.player[player_group.p_index].Fight_stats.PlayerDeck.Deck
				ability_card_choice.abi_appear()
				abi_container = false
		# brings up the actions already appearing with all the enemy act options
		Menu_state.ACTIONS:
			if act_container == true:
				menu.show()
				action_choice.act_appear()
				act_container = false
		# allows the player to move in a ellipses
		Menu_state.MOVEMENT:
			if move_container:
				move_container = false
				var instance = preload("res://scenes/con_movement_area.tscn").instantiate()
				var current_player = Initiative.sorted_player[Initiative.group_player.p_index]
				instance.position = current_player.global_position
				instance.get_player = current_player
				var range_distance = current_player.Fight_stats.range_in_cm
				var current_speed = current_player.Fight_stats.Speed
				
				instance.scale = Vector2((0.3*range_distance)+(0.15*current_speed) ,(0.15*range_distance) + (0.075*current_speed)  )
				movement_reminder = instance
				Main_node.add_child(instance)
				current_player.can_moved = true

		# brings up the bagpack menu
		Menu_state.BAG:
			if bag_container == true:
				bag = true
				menu.show()
				bagpack_choice.bag_appear()
				bag_container = false
		Menu_state.RUN:
			if run_container == true:
				menu.show()
				run_choice.run_appear()
				run_container = false
		
		Menu_state.CHOOSING_ENEMIES:
			if choose_enemy_container == true:
				player_group._reset_focus()
				enemy_group._start_choosing()
				choose_enemy_container = false
		
		Menu_state.CHOOSING_PLAYERS:
			if choose_player_container == true:
				player_group._reset_focus()
				player_group._start_choosing()
				choose_player_container = false
		# disables every menu and every interaction
		Menu_state.ALL_GONE:
			all_gone()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and menu_can_be_canled and player_group.all_moves_p != len(player_group.all_p_actions):
		menu_can_be_canled = false
		match current_state:
			# goes back to the previous player
			Menu_state.MENU:
				if player_group.all_p_actions.size() != 0:
					
					
					if player_group.all_p_actions[player_group.all_p_actions.size() - 1][0] == "bag":
						RefrenceNode.BagHandler._refund_item(player_group.all_p_actions[player_group.all_p_actions.size() - 1][7])
						bagpack.disabled = false
					player_group.all_p_actions.remove_at(player_group.all_p_actions.size() - 1)
					if Initiative.sorted_player[player_group.p_index].PlayOutOptions == Initiative.sorted_player[player_group.p_index].MaxPlayOutOptions:
						Initiative.switch_order_p(player_group.p_index-1,player_group.p_index)
						player_group.p_index -= 1
						await get_tree().create_timer(0.3).timeout
						Initiative.sorted_player[player_group.p_index].PlayOutOptions = 1
						Initiative.sorted_player[player_group.p_index]._play_out_actions_up()
						
					else:
						Initiative.sorted_player[player_group.p_index]._play_out_tick_up()
						
					Initiative.sorted_player[player_group.p_index]._menu_cancle_return_pos()
						
					menu_container = true
			# all of the other just go back by one step to their respective menu before
			Menu_state.ABILITES:
				menu_index = 0
				vanish()
				abi = false
				switching_buttons()
				menu_container = true
				current_state = Menu_state.MENU
			Menu_state.MOVEMENT:
				menu_index = 2
				vanish()
				switching_buttons()
				menu_container = true
				current_state = Menu_state.MENU
				Initiative.sorted_player[Initiative.group_player.p_index].can_moved = false
				Initiative.sorted_player[Initiative.group_player.p_index].global_position = movement_reminder.global_position
				Initiative.sorted_player[Initiative.group_player.p_index].character_anim.flip_h = false
				movement_reminder.queue_free()
			Menu_state.BAG:
				menu_index = 3
				vanish()
				bag = false
				switching_buttons()
				menu_container = true
				current_state = Menu_state.MENU
			Menu_state.RUN:
				menu_index = 4
				vanish()
				switching_buttons()
				menu_container = true
				current_state = Menu_state.MENU
				#switching_buttons()
			Menu_state.CHOOSING_ENEMIES:
				if act == true:
					menu_index = 1
					enemy_group._reset_focus()
					vanish()
					act = false
					act_container = false
					switching_buttons()
					menu_container = true
					current_state = Menu_state.MENU
				elif abi == true:
					enemy_group._reset_focus()
					vanish()
					abi = false
					abi_container = true
					
					current_state = Menu_state.ABILITES
				elif bag == true:
					enemy_group._reset_focus()
					menu.show()
					vanish()
					bag = false
					bag_container = true
					current_state = Menu_state.BAG
			Menu_state.CHOOSING_PLAYERS:
				if abi == true:
					vanish()
					player_group._reset_focus()
					abi = false
					abi_container = true
					current_state = Menu_state.ABILITES
				elif bag == true:
					vanish()
					player_group._reset_focus()
					menu.show()
					bag = false
					bag_container = true
					current_state = Menu_state.BAG
				else:
					print("SOMETHING WRONG!")
			Menu_state.ACTIONS:
				vanish()
				choose_enemy_container = true
				act_container = true
				act = true
				current_state = Menu_state.CHOOSING_ENEMIES
				#print("Hi")
		#await get_tree().create_timer(0.3).timeout
		
		menu_can_be_canled = true
	# disables all the UI stuff and you can look around
	
# hides the UI (Kinda...)
func vanish():
	menu.hide()
	ability_card_choice.abi_disappear()
	action_choice.act_disappear()
	# put movement here PLS PLS SEE ME OVER HERE
	bagpack_choice.bag_disappear()
	run_choice.run_disappear()
	RefrenceNode.DialogicControl._vanish_dialog()
# Disables EVERYTHING
func all_gone():
	abilities.process_mode = Node.PROCESS_MODE_DISABLED
	action.process_mode = Node.PROCESS_MODE_DISABLED
	movement.process_mode = Node.PROCESS_MODE_DISABLED
	bagpack.process_mode = Node.PROCESS_MODE_DISABLED
	run.process_mode = Node.PROCESS_MODE_DISABLED
	ability_card_choice.process_mode = Node.PROCESS_MODE_DISABLED
	action_choice.process_mode = Node.PROCESS_MODE_DISABLED
	bagpack_choice.process_mode = Node.PROCESS_MODE_DISABLED
	run_choice.process_mode = Node.PROCESS_MODE_DISABLED
	enemy_group._reset_focus()
	player_group._reset_focus()

func _disable_focus():
	abilities.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	action.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	movement.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	bagpack.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	run.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_DISABLED
	
func _enable_focus():
	abilities.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_ENABLED
	action.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_ENABLED
	movement.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_ENABLED
	bagpack.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_ENABLED
	run.focus_behavior_recursive = Control.FOCUS_BEHAVIOR_ENABLED

# Brings back everything
func back_to_normal():
	if current_memory_state == 5:
		enemy_group.start_choosing = true
	if current_memory_state == 6:
		player_group.start_choosing = true
	abilities.process_mode = Node.PROCESS_MODE_INHERIT
	action.process_mode = Node.PROCESS_MODE_INHERIT
	movement.process_mode = Node.PROCESS_MODE_INHERIT
	bagpack.process_mode = Node.PROCESS_MODE_INHERIT
	run.process_mode = Node.PROCESS_MODE_INHERIT
	ability_card_choice.process_mode = Node.PROCESS_MODE_INHERIT
	action_choice.process_mode = Node.PROCESS_MODE_INHERIT
	bagpack_choice.process_mode = Node.PROCESS_MODE_INHERIT
	run_choice.process_mode = Node.PROCESS_MODE_INHERIT
	switching_buttons()

# focuses the button your menu were in
func switching_buttons():
	menu_buttons[menu_index].grab_focus()
	if enemy_group.start_choosing == false:
		menu.show()

func _on_abilities_pressed() -> void:
	vanish()
	SoundManager.play("menu","select")
	abi_container = true
	current_state = Menu_state.ABILITES

func _on_action_pressed() -> void:
	vanish()
	act = true
	SoundManager.play("menu","select")
	choose_enemy_container = true
	act_container = true
	current_state = Menu_state.CHOOSING_ENEMIES

func _on_movement_pressed() -> void:
	if !Initiative.sorted_player[player_group.p_index].movement_restriction:
		vanish()
		SoundManager.play("menu","select")
		move_container = true
		current_state = Menu_state.MOVEMENT
	else:
		menu_index = 2
		SoundManager.play("menu","select")
		#vanish()
		switching_buttons()
		menu_container = true

	
func _on_bagpack_pressed() -> void:
	vanish()
	bag = true
	SoundManager.play("menu","select")
	bag_container = true
	current_state = Menu_state.BAG

func _on_run_pressed() -> void:

	vanish()
	SoundManager.play("menu","select")
	run_container = true
	current_state = Menu_state.RUN

func same(a : Array) -> bool:
	if a.size() == 0: return false # or true? idk
	var first = true
	for item in a:
		if item != first: return false
	return true

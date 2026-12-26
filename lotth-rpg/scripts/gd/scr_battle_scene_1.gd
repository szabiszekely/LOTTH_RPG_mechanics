extends BattleMain

#@export var kb_force = 5.0

#func _ready_child():
	
	#enemy_group.enemies[1]._take_damage(100,0,enemy_group.enemies[0])
	#enemy_group.enemies[2]._take_damage(100,0,enemy_group.enemies[0])
	#enemy_group.enemies[3]._take_damage(100,0,enemy_group.enemies[0])
	#enemy_group.enemies[3].CharacterIsOut = true
	#enemy_group.enemies[3].CanGetTheFinalBlow  = true
	#enemy_group.enemies[1].CharacterIsOut = true
	#enemy_group.enemies[1].CanGetTheFinalBlow = true
	#enemy_group.enemies[2].CharacterIsOut = true
	#enemy_group.enemies[2].CanGetTheFinalBlow = true
	#enemy_group.enemies[0]._take_damage(32,0,enemy_group.enemies[0])



func _process(_delta: float) -> void:
	
	if Input.is_action_just_pressed("debug_button"):
		#print("Printing all info about the Flags: ")
		#var_Reset_Remembering.readWorldTypeFlags()
		#RefrenceNode.Players[0]._character_outline_show()
		#order_counter._slide_down_the_order(len(RefrenceNode.InitiativeHandler.all_rolls))
		#_reset()
		#RefrenceNode.DialogicControl._start_dialog("act_Talk")
		#RefrenceNode.PlayerGroup.all_p_actions.push_back(["act",0,RefrenceNode.InitiativeHandler.sorted_player[0],RefrenceNode.EnemyGroup.enemies[0],"Talk",self])
		#print(RefrenceNode.DialogicControl.dialog_main)
		#player_group.all_p_actions.push_back(["TEST",1,self,self,1,1])
		#print(enemy_group.enemies[0].Fight_stats["Stat_Boosts"])
		#print(Data.get_card_stats("Leader Aura"))
		#enemy_group.enemies[0].Fight_stats.STAT_Resource._Get_Current_Headers(enemy_group.enemies[0].Fight_stats.Header_Array)
		#enemy_group.enemies[0].Fight_stats._Database_append(enemy_group.enemies[0].Fight_stats.STAT_Resource._Stat_change("Turn",1,Data.get_stats_types(Data.get_card_stats("Leader Aura"))))
		#enemy_group.enemies[0].Fight_stats._Apply_Stats()
		#print(enemy_group.enemies[0].Fight_stats["Stat_Boosts"])
		 
		#player_group.player[0]._take_damage(150,0,enemy_group.enemies[0])
		
		#player_group.player[1]._take_damage(1,1,enemy_group.enemies[0])
		#player_group.player[2]._take_damage(1,1,enemy_group.enemies[0])
		#player_group.player[3]._take_damage(1,1,enemy_group.enemies[0])
		#player_group.player[1].global_position.y -= 7.5521784562331/2
		#player_group.player[1].global_position.x -= 7.5521784562331
		#var p_kb_dir = (player_group.player[1].global_position - get_global_mouse_position()).normalized()
		#var e_kb_dir = (enemy_group.enemies[0].global_position - get_global_mouse_position()).normalized()
		#player_group.player[1]._apply_kb(p_kb_dir,kb_force,0.12)
		#enemy_group.enemies[0]._apply_kb(e_kb_dir,kb_force,0.12)
		pass

	if Input.is_action_just_pressed("debug_button_2"):
		print("Releasing the first enemy in the list: ")
		var_Reset_Remembering.World_type_flags.updateBeastiery(enemy_group.enemies[0].Fight_stats["Sid"],1)
		var_Reset_Remembering.shadowSaveFlagsWorld()
		
	if Input.is_action_just_pressed("debug_button_3"):
		print("Removing the Savefiles from Directory: ")
		var_Reset_Remembering.shadowRemoveWorldPath()
		print("DONE")
		#player_group.player[1].global_position.y += 7.5521784562331/2
		#player_group.player[1].global_position.x += 7.5521784562331
		#player_group.player[1].Bar.queue_free()
		#player_group.player[1].queue_free()
		pass
	if Input.is_action_just_pressed("1"):
		RefrenceNode.DialogicControl._hide_dialog()
		#if MusicManager.has_loaded:
			#MusicManager.stop()
		#print(Data.get_item_turn_timer("Spike"))
		#for i in var_Reset_Remembering.World_type_flags.EnemyBeastiery:
			#i.get_script().get_script_property_list()
		#RefrenceNode.EnemyGroup._get_me_some_of_that_gd_children_enemy()
		#RefrenceNode.PlayerGroup._get_me_some_of_that_gd_children_player()
		pass
	if Input.is_action_just_pressed("2"):
		enemy_group.enemies[0].emp_gained(12)
		enemy_group.enemies[1].emp_gained(1)
		enemy_group.enemies[2].emp_gained(1)
		enemy_group.enemies[3].emp_gained(1)

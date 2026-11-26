extends BattleMain


func _ready_child():
	Dialogic.signal_event.connect(_on_dialogic_signal)
	RefrenceNode.Players[0].Fight_stats.name = var_Reset_Remembering.Him_type_flags["playerName"]
	RefrenceNode.Players[0].Bar._set_name_tag(var_Reset_Remembering.Him_type_flags["playerName"])
	
	RefrenceNode.Order.hide()
	RefrenceNode.Menu.vanish()
	
	RefrenceNode.DialogicControl._start_dialog("a_tutorial")


func _on_dialogic_signal(argument:String):
	match argument:
		"reveal_ui":
			RefrenceNode.Menu.menu.show()
			RefrenceNode.Menu.switching_buttons()
		"action_vanish":
			RefrenceNode.Menu.vanish()
		"action_appear":
			RefrenceNode.Menu.menu.show()
			RefrenceNode.Menu.menu_index = 1
			RefrenceNode.Menu.switching_buttons()
			RefrenceNode.Menu.back_to_normal()
		"bo_appear":
			RefrenceNode.Menu.menu.show()
			RefrenceNode.Menu.menu_index = 3
			RefrenceNode.Menu.switching_buttons()

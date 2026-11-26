extends BattleMain


func _ready_child():
	RefrenceNode.Players[0].Fight_stats.name = var_Reset_Remembering.Him_type_flags["playerName"]
	RefrenceNode.Players[0].Bar._set_name_tag(var_Reset_Remembering.Him_type_flags["playerName"])
	
	RefrenceNode.Order.hide()

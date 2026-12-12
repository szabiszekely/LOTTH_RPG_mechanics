extends Node

var content : Dictionary
#Save file we have
const  SAVE_FILE = "user://itemsavelist.dat"
const RESRC_RESET_SAVES = preload("uid://po2dcodxxvl3")

#storing data
func _ready() -> void:
	RESRC_RESET_SAVES.shadowLoadFlagsWorld()
	RESRC_RESET_SAVES.shadowLoadFlagsHim()
	
	var file = FileAccess.open("res://scripts/data/dsheet_LOTTH_database.json",FileAccess.READ)
	
	content = JSON.parse_string(file.get_as_text())
	
	file.close()
	for i in content["Character"]:
		var fs = int(i["Sid"])
		if !RESRC_RESET_SAVES.World_type_flags.isInBeastiery(fs):
			RESRC_RESET_SAVES.World_type_flags.updateBeastiery(int(fs),0)

# Miscellaneous

#	player_seperate.Fight_stats._Database_append(player_seperate.Fight_stats.STAT_Resource._Stat_change("Turn",1,{1:["Def",1,true]}))
func get_stats_types(list:Array):
	var dict: Dictionary = {
		1:["Def",0,true],
		2:["M_Def",0,true],
		3:["BP_Attack",0,true],
		4:["BM_Attack",0,true],
		5:["Speed",0,true]
		}
	var temp_dict: Dictionary = {}
	var stat_list: Array = ["Def","M_Def","BP_Attack","BM_Attack","Speed"]
	var index = 0
	for i in list:
		if i != 0:
			dict[index+1] = [stat_list[index],i]
		index += 1
	index = 1
	for i in dict:
		if dict[i][1] != 0:
			temp_dict[index] = dict[i]
			index += 1
	return temp_dict
 
#region Item

# Item-------------------------------------------

func get_texture_name(ID = 0):
	return content["Items"][ID]["Texture"]
	
func get_item_name(ID = 0)-> String:
	return content["Items"][ID]["Name"]

func get_item_id(ID = 0)->int:
	return content["Items"][ID]["Id"]
	
func get_item_data(ID = 0):
	return content["Items"][ID]
	
func get_item_description(ID = 0):
	return content["Items"][ID]["Description"]


func get_item_dmg(Name: String)->int:
	for i in content["Items"]:
		if Name == i["Name"]:
			return i["Dmg"]
	return 68

func get_item_t_dmg(Name: String)->int:
	for i in content["Items"]:
		if Name == i["Name"]:
			return i["T.Dmg"]
	return 68

func get_item_damage(Name: String):
	for i in content["Items"]:
		if Name == i["Name"]:
			if 0 < i["T.Dmg"]:
				return i["T.Dmg"]
			else:
				return i["Dmg"]

func get_item_eng(Name: String)->int:
	for i in content["Items"]:
		if Name == i["Name"]:
			return i["Eng"]
	return 68

func get_item_hp(Name: String)->int:
	for i in content["Items"]:
		if Name == i["Name"]:
			return i["Hp"]
	return 68

func get_item_atk_type(Name: String)->int:
	for i in content["Items"]:
		if Name == i["Name"]:
			if "Melee" == i["Atk_Type"]:
				return 0
			if "Range" == i["Atk_Type"]:
				return 1
			if "Magic" == i["Atk_Type"]:
				return 2
			else:
				return 68
	return 68

func get_item_damage_type(Name: String)->bool:
	for i in content["Items"]:
		if Name == i["Name"]:
			if 0 < i["T.Dmg"]:
				return true
			else:
				return false
	return false

func get_item_emp(Name: String)->int:
	for i in content["Items"]:
		if Name == i["Name"]:
			return i["Emp"]
	return 68

func get_item_emp_type(Name:String):
	for i in content["Items"]:
		if Name == i["Name"]:
			return i["Emp"] > 0

func get_item_health_type(Name: String)->bool:
	for i in content["Items"]:
		if Name == i["Name"]:
			if 0 < i["Hp"]:
				return true
			else:
				return false
	return false

func get_item_stats_exists(Name: String):
	for i in content["Items"]:
		if Name == i["Name"]:
			var stats = [i["Def"],i["M_Def"],i["BP_Attack"],i["BM_Attack"],i["Speed"]]
			if stats != [0.0,0.0,0.0,0.0,0.0]:
				return true
			else:
				return false

func get_item_stats(Name: String):
	for i in content["Items"]:
		if Name == i["Name"]:
			var stats = [i["Def"],i["M_Def"],i["BP_Attack"],i["BM_Attack"],i["Speed"]]
			return stats

func get_item_turn_timer(Name:String):
	for i in content["Items"]:
		if Name == i["Name"]:
			return i["Number_Of_turn"]

#endregion
		
#region Action

# Actions-------------------------------------------

func get_actions_of_enemy(ID = 0):
	var content_list = []
	for i in [content["Actions"][ID]["Action 1"],content["Actions"][ID]["Action 2"],content["Actions"][ID]["Action 3"],content["Actions"][ID]["Action 4"],content["Actions"][ID]["Action 5"],content["Actions"][ID]["Action 6"]]:
		if str(i) != str(0) and typeof(i) != TYPE_FLOAT:
			content_list.append(i)
	return content_list
#endregion

#region Card/Abilites
# Cards-------------------------------------------

func get_card_damage(Name: String)->int:
	for i in content["Abilities"]:
		if Name == i["Name"]:
			if 0 < i["T.Dmg"]:
				return i["T.Dmg"]
			else:
				return i["Dmg"]
	return 0
func get_card_damage_type(Name: String)->bool:
	for i in content["Abilities"]:
		if Name == i["Name"]:
			if 0 < i["T.Dmg"]:
				return true
			else:
				return false
	return false
				
func get_card_ability_type(Name: String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			return i["Ability_Type"]
			
func get_card_attack_type(Name: String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			if "Melee" == i["Type"]:
				return 0
			if "Range" == i["Type"]:
				return 1
			if "Magic" == i["Type"]:
				return 2
			
func get_card_energy(Name: String)->int:
	for i in content["Abilities"]:
		if Name == i["Name"]:
			return i["Eng"]
		
	return 68

func get_card_range(Name:String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			return i["Range"]
			
func get_card_eng_or_hp(Name:String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			return i["Eng_or_Hp"]
			
func get_card_eng_healed(Name:String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			return i["Eng_healed"]
			
func get_card_hp_healed(Name:String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			return i["Hp_healed"]
			
func get_card_description(Name:String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			if i["Description"] != "0":
				return i["Description"]
			else:
				return "You got a card you should suppose to Have!"

func get_card_func_need(Name:String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			if i["Need_func"] == 1:
				return true
			else:
				return false

func get_card_stats_exists(Name: String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			var stats = [i["Def"],i["M_Def"],i["BP_Attack"],i["BM_Attack"],i["Speed"]]
			if stats != [0.0,0.0,0.0,0.0,0.0]:
				return true
			else:
				return false

func get_card_stats(Name: String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			var stats = [i["Def"],i["M_Def"],i["BP_Attack"],i["BM_Attack"],i["Speed"]]
			return stats

func get_card_turn_timer(Name:String):
	for i in content["Abilities"]:
		if Name == i["Name"]:
			return i["Number_Of_turn"]


# Characters -------------------------------------------

func get_character_data(Name:String):
	for i in content["Character"]:
		if Name == i["CName"]:
			return i

func get_character_sid(Name:String):
	for i in content["Character"]:
		if Name == i["Sid"]:
			return i
			
#func get_character_dict():
	#return content["Character"]
#endregion

# SAVES THE GAME-------------------------------------------

func save_data(list_of_items:Array):
	var file = FileAccess.open(SAVE_FILE,FileAccess.WRITE)
	
	file.store_var(list_of_items)
	
	file = null

# LOADS THE SAVE FILE FROM FILE
func load_data(list_of_items:Array):
	if not FileAccess.file_exists(SAVE_FILE):
		
		save_data(list_of_items)
	
	var file = FileAccess.open(SAVE_FILE,FileAccess.READ)
	list_of_items = file.get_var()
	
	return list_of_items

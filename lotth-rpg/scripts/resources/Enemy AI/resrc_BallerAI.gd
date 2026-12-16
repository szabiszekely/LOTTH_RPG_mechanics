extends SetupEnemyAI
class_name BallerAI



# IF ON ENG
	# (Running (if possible))
	# Health check if above variable
		# have a chance given by  (chance increases every time it gets lower)
		# Do an items,action or ability that will increase ENG
	# Use Items
		# If has any
		# Use item precentage to decide if needed or not
	# Move depending on class priority and current health
	# Act if all Players actions result in peace
	# Use buff ability
		# Has it been already used or not
		# Does my team has the max buff
	# Use ability
		# (Can Reach the target)
		# At least one Enemy has 0 Kind and 0 or bigger Agro 
		# The one with the highest DMG and lowest ENG cost (if it fails than remove it from calculation preventing a loop)
		# If the enemey has enough ENG
	# Guard if Player action result in violence and can't use ability (Increases DEF and gives a tiny bit of ENG back )

# IF ON HP
	# (Running (if possible))
	# Health check if possible heal ENG or HP with anything possible
	# Use Guard (Increases DEF and gives a tiny bit of ENG back )

# -------------------------------------
# Agressive Enemy which can get scared easily 
# Baller Roll attack (Melee)
# Baller Spiky Dive attack (Melee)
# Baller Bite attack (Melee)
# Baller has Spiky Defense that restores ENG and increases DEF and could DMG melee attacks for 2 turns
# Baller has a Scream that decreases Targets ATK by 1
# Baller has a Growl that increases the ATK by 1 for himself
# Baller has a Roll act that lets him calm down 
# Baller has no items

# This is the ballers AI logic

var personality := { 
	"aggro" = 1, #heigher chance of attack
	"bravery" = 1, #heigher chance to do a defensive action
	"teamWork" = 1, #heigher chance to help your team
	"selfishness" = 1, #higher chance to heal yourself
}

var HPPriority = 0.40 ##how much the value of HP is values(so if 0.7 then the character cares about HP to 70%)

@warning_ignore("unused_parameter")
func _EnemyAI(deck): ##not yet designed well for battles with multiple players/enemies
	
	var enemies: Array = enemy_group.enemies
	var players: Array = player_group.player
	
	var canHealENG = true
	
	var actions = {
		"attack": {
			"weight": 0
		},
		"heal": {
			"weight": 0
		},
		"run": 0
	}
	
	var spectrum = getStats(enemies, players)
	
	
	if canHealENG:
		for enemy in spectrum.enemies.HP:
			
			if enemy == self:
				actions.heal[enemy] = -(compare(enemy.Fight_stats.HP, enemy.Fight_stats.MAX_HP, personality.selfishness) * HPPriority + compare(enemy.Fight_stats.ENG, enemy.Fight_stats.MAX_ENG, personality.selfishness) * (1-HPPriority))
				return
			
			actions.heal[enemy] = -(compare(enemy.Fight_stats.HP, enemy.Fight_stats.MAX_HP, personality.teamWork) * HPPriority + compare(enemy.Fight_stats.ENG, enemy.Fight_stats.MAX_ENG, personality.teamWork) * (1-HPPriority))
			#print([str(enemy.Fight_stats.HP) + "/" + str(enemy.Fight_stats.MAX_HP), str(enemy.Fight_stats.ENG) + "/" + str(enemy.Fight_stats.MAX_ENG)])
		
		for a in actions.heal:
			if typeof(a) != 4:
				actions.heal.weight += actions.heal[a]
	else:
		actions.run = -(compare(enemy_it_self.Fight_stats.HP, enemy_it_self.Fight_stats.MAX_HP, personality.selfishness) * HPPriority + compare(enemy_it_self.Fight_stats.ENG, enemy_it_self.Fight_stats.MAX_ENG, personality.selfishness) * (1-HPPriority))
	
	var count = 0
	for player in spectrum.players.HP:
		count += 1
		actions.attack[player] = compare((enemy_it_self.Fight_stats.HP+enemy_it_self.Fight_stats.ENG)/player.Fight_stats.Base_Phisical_Attack, player.Fight_stats.HP+player.Fight_stats.HP/enemy_it_self.Fight_stats.Base_Phisical_Attack, personality.aggro)
		actions.attack.weight += actions.attack[player]
	
	
	
	print(actions)
	print([weightedPick({
		"attack": actions.attack.weight,
		"heal": actions.heal.weight,
		"run": actions.run,
	})])
	
	#var pStats = {
		#"mHP": 1,
		#"HP": 1,
		#"DMG": 1
	#}
	#
	#var eStats = {
		#"mHP": 1,
		#"HP": 1,
		#"DMG": 1
	#}
	#
	#var canHeal = true #can the enemy heal?
	#
	##the whole group is treated as one Unit: suboptimal solution. has to work for now
	#for i in initiative.sorted_player: #collect every player stats
		#pStats.mHP += i.Fight_stats.MAX_HP
		#pStats.HP += i.Fight_stats.HP
		#pStats.DMG += i.Fight_stats.Base_Phisical_Attack
	#
	#for i in initiative.sorted_enemies:
		#eStats.mHP += i.Fight_stats.MAX_HP
		#eStats.HP += i.Fight_stats.HP
		#eStats.DMG += i.Fight_stats.Base_Phisical_Attack
	#print(initiative.sorted_enemies)
	#
	#if eStats.HP >= eStats.mHP: #If enemy 1s turn, and enemy 2 is low, enemy 1 might heal himself: fix later
		#actions.heal = compare(enemy_current_HP, eStats.mHP, personality.bravery)
		#
		#actions.attack = 1 - compare(pStats.HP * personality.bravery, eStats.HP * personality.bravery, personality.aggro)
	#
	#else: #is the enemy is not on full HP he decides how important is healing/attacking
		#actions.attack = 1 - compare(pStats.HP * personality.bravery, eStats.HP * personality.bravery, personality.aggro * 2)
		#
		#actions.heal = compare(pStats.HP, eStats.HP, personality.bravery)
	#
	#actions.attack = (actions.attack + (1-compare(pStats.HP/eStats.DMG, eStats.HP/pStats.DMG, personality.aggro))*2)/3 #the less hits needed, to beat the enemy, the less the enemy attacks
	#actions.heal = (actions.heal + (1-compare(pStats.HP/eStats.DMG, eStats.HP/pStats.DMG, personality.aggro))*2)/3
	#
	#if !canHeal:
		#actions.run = actions.heal #maybe change it, so fleeing is a rare event? idk
	#
	#print(actions)
	#print(weightedPick(actions))
	
	

func weightedPick(lootTable: Dictionary):
	randomize()
	var weightSum = 0.0
	
	for i in lootTable:
		weightSum += lootTable[i]
	
	var rn = weightSum - randf_range(0.0, weightSum)
	weightSum = 0.0
	
	for i in lootTable:
		weightSum += lootTable[i]
		if weightSum >= rn:
			return i
	
	pass

func compare(value1: float, value2: float, pTrait: float) -> float: ##returns an adventage as a value between 1 & -1. value1 is the perspective value2 is compared to(if value2 is higher then value1, returns  < 0)
	
	var result : float = (value1-value2) * 1/pTrait * 999/(value2)**2
	result = ((result**2)/(result**2+1)) * sign(result)
	
	return result

func getStats(enemies: Array, players: Array) -> Dictionary:
	
	#for now, you have to manueally put in data you want to collect/use. you could just save the "Fighting_stats" data sheet in here but not sure about performance. If you get too annoyed it should be a quick change.
	var result: Dictionary = { #values have to equal the values in "Fight_stats"
		"enemies": {
			"HP": [],
			"ENG": [],
			"MAX_HP": [],
			"MAX_ENG": [],
			"Base_Phisical_Attack": [],
		},
		
		"players": {
			"HP": [],
			"ENG": [],
			"MAX_HP": [],
			"MAX_ENG": [],
			"Base_Phisical_Attack": [],
		}
	}
	
	for i in result.enemies:
		result.enemies[i] = sortBy(enemies, i)
	for i in result.players:
		result.players[i] = sortBy(players, i)
	
	
	enemy_group.all_e_action.push_back(["pass_character", 0, enemy_it_self, enemy_it_self])
	return result

func sortBy(list: Array, stat: String) -> Array:
	var result: Array = list
	
	result.sort_custom(func(a, b):
		return a.Fight_stats.get(stat) < b.Fight_stats.get(stat))
	
	return result

	#randomize()
	## I gather data on a varity stuff (like lowest player, strongest player, weakest enemy, closest player, ect)
	#_data_analysis()
	## I set up everything else to default position 
	#before_enemy_turn = []
	#before_enemy_turn_player = []
	#player_actions = []
	## this 3 is for to sort out the player and the enemeies from eachother
	#_sort_before_self(enemy_it_self)
	#_same_type_enemy(enemy_it_self)
	#_get_actions_player(enemy_it_self)
	## I give every card a score which help the AI decide which card to use
	#_attack_card_scoring()
	## ENG restoring area
	## if the AI is low on ENG then it starts to roll for heals
	## the lower it is, the higher the chance of heal
	#if energy_restore_bottomline <= enemy_current_ENG and enemy_current_ENG <= energy_restore_upperline: # roll to heal
		#var random_chance = randf_range(0,1)
		#if energy_healing_percentage <= random_chance:
			#enemy_group.all_e_action.push_back(["atk",1,enemy_it_self,enemy_it_self,Defense_deck[0]])
			#increase_failed_heal_percentage = 0
			#break_gambit = true
		#else:
			#increase_failed_heal_percentage += failiure_increase_number
			#pass
	## how ever if the enemy is on the bottomline then it will heal reguardless of any optimal chances
	#elif energy_restore_bottomline > enemy_current_ENG: # garandteed heal
		#enemy_group.all_e_action.push_back(["atk",1,enemy_it_self,enemy_it_self,Defense_deck[0]])
		#break_gambit = true
		#
	## there is this gambit if the enemy already choosen lets say... heal then don't override it with attack
	## cause that is stupid
	#if !break_gambit:
		## AI determending if it wants to atk or act
		## Ability usage
		#var agro_check: bool = false
		#if before_enemy_turn_player != [] and player_actions != []:
			#var temp_array = PlayerAgro.values()
			#for i in temp_array:
				#if i != 0:
					#agro_check = true
					#break
			#
			#if !agro_check:
				#temp_array = PlayerKind.values()
				#if temp_array.max() == 0:
					#agro_check = [true,false].pick_random()
		#
		#
		##later add to they are close to us or not
		##player agro
		#highest_value = _find_the_highest_value(PlayerAgro)
		#for i in PlayerAgro:
			#var value = PlayerAgro[i]
			#if value == highest_value:
				#target = i
				#break
				#
		#if can_move:
			#can_move = false
			#match enemy_it_self.Fight_stats.Attack_Type:
				#0: # Melee
					#pass
				#1: # Range
					##var map = get_world_2d().navigation_map
					##var p = NavigationServer2D.map_get_closest_point(map,get_global_mouse_position())
					##nav_agent.target_position = p
					##print((enemy_it_self.global_position - target.global_position).length())
					#pass
					##move_toward(enemy_it_self.global_position)
				#2: # Mage
					#pass 
#
		## Kindness route (aka choose random act)
		#if !agro_check:
			#lowest_value = _find_the_lowest_value(AbilityScore)
			#for i in AbilityScore:
				#var value = AbilityScore[i]
				#if value == lowest_value:
					#enemy_group.all_e_action.push_back(["atk",0,enemy_it_self,target,i])
					#break
#
			##enemy_group.all_e_action.push_back(["act",0,enemy_it_self,enemy_it_self,"Talk",act_panel_choice])
			#
		## Angy ( then attack >:) )
		#else:
			##enemy_group.all_e_action.push_back(["act",0,enemy_it_self,enemy_it_self,"Talk",act_panel_choice])
			#
			#highest_value = _find_the_highest_value(AbilityScore)
			#for i in AbilityScore:
				#var value = AbilityScore[i]
				#if value == highest_value:
					#enemy_group.all_e_action.push_back(["atk",0,enemy_it_self,target,i])
					#break
		#

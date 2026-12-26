extends Character_Controller
class_name Enemy
#This is the enemy Controller!

@onready var enemy = RefrenceNode.EnemyGroup
@export var EnemyAI: SetupEnemyAI
@onready var enemy_group = RefrenceNode.EnemyGroup
@onready var bar_container_enemey: VBoxContainer = $"../../../UI_battle_menu/Bar_container_enemey"
@onready var EMP_Bar: EMP_Bar_system
@onready var emp_pos: Marker2D = $EMP_POS
const BAR_SYSTEM = preload("res://scenes/con_bar_indicator.tscn")
const CON_EMP_BAR_INDICATOR = preload("uid://d23654pnsrl51")

var spareable: bool = false

func _ready() -> void:
	_ready_and_delete()
	if Local_or_Global_Stats:
		_character_setup()
	
	
	if !CharacterIsOut:
		#hiding the health bar, playing the idle animation, rolling with the speed dice, and a lot more!
		roll_of_the_luck()
		var emp_instance = CON_EMP_BAR_INDICATOR.instantiate()
		emp_instance.assined_characters = self
		emp_instance.position = emp_pos.position
		emp_instance.z_index = 4
		emp_instance.hide()
		EMP_Bar = emp_instance
		self.add_child(emp_instance)
		
		var instance = BAR_SYSTEM.instantiate()
		instance.assined_characters = self
		instance.hide()
		instance.emp_bar = EMP_Bar
		bar_container_enemey.add_child(instance)
		Bar = instance
		_character_outline_hide()
		$character_animator.play("idle")
		EnemyAI._setup(enemy,RefrenceNode.PlayerGroup,Initiative,RefrenceNode.MainNode,RefrenceNode.ActButtonHandler,self)

func _process(_delta: float) -> void:
	#FOR Now when it's their turn, they choose a random attack, but if a player cancle's then their action get rerolled
	if your_turn:
		PlayOutOptions -= 1
		EnemyAI._EnemyAI(Fight_stats.PlayerDeck.Deck)
	if your_turn and CharacterIsOut:
		PlayOutOptions -= 1

func _physics_process(delta: float) -> void:
	
	if knockback_timer > 0.0:
		velocity = knockback
		knockback_timer -= delta
		if knockback_timer <= 0.0:
			knockback = Vector2.ZERO
		
		move_and_collide(velocity)


func _your_turn_on_set_up():
		PlayOutOptions = MaxPlayOutOptions
		EnemyAI._EnemyCurrentBarStatus()
		EnemyAI._player_actions()
		EnemyAI._deck_sorting(Fight_stats.PlayerDeck.Deck)

		#EnemyAI.call(Fight_stats.Enemy_AI_type)

	
func emp_gained(gained_EMP: int):
	#else:
		#print("EMP gain has reached the maximum or something went wrong in the code!")
	#if not Fight_stats.MAX_EMP <= Fight_stats.EMP:
	EMP_Bar.show()
	self.Bar._emp_bar(gained_EMP)
	print(str(Fight_stats.EMP) + " / " + str(Fight_stats.MAX_EMP))
	await EMP_Bar.emp_animation_finished
	EMP_Bar.hide()

func _on_to_the_next_guy():
	if not len(Initiative.sorted_enemies) <= enemy.e_index + 1:
		Initiative.switch_order_e(enemy.e_index+1,enemy.e_index)
		enemy.e_index += 1
	else:
		your_turn = false

func _pass_character():
	for i in MaxPlayOutOptions:
		enemy_group.all_e_action.push_back(["pass_character","nonesense",self])
	_on_to_the_next_guy()

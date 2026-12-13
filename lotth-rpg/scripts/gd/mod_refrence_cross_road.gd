extends Node
class_name CrossRoad
# All of the important node can be referenced through here

@export var MainNode: BattleMain
@export var TurnHandler: Turn_Handler
@export var DialogicControl: DialogicController
@export var Audio: AudioModule
@export var InitiativeHandler: new_Initiative
@export var ObjFolder: Node2D
@export var PlayerGroup: Player_group
@export var EnemyGroup: Enemy_group
@export var Menu: Menu_system
@export var Order: Order_holder
@onready var Players:
	get:
		return PlayerGroup.player
@onready var Enemeies:
	get:
		return EnemyGroup.enemies
@export var AbiHandler: Ability_Handler
@export var AbiCard: Ability_control
@export var ActHandler: Action_buttons_option_Handler
@export var ActButtonHandler: Action_control
@export var BagHandler: Bagpack_controls
@export var ItemHandler: Item_handler
@export var RunHandler: Run_control
@export var ProCamera: Camera2D
@export var UI: CanvasLayer
var break_out_meter: float = 3.0
#var Dialog_controller = MainNode.dialog_main.get_child(0).get_child(0).get_child(0)

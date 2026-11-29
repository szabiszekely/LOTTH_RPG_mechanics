extends Control
#class_name Bagpack_controls

@onready var RefrenceNode: CrossRoad = get_tree().get_root().get_child(-1).get_node("RefrenceCrossRoad")

@onready var bagpack_panel_choice: Control = $"."
@onready var bagpack: PanelContainer = $Bagpack

@onready var inventory: ItemList = $Bagpack/test/Inventory
@onready var no_items: Label = $Bagpack/test/Label
@onready var menu_system = RefrenceNode.Menu
@onready var item_handler = RefrenceNode.ItemHandler
@onready var marker_2d: Marker2D = $"../Menu/MarginContainer/HBoxContainer/Bagpack/Marker2D"



# Bag appears
func bag_appear(item_list):
	for i in len(item_list):
		if inventory.is_item_disabled(i) == false:
			inventory.select(i)
			inventory.grab_focus()
			self.show()
			var scrollbar = inventory.get_v_scroll_bar()
			scrollbar.value = 0
			bagpack.item_count_check()
			
			var tweens = get_tree().create_tween()
			tweens.tween_property(self,"position",Vector2(self.position.x,519),0.3).set_trans(Tween.TRANS_QUAD)
			break
		elif i == len(item_list)-1:
			var instaance = bagpack.CON_FLYING_WARNING.instantiate()
			instaance.position = marker_2d.position
			RefrenceNode.MainNode.add_child(instaance)
			RefrenceNode.Menu.menu_index = 3
			RefrenceNode.Menu.vanish()
			RefrenceNode.Menu.bag = false
			RefrenceNode.Menu.switching_buttons()
			RefrenceNode.Menu.menu_container = true
			RefrenceNode.Menu.current_state = RefrenceNode.Menu.Menu_state.MENU
			RefrenceNode.Menu.switching_buttons()
			RefrenceNode.Menu.bagpack.disabled = true
			break
			

# Bag disappear
func bag_disappear():
	inventory.release_focus()
	var tweens = get_tree().create_tween()
	tweens.tween_property(self,"position",Vector2(self.position.x,843),0.3).set_trans(Tween.TRANS_QUAD)
	await tweens.finished

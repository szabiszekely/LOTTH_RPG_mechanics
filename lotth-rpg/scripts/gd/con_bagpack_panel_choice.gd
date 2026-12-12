extends Control
#class_name Bagpack_controls

@onready var item_description: PanelContainer = $ItemDescription

# Bag appears
func bag_appear():
	var tweens = get_tree().create_tween()
	tweens.tween_property(self,"position",Vector2(self.position.x,519),0.3).set_trans(Tween.TRANS_QUAD)
	tweens.tween_property(item_description,"position",Vector2(0,-100),0.3).set_trans(Tween.TRANS_QUAD)
	

# Bag disappear
func bag_disappear():
	var tweens = get_tree().create_tween()
	tweens.tween_property(self,"position",Vector2(self.position.x,843),0.3).set_trans(Tween.TRANS_QUAD)
	tweens.tween_property(item_description,"position",Vector2(0,0),0.3).set_trans(Tween.TRANS_QUAD)
	await tweens.finished

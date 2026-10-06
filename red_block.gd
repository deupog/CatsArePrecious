extends AnimatedSprite2D


func on_trigger_broadcasted(body: Node2D, _zone: BroadcastZone2D) -> void:
	if body is CharacterController:
		if body.character_action == CharacterController.CharacterAction.BreakBlock:
			$StaticBody2D/CollisionShape2D2.disabled=true;
			(self.get_parent().get_child(0) as CollisionShape2D).disabled=true;
			self.visible=false
func _ready() -> void:
	play("rr_blck")

extends AnimatedSprite2D

@export var reverse_gravity: bool = false

func on_trigger_broadcasted(body: Node2D, _zone: BroadcastZone2D) -> void:
	if body is CharacterController:
		if body.character_action == CharacterController.CharacterAction.ReverseGravity:
			reverse_gravity = !reverse_gravity
			if flip_v:
				play("bb_up" if reverse_gravity else "bb_dwn")
			else:
				play("bb_dwn" if reverse_gravity else "bb_up")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if flip_v:
		play("bb_up" if reverse_gravity else "bb_dwn")
	else:
		play("bb_dwn" if reverse_gravity else "bb_up")

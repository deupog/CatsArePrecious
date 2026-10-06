extends AnimatedSprite2D

@export var a_targets: Array[Node2D]
@export var b_targets: Array[Node2D]

@export var is_b_side: bool

func on_trigger_broadcasted(body: Node2D, _zone: BroadcastZone2D) -> void:
	if body is CharacterController:
		if body.character_action == CharacterController.CharacterAction.ABSwitchPlatform:
			is_b_side = !is_b_side
			play("yy_on" if is_b_side else "yy_off")
			if is_b_side:
				for a in a_targets:
					a.hide()
					a.collider.set_deferred("disabled", true)
				for b in b_targets:
					b.show()
					b.collider.set_deferred("disabled", false)
			else:
				for a in a_targets:
					a.show()
					a.collider.set_deferred("disabled", false)
				for b in b_targets:
					b.hide()
					b.collider.set_deferred("disabled", true)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play("yy_on" if is_b_side else "yy_off")

extends PlayerController
class_name  Test_CharacterController
@export var character: Node2D
@export var speed: float = 50.0

func _process(delta: float) -> void:
	if character != null:
		character.translate(joyStickL * delta * 50.0)

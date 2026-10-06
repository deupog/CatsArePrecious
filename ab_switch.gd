extends AnimatedSprite2D

@export var a_targets: Array[AnimatedSprite2D]
@export var b_targets: Array[AnimatedSprite2D]

@export var is_b_side: bool

func _ready() -> void:
	_update_state()

func on_trigger_broadcasted(body: Node2D, _zone: BroadcastZone2D) -> void:
	if body is CharacterController and body.character_action == CharacterController.CharacterAction.ABSwitchPlatform:
		is_b_side = !is_b_side
		_update_state()

func _update_state() -> void:
	play("yy_s_on" if is_b_side else "yy_s_off")

	_set_targets_state(a_targets, not is_b_side)
	_set_targets_state(b_targets, is_b_side)

func _set_targets_state(targets: Array[AnimatedSprite2D], active: bool) -> void:
	var anim: String = "yy_on" if active else "yy_off"

	for target in targets:
		if not is_instance_valid(target):
			continue

		target.play(anim)

		if target.has_meta("collider"):
			var colPath: NodePath = target.get_meta("collider")
			var col: CollisionShape2D = target.get_node(colPath)
			if is_instance_valid(col):
				col.set_deferred("disabled", not active)

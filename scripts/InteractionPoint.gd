extends Area2D
class_name BroadcastZone2D

## Name of the group containing nodes that should receive the call
@export var listener_group: String = "zone_listener_"
@export var target_group_filter: String = "player"
@export var label: String = "Yellow"

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if target_group_filter.is_empty() or body.is_in_group(target_group_filter):
		# Calls 'on_trigger_activated' on every node in the specified group
		get_tree().call_group(listener_group, "on_trigger_entered", body, self)
	if body.is_in_group(target_group_filter) and "on_enter_broadcast_zone" in body:
		body.on_enter_broadcast_zone(self)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group(target_group_filter) and "on_exit_broadcast_zone" in body:
		body.on_exit_broadcast_zone(self)

func broadcast_interaction(body: Node2D):
	if target_group_filter.is_empty() or body.is_in_group(target_group_filter):
		# Calls 'on_trigger_activated' on every node in the specified group
		get_tree().call_group(listener_group, "on_trigger_broadcasted", body, self)

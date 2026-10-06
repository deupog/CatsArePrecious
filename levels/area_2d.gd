extends Area2D

const MENU_SCENE_PATH := "res://menu_scene.tscn"

var is_transitioning := false

func _ready() -> void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	call_deferred("_check_initial_overlaps")

func _check_initial_overlaps() -> void:
	for body in get_overlapping_bodies():
		_on_body_entered(body)

func _physics_process(_delta: float) -> void:
	if is_transitioning:
		return

	for body in get_overlapping_bodies():
		_on_body_entered(body)

func _on_body_entered(body: Node2D) -> void:
	if is_transitioning or not body.is_in_group("player"):
		return

	is_transitioning = true
	call_deferred("_change_to_menu")

func _change_to_menu() -> void:
	var error := get_tree().change_scene_to_file(MENU_SCENE_PATH)
	if error != OK:
		is_transitioning = false
		push_error("Failed to transition to menu scene: %s" % error)

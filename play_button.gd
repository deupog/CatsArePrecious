extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

const LEVEL_4_SCENE_PATH := "res://levels/level_4.tscn"

var is_transitioning := false

func _on_pressed() -> void:
	if is_transitioning:
		return

	is_transitioning = true
	call_deferred("_change_to_level_4")

func _change_to_level_4() -> void:
	var error := get_tree().change_scene_to_file(LEVEL_4_SCENE_PATH)
	if error != OK:
		is_transitioning = false
		push_error("Failed to transition to level 4: %s" % error)

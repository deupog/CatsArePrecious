extends Camera2D
class_name MultiTargetCamera2D

@export var targets: Array[Node2D] = []

@export_group("Motion & Zoom")
@export var move_speed: float = 50.0
@export var zoom_speed: float = 5.0
@export var margin: Vector2 = Vector2(120.0, 120.0)

## Default zoom level when targets are close together (e.g. 1.0 = normal scale)
@export var default_zoom: float = 1.0
## Minimum zoom factor (maximum zoom-out distance)
@export var min_zoom_limit: float = 0.25

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	# Filter out any null, freed, or disabled targets
	var active_targets = targets.filter(func(t): return is_instance_valid(t) and t.is_inside_tree())
	if active_targets.is_empty():
		return

	# 1. Calculate the center position
	var center := Vector2.ZERO
	for t in active_targets:
		center += t.global_position
	center /= float(active_targets.size())

	global_position = global_position.lerp(center, move_speed * delta)

	# 2. Calculate the bounding rectangle containing all targets
	var bbox := Rect2(active_targets[0].global_position, Vector2.ZERO)
	for t in active_targets:
		bbox = bbox.expand(t.global_position)

	# Add screen margins so targets don't clip against the viewport edge
	bbox = bbox.grow_individual(margin.x, margin.y, margin.x, margin.y)

	# 3. Calculate required zoom to fit the bounding box
	var viewport_size := get_viewport_rect().size
	var zoom_factor_x: float = viewport_size.x / bbox.size.x
	var zoom_factor_y: float = viewport_size.y / bbox.size.y
	var target_zoom_factor: float = minf(zoom_factor_x, zoom_factor_y)

	# Clamp so the camera doesn't zoom in past default_zoom,
	# but expands (zooms out) down to min_zoom_limit as targets separate
	var clamped_zoom: float = clampf(target_zoom_factor, min_zoom_limit, default_zoom)
	var target_zoom := Vector2(clamped_zoom, clamped_zoom)

	zoom = zoom.lerp(target_zoom, zoom_speed * delta)

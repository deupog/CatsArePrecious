extends Camera2D
class_name MultiTargetCamera2D

@export var targets: Array[Node2D] = []

@export_group("Motion & Zoom")
## Decay rate for movement smoothing (higher = snappier)
@export var move_speed: float = 64.0
## Decay rate for zoom smoothing (higher = snappier)
@export var zoom_speed: float = 32.0
@export var margin: Vector2 = Vector2(120.0, 120.0)

## Default zoom level when targets are close together (e.g. 1.0 = normal scale)
@export var default_zoom: float = 1.0
## Minimum zoom factor (maximum zoom-out distance)
@export var min_zoom_limit: float = 0.25

func _process(delta: float) -> void:
	var first := true
	var bbox := Rect2()
	var count := 0

	# 1. Compute bounding box encompassing all valid targets
	for t in targets:
		if not is_instance_valid(t) or not t.is_inside_tree():
			continue

		var pos := t.global_position
		count += 1

		if first:
			bbox = Rect2(pos, Vector2.ZERO)
			first = false
		else:
			bbox = bbox.expand(pos)

	if count == 0:
		return

	# Always target the true geometric center of the group, NOT the centroid
	var target_center: Vector2 = bbox.get_center()

	# 2. Smooth position towards the bounding box center
	var move_weight: float = 1.0 - exp(-move_speed * delta)
	global_position = global_position.lerp(target_center, move_weight)

	# 3. Calculate zoom relative to the camera's actual current position
	# This prevents targets from clipping outside the screen while the camera is moving towards target_center.
	var viewport_size: Vector2 = get_viewport_rect().size

	# Find the maximum distance from current camera center to any bounding box edge
	var max_half_x: float = maxf(absf(bbox.position.x - global_position.x), absf(bbox.end.x - global_position.x)) + margin.x
	var max_half_y: float = maxf(absf(bbox.position.y - global_position.y), absf(bbox.end.y - global_position.y)) + margin.y

	# Available half-viewport dimensions
	var half_vp: Vector2 = viewport_size * 0.5

	var zoom_factor_x: float = half_vp.x / maxf(max_half_x, 1.0)
	var zoom_factor_y: float = half_vp.y / maxf(max_half_y, 1.0)
	var target_zoom_factor: float = minf(zoom_factor_x, zoom_factor_y)

	var clamped_zoom: float = clampf(target_zoom_factor, min_zoom_limit, default_zoom)
	var target_zoom := Vector2(clamped_zoom, clamped_zoom)

	# 4. Smooth zoom
	var zoom_weight: float = 1.0 - exp(-zoom_speed * delta)
	zoom = zoom.lerp(target_zoom, zoom_weight)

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
	# Single-pass centroid & bounding box calculation (avoids array allocations)
	var first := true
	var center := Vector2.ZERO
	var bbox := Rect2()
	var count := 0

	for t in targets:
		if not is_instance_valid(t) or not t.is_inside_tree():
			continue

		var pos := t.global_position
		center += pos
		count += 1

		if first:
			bbox = Rect2(pos, Vector2.ZERO)
			first = false
		else:
			bbox = bbox.expand(pos)

	if count == 0:
		return

	center /= float(count)

	# 1. Smooth Position (Frame-rate independent exponential decay)
	var move_weight: float = 1.0 - exp(-move_speed * delta)
	global_position = global_position.lerp(center, move_weight)

	# 2. Calculate Zoom with safe margins
	bbox = bbox.grow_individual(margin.x, margin.y, margin.x, margin.y)

	# Prevent division by zero if margin is zero and targets overlap
	var safe_bbox_size := Vector2(maxf(bbox.size.x, 1.0), maxf(bbox.size.y, 1.0))
	var viewport_size := get_viewport_rect().size

	var zoom_factor_x: float = viewport_size.x / safe_bbox_size.x
	var zoom_factor_y: float = viewport_size.y / safe_bbox_size.y
	var target_zoom_factor: float = minf(zoom_factor_x, zoom_factor_y)

	var clamped_zoom: float = clampf(target_zoom_factor, min_zoom_limit, default_zoom)
	var target_zoom := Vector2(clamped_zoom, clamped_zoom)

	# 3. Smooth Zoom
	var zoom_weight: float = 1.0 - exp(-zoom_speed * delta)
	zoom = zoom.lerp(target_zoom, zoom_weight)

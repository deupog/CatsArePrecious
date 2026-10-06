extends StaticBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func on_trigger_entered(_body: Node2D, _zone: BroadcastZone2D) -> void:
	$CollisionShape2D.set_deferred("disabled", true)
	hide()

extends Node
class_name PlayerController


var joyStickL:=Vector2(0.0,0.0)
var joyStickR:=Vector2(0.0,0.0)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func receiveInput(event:InputEvent):
	if (event is InputEventJoypadMotion):
		match event.axis:
			JoyAxis.JOY_AXIS_LEFT_X:
				joyStickL.x=event.axis_value;
			JoyAxis.JOY_AXIS_LEFT_Y:
				joyStickL.y=event.axis_value;
			JoyAxis.JOY_AXIS_RIGHT_X:
				joyStickR.x=event.axis_value;
			JoyAxis.JOY_AXIS_RIGHT_Y:
				joyStickR.y=event.axis_value;
	
	if(event is InputEventKey):
		joyStickL.x=(event.get_action_strength("mv_right",true)-event.get_action_strength("mv_left",true))
	
	
	joyStickL=joyStickL.normalized()
	joyStickR=joyStickR.normalized()

func on_device_disconnect()->void:
	joyStickL=Vector2.ZERO
	joyStickR=Vector2.ZERO


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

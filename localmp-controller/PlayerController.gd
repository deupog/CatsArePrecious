extends Node
class_name PlayerController


var joyStickL:=Vector2(0.0,0.0)
var joyStickR:=Vector2(0.0,0.0)
var button1Pressed:bool=false
var button2Pressed:bool=false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func receiveInput(event:InputEvent):
	
	
	if event.is_action_pressed("ui_accept",false,true):
		button1Pressed=true
	elif event.is_action_released("ui_accept",true):
		button1Pressed=false
		
		
	if event.is_action_pressed("ui_cancel",false,true):
		button2Pressed=true
		print("Button 2\n")
	elif event.is_action_released("ui_cancel",true):
		button2Pressed=false
	
	
	
	if(event.is_action_pressed("ui_right",true,true)):
		joyStickL.x=1.0
	if(event.is_action_pressed("ui_left",true,true)):
		joyStickL.x=-1.0
	if(event.is_action_released("ui_right",true) or event.is_action_released("ui_left",true)):
		joyStickL.x=0.0
	
	
	
	joyStickL=joyStickL.normalized()
	joyStickR=joyStickR.normalized()

func on_device_disconnect()->void:
	joyStickL=Vector2.ZERO
	joyStickR=Vector2.ZERO


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if(button1Pressed):button1Pressed=false;
	if(button2Pressed):button2Pressed=false;

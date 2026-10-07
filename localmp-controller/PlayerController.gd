extends Node
class_name PlayerController


var joyStickL:=Vector2(0.0,0.0)
var joyStickR:=Vector2(0.0,0.0)
var button1Pressed:bool=false #jump button
var button2Pressed:bool=false #phase floor down
var button3Pressed:bool=false #interaction
@export var parentController:LocalMPController=null

var rightHeld: bool = false
var leftHeld: bool = false



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_physics_priority=100;
	pass # Replace with function body.


func receiveInput(event:InputEvent):
	
	
	if event.is_action("ui_accept",true):
		if event.is_action_pressed("ui_accept", false, true):
			button1Pressed = true
		return
		
		
	if event.is_action("ui_down",true):
		if(event.is_action_pressed("ui_down",true,true)&&event.get_action_strength("ui_down",true)==1.0):
			button2Pressed=true;
		return
		
	if event.is_action("ui_cancel",true):
		button3Pressed=event.is_action_pressed("ui_cancel",true,true)
		return
		
	
	
	
	if event.is_action("ui_right"):
		rightHeld = event.is_action_pressed("ui_right", true, true)
		

	if event.is_action("ui_left"):
		leftHeld = event.is_action_pressed("ui_left", true, true)
		

	joyStickL.x = float(rightHeld) - float(leftHeld)
	
	
	
	joyStickL=joyStickL.normalized()
	joyStickR=joyStickR.normalized()

func on_device_disconnect()->void:
	joyStickL=Vector2.ZERO
	joyStickR=Vector2.ZERO
	rightHeld = false
	leftHeld = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	button1Pressed=false; 
	button2Pressed=false;
	button3Pressed=false;

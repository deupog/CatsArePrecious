extends Node
class_name PlayerController


var joyStickL:=Vector2(0.0,0.0)
var joyStickR:=Vector2(0.0,0.0)
var button1Pressed:bool=false #jump button
var button2Pressed:bool=false #phase floor down
var button3Pressed:bool=false #interaction
@export var parentController:LocalMPController=null



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func receiveInput(event:InputEvent):
	
	
	if event.is_action_pressed("ui_accept",false,true):
		button1Pressed=true
		return
		
		
	if event.is_action_pressed("ui_down",true,true)&&event.get_action_strength("ui_down",true)==1.0:
		button2Pressed=true
		return
		
	if event.is_action_pressed("ui_cancel",true,true):
		button3Pressed=true
		return
		
	
	
	
	if(event.is_action_pressed("ui_right",false,true)):
		joyStickL.x=1.0
	if(event.is_action_pressed("ui_left",false,true)):
		joyStickL.x=-1.0
	if(event.is_action_released("ui_right",true) or event.is_action_released("ui_left",true) and joyStickL.x!=0.0):
		joyStickL.x=0.0
	
	
	
	joyStickL=joyStickL.normalized()
	joyStickR=joyStickR.normalized()

func on_device_disconnect()->void:
	joyStickL=Vector2.ZERO
	joyStickR=Vector2.ZERO


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if(button1Pressed):button1Pressed=false; 
	if(button2Pressed):button2Pressed=false;
	if(button3Pressed):button3Pressed=false;

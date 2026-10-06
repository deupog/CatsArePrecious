extends Node
class_name LocalMPController


@export var playerControllers:Array[PlayerController]=[null,null,null,null];
@export var playerDevices:Array[int]=[-1,-1,-1,-1];
@export var assignedPlayer:int=-1
@export var assignmentMode:bool=false
@export var globalReverseGravity:bool = false


func _enter_tree() -> void:
	pass
	#Input.joy_connection_changed.connect(on_device_disconnect);
	


func _unhandled_input(event: InputEvent) -> void:
	if not (
		event is InputEventJoypadButton
		or event is InputEventJoypadMotion
		or event is InputEventKey
		or event is InputEventMouseMotion
		or event is InputEventMouseButton
	):
		return
		
	if assignmentMode:
		handleAssignmentMode(event)
		return 
		
	if(event is InputEventKey and event.is_pressed()):
		if(event.keycode==KEY_3):
			assignedPlayer+=1;
			return
		if(event.keycode==KEY_2):
			assignedPlayer=-1;
			return
		if(event.keycode==KEY_1):
			assignmentMode=true;
			return
	
	
		

	

	var index := playerDevices.find(event.device)

	if index == -1 or index >= playerControllers.size():
		return

	if playerControllers[index] != null:
		playerControllers[index].receiveInput(event)
		get_viewport().set_input_as_handled()


func on_device_disconnect(device:int,connected:bool) ->void:
	var deviceIndex:=playerDevices.find(device);
	if(device!=-1 and connected==false && deviceIndex!=-1):
		playerControllers[deviceIndex].on_device_disconnect();
		playerDevices[deviceIndex]=-1;
		print("Device of player %d disconnected"%deviceIndex);
	


func handleAssignmentMode(event: InputEvent) -> void:
	if not (event is InputEventJoypadButton or event is InputEventKey or event is InputEventMouseButton):
		return

	if not event.pressed:
		return

	if assignedPlayer < 0 or assignedPlayer >= playerDevices.size():
		return

	var existing_player := playerDevices.find(event.device)

	
	if existing_player != -1 and existing_player != assignedPlayer:
		return

	playerDevices[assignedPlayer] = event.device

	print(
		"Assigned device: %d to player %d"
		% [event.device, assignedPlayer]
	)

	assignmentMode = false
	assignedPlayer = -1
	get_viewport().set_input_as_handled()

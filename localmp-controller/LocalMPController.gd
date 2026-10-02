extends Node
class_name LocalMPController


@export var playerControllers:Array[PlayerController]=[null,null,null,null];
@export var playerDevices:Array[int]=[-1,-1,-1,-1];
@export var assignedPlayer:int=-1
@export var assignmentMode:bool=false


func _unhandled_input(event: InputEvent) -> void:
	if not (
		event is InputEventJoypadButton
		or event is InputEventJoypadMotion
	):
		if(event.is_action_pressed("ui_accept")):
			assignmentMode=true;
		elif (event.is_action_pressed("ui_right")):
			assignedPlayer+=1;
		elif(event.is_action_pressed("ui_down")):
			assignedPlayer=-1;
		
		return

	if assignmentMode:
		handleAssignmentMode(event)
		return 

	var index := playerDevices.find(event.device)

	if index == -1 or index >= playerControllers.size():
		return

	if playerControllers[index] != null:
		playerControllers[index].receiveInput(event)
		get_viewport().set_input_as_handled()


func handleAssignmentMode(event: InputEvent) -> void:
	if not (event is InputEventJoypadButton):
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

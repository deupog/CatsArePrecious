extends AnimatedSprite2D

var isMoving:bool=false
var pointA:Vector2
var pointB:Vector2
var destination:Vector2


func on_trigger_broadcasted(body: Node2D, _zone: BroadcastZone2D) -> void:
	if body is CharacterController:
		if body.character_action == CharacterController.CharacterAction.ActivateMovingPlatform and not isMoving:
			isMoving=true;
			if(global_position.distance_to(pointA)<=global_position.distance_to(pointB)):
				destination=pointB;
			else:
				destination=pointA;
			
			



func _ready() -> void:
	play("gg_plat")
	pointA=$PointA.global_position;
	pointB=$PointB.global_position;
	


func _physics_process(delta: float) -> void:
	
	if(global_position.distance_to(destination)<=1.0):
		isMoving=false
		global_position=destination;
	
	if(isMoving):
		(self.get_parent() as Node2D).translate((destination-global_position).normalized()*delta*50.0)
	
	pass

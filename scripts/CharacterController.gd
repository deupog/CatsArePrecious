extends CharacterBody2D
class_name CharacterController

@export var max_speed: float = 120.0
@export var jump_velocity: float = -400.0
@export var use_double_jump: bool = true
@export var push_force: float = 40.0
@export var reverse_gravity: bool = false

enum CharacterAction {
	ReverseGravity,
	BreakBlock,
	ABSwitchPlatform,
	ActivateMovingPlatform,
}

@export var character_action: CharacterAction

@export var  playerController: PlayerController

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite

var inside_zones: Dictionary[BroadcastZone2D, bool] = {}

var just_played_jump_start_anim: bool = false
var just_played_jump_anim: bool = false
var double_jump: bool = false

func on_trigger_broadcasted(body: Node2D, _zone: BroadcastZone2D) -> void:
	print("I SAW, I CAME, I CONQUERED")
	if body is CharacterController:
		if body.character_action == CharacterAction.ReverseGravity:
			reverse_gravity = !reverse_gravity
			animated_sprite.flip_v = reverse_gravity

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	
	if((inside_zones.find_key(true)!=null)and playerController.button3Pressed):
		for k in inside_zones.keys():
			if inside_zones[k]:
				k.broadcast_interaction(self)
	
	
	# 1. Apply gravity when airborne
	velocity += (-get_gravity() * delta) if reverse_gravity else get_gravity() * delta
	up_direction = Vector2(0.0, 1.0) if reverse_gravity else Vector2(0.0, -1.0)

	# 2. Handle Jump (discrete impulse on floor)
	if playerController.button1Pressed and (is_on_floor() or (use_double_jump and not double_jump)):
		velocity.y = jump_velocity
		if not is_on_floor():
			double_jump = true
			
	if playerController.button2Pressed and is_on_floor():
		set_collision_mask_value(1, false)
		await get_tree().create_timer(0.1).timeout
		set_collision_mask_value(1, true)

	# 3. Handle Horizontal Movement
	var direction = playerController.joyStickL.x
	if direction != 0.0:
		velocity.x = direction * max_speed
	else:
		velocity.x = move_toward(velocity.x, 0, max_speed)

	# 4. Animations
	if not is_on_floor():
		# Play jump/fall animation if you have one, or maintain walk/idle
		if velocity.y < 0 and not just_played_jump_start_anim:
			animated_sprite.play("jump_start")
			just_played_jump_start_anim = true
		elif velocity.y >= 0 and not just_played_jump_anim:
			just_played_jump_start_anim = false
			animated_sprite.play("jump_fall")
			just_played_jump_anim = true
	elif just_played_jump_anim:
		animated_sprite.play("jump_end")
		just_played_jump_anim = false
		just_played_jump_start_anim = false
	elif animated_sprite.animation != "jump_end" or not animated_sprite.is_playing():
		double_jump = false
		if velocity.x != 0:
			animated_sprite.play("walk")
		else:
			animated_sprite.play("idle")

	if velocity.x != 0:
		animated_sprite.flip_h = velocity.x < 0
		animated_sprite.position = Vector2(-sign(velocity.x) * abs(animated_sprite.position.x), animated_sprite.position.y)

	move_and_slide()
	
	# 5. Push RigidBody2D objects
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider is RigidBody2D:
			# Push in the direction the character collided against the body
			# -collision.get_normal() points directly into the object
			var push_direction = -collision.get_normal()
			
			# Apply impulse at the point of contact
			collider.apply_impulse(push_direction * push_force, collision.get_position() - collider.global_position)
	

func isInsideLabledZone(label:String,zones:Dictionary[BroadcastZone2D,bool]):
	var result:=false
	for n in zones:
		if(n.label=="Blue" and inside_zones[n]):
			result=true;
	return result;


func on_enter_broadcast_zone(zone: BroadcastZone2D):
	inside_zones[zone] = true
	print("player: on_enter_broadcast_zone")

func on_exit_broadcast_zone(zone: BroadcastZone2D):
	inside_zones[zone] = false
	print("player: on_exit_broadcast_zone")

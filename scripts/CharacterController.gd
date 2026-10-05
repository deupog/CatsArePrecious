extends CharacterBody2D

@export var max_speed: float = 80.0
@export var jump_velocity: float = -400.0


@export var  playerController:PlayerController

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite

var just_played_jump_start_anim: bool = false
var just_played_jump_anim: bool = false

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	# 1. Apply gravity when airborne
	if not is_on_floor():
		velocity += get_gravity() * delta

	# 2. Handle Jump (discrete impulse on floor)
	if playerController.button1Pressed and is_on_floor():
		velocity.y = jump_velocity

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
		if velocity.x != 0:
			animated_sprite.play("walk")
		else:
			animated_sprite.play("idle")

	if velocity.x != 0:
		animated_sprite.flip_h = velocity.x < 0
		animated_sprite.position = Vector2(-sign(velocity.x) * abs(animated_sprite.position.x), animated_sprite.position.y)

	move_and_slide()

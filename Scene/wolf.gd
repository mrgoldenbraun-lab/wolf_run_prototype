extends CharacterBody2D

@onready var wolf_animation: AnimatedSprite2D = $AnimatedSprite2D

@export var MOVEMENT_SPEED: int = 100
@export var JUMP_VELOCITY: int = -320 
var wolf_is_alive: bool
var is_jumping: bool
var is_adjusting_rotation: bool = false

func _ready() -> void:
	wolf_is_alive = true

func _physics_process(delta: float) -> void:	
	if not is_on_floor():
		velocity += get_gravity() * delta
		if is_jumping:
			var rotation_speed := deg_to_rad(720)
			rotate(rotation_speed * delta)
		
	if is_on_floor():
		is_jumping = false
		if abs(rotation) > 0.01:
			is_adjusting_rotation = true
		else:
			rotation = 0.0 # Just for safe
		
		if is_adjusting_rotation:
			var rotate_direction = -sign(rotation)
			var adjusting_rotation_speed := deg_to_rad(900)
			if abs(rotation) <= 0.35: # Snap rotation to 0.0 once the rotation already at a point
				is_adjusting_rotation = false # Stop adjusting after snap
				rotation = 0.0
			else:
				rotate(adjusting_rotation_speed * delta * rotate_direction)
		
		velocity.x = MOVEMENT_SPEED
		wolf_animation.play("Running")
		
		if rotation == 0.0: # No jump when adjusting
			if Input.is_action_just_pressed("ui_accept"):
				is_jumping = true
				velocity.y = JUMP_VELOCITY
				wolf_animation.play("Jumping")
			

	move_and_slide()
	
	
	
		

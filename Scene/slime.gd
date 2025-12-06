extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var area: Area2D = $Area2D
var JUMPING_DISTANCE = -32
var wolf: Node2D = null

func _ready() -> void:
	sprite.set_flip_h(true)
	sprite.frame = 0

func _process(delta: float) -> void:
	# make the slime dissapear after passing the wolf
	var parent = get_parent()
	var target_range: float = 400
	if parent == null:
		pass
	elif parent.has_node("wolf"):
		wolf = parent.get_node("wolf")
		var range: float = abs(global_position.x - wolf.global_position.x)
		if global_position.x < wolf.global_position.x:
			if target_range >= range:
				print("slime succesfully deleted!")
				queue_free()
	
func _on_animated_sprite_2d_frame_changed() -> void:
	# move the hitbox on jumping animation
	var current_frame = sprite.frame
	if current_frame == 4:
		area.position.x += -16
	if current_frame == 6:
		area.position.x += -16
	
func _on_animated_sprite_2d_animation_looped() -> void:
	# make the animation moving continuously
	sprite.position.x += JUMPING_DISTANCE

func _on_area_2d_body_entered(body: Node2D) -> void:
	# make the wolf die when get hit
	if body.is_in_group("wolf"):
		body.wolf_is_alive = false
		get_tree().paused = true

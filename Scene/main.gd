extends Node2D

@onready var slime = preload("res://Scene/slime.tscn")
@onready var wolf: CharacterBody2D = $wolf


func _ready() -> void:
	var slime_instance = slime.instantiate()
	var summon_position = wolf.global_position.x + randi_range(230, 500)
	add_child(slime_instance) 
	slime_instance.position.x = summon_position

func _process(delta: float) -> void:
	var wolf_is_jumping = wolf.is_jumping
	summon_slime()
	
func summon_slime():
	
	if Input.is_action_just_pressed("ui_accept"):
		if wolf.rotation == 0.0:
			var slime_instance = slime.instantiate()
			var summon_position = wolf.global_position.x + randi_range(230, 500)
			add_child(slime_instance) 
			slime_instance.position.x = summon_position

extends Camera2D
@onready var wolf: CharacterBody2D = $"../wolf"

func _process(delta: float) -> void:
	if wolf.wolf_is_alive == true:
		global_position.x = wolf.global_position.x + 50
	else:
		return

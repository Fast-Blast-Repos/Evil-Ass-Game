extends Node2D

@onready var mouse = get_global_mouse_position()

func _process(delta: float) -> void:
	$Icon.position = get_global_mouse_position()
	

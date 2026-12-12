extends Control


var settings = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if settings and not $Main/Settings.visible:
		$Main/Settings.hide()
		$Main/Main.show()
		settings = false
	if Input.is_action_just_pressed("pause"):
		if settings:
			settings = false
			$Main/Main.show()
			$Main/Settings.hide()
		else:
			if get_tree().paused:
				$Main/Main.hide()
				get_tree().paused = false
			else:
				$Main/Main.show()
				get_tree().paused = true


func _on_resume_pressed() -> void:
	$Main/Main.hide()
	get_tree().paused = false


func _on_settings_pressed() -> void:
	settings = true
	$Main/Main.hide()
	$Main/Settings.show()


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_mm_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

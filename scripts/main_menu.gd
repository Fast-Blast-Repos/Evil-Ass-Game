extends Control


var settings = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Music.play_menu()
	get_tree().paused = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if settings and $Main/Settings.visible == false:
		settings = false
		$Main/Main.show()


func _on_play_pressed() -> void:
	$Main/Main.hide()
	$"Main/Level Chooser".show()


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	$Main/Main.show()
	$"Main/Level Chooser".hide()


func _on_1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/level_1.tscn")


func _on_settings_pressed() -> void:
	settings = true
	$Main/Settings.show()
	$Main/Main.hide()

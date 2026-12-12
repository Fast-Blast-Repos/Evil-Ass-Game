extends VBoxContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VBoxContainer/ScrollContainer/VBoxContainer/MusicVolume/HSlider.value = db_to_linear(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Music")))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_music_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), linear_to_db(value))


func _on_back_pressed() -> void:
	hide()

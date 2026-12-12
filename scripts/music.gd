extends Node2D

var current = null
var menu_loop = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func play_menu() -> void:
	if current != "menu":
		$TrackOne.playing = false
		menu_loop = false
		$Menu.play()
		current = "menu"

func play_one() -> void:
	if current != "one":
		$Menu.playing = false
		$MenuLoop.playing = false
		$TrackOne.play()
		current = "one"

func _on_menu_finished() -> void:
	menu_loop = true
	$MenuLoop.play()

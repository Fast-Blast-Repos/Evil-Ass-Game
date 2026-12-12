extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Music.play_one()
	$"World/Secret Layer".show()
	$"World/Secret/secret light".hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()


func die():
	get_tree().paused = true
	$"UI/Control/Main/You Ded".show()


func _on_sign_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$World/Sign/Text.show()


func _on_sign_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		$World/Sign/Text.hide()


func _on_secret_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$"World/Secret Layer".hide()
		$"World/Secret/secret light".show()

func _on_secret_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		$"World/Secret Layer".show()
		$"World/Secret/secret light".hide()

func _on_end_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$"UI/Control/Main/Level Complete".show()
		get_tree().paused = true

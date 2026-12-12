extends CharacterBody2D

var hold = false
var tween = create_tween()
var tween_active = false




func _physics_process(delta: float) -> void:
	if not is_on_floor() and hold == false:
		velocity += get_gravity() * delta
	if hold == true:
		velocity.y = 0
	
	
func _process(delta: float) -> void:
	if hold == true and Input.is_action_pressed("hold") and tween.has_tweeners() == false:
		follow()
	if Input.is_action_just_released("hold"):
		hold = false
	if hold == true:
		$"Mouse detector/CollisionShape2D".scale = Vector2(60,60)
	if hold == false:
		$"Mouse detector/CollisionShape2D".scale = Vector2(1,1)
func follow():
	tween = create_tween()
	tween.tween_property(self, "position", get_global_mouse_position(), 0.1)
	
	

func _on_area_2d_mouse_entered() -> void:
	hold = true
	print(1)





func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.position = position + Vector2(0,40)


func _on_mouse_detector_mouse_exited() -> void:
	hold = false
	print(2)

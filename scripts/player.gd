extends CharacterBody2D
@export var speed = 500
 
func _physics_process(_delta):
	var direction =  Vector2(Input.get_axis("move_left", "move_right"  ),
	 Input.get_axis("move_up", "move_down"  ))
	velocity = direction * speed
	move_and_slide()

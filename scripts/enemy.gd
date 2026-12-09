class_name enemy extends Area2D
signal killed(points)
@export var hp = 1
@export var speed = 150.0
@export var points = 10


func _physics_process(delta):
	
	global_position.y += speed * delta


func die():
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	
	if body is player:
		
		body.die()
		die()


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()


func take_damage(amount):
	hp -= amount
	if hp <= 0:
		killed.emit(points ) 
		
		die()
	

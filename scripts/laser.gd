extends Area2D
@export var speed = 700

func _physics_process(delta):
	global_position.y += -speed * delta


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
	


func _on_area_entered(area: Area2D) -> void:
	if area is enemy:
		area.die()
		queue_free() 
	
  

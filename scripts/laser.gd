extends Area2D
@export var speed: float= 700.0 
@export var damage: int = 1
func _physics_process(delta):
	
	global_position.y += -speed * delta


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
	


func _on_area_entered(area: Area2D) -> void:
	if area is enemy:
		area.take_damage(damage)
		queue_free() 
	
  

class_name player extends CharacterBody2D
@export var speed = 800

 
signal laser_shot(laser_scene, location)
signal killed 


@onready var muz: Marker2D = $muz

var laser_scene = preload("res://scene/laser.tscn")
var shoot_cd := false
var touching:= false
func _input(event):
	if event is InputEventScreenDrag:
		global_position += event.relative
	if event is InputEventScreenTouch:
		touching = event.pressed	

func _process(delta):
	if Input.is_action_pressed("shoot") or touching:	
		if !shoot_cd:
			shoot_cd = true
			shoot()
			await get_tree().create_timer(0.1).timeout
			shoot_cd = false
			
			
func _physics_process(_delta):
	var direction =  Vector2(Input.get_axis("move_left", "move_right"  ),
	 Input.get_axis("move_up", "move_down"  ))
	velocity = direction * speed
	move_and_slide()
	global_position = global_position.clamp(Vector2.ZERO, get_viewport_rect().size)


func shoot():
	laser_shot.emit(laser_scene, muz.global_position) 
	
	
func die():
	killed.emit()
	queue_free()  

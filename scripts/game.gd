extends Node2D
@export var enemy_scene: Array[PackedScene] = []
@onready var spawnposition: Marker2D = $spawnposition
@onready var enemyspawn: Timer = $enemyspawn

@onready var lasercontainer: Node2D = $lasercontainer
@onready var enemy_container: Node2D = $"enemy container"
@onready var hud = $ui/hud


var player = null
var score := 0:
	
	
	
	set(value):
			
		
		score = value
		hud.score = score

func _ready():
	hud.score = 0
	player = get_tree().get_first_node_in_group("player")
	
	assert(player!=null)
	player.global_position = spawnposition.global_position
	player.laser_shot.connect(_on_player_laser_shot)
	
func _process(_delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()	


func _on_player_laser_shot(laser_scene, location):
	var laser = laser_scene.instantiate()
	laser.global_position = location
	lasercontainer.add_child(laser)
	
func _on_enemyspawn_timeout() -> void:
	
	var e = enemy_scene.pick_random().instantiate()
	enemy_container.add_child(e)
	
	var x = randf_range(0, get_viewport_rect().size.x )
	
	e.killed.connect(_on_enemy_killed)
	e.global_position = Vector2(x, 20) 
	

	
func _on_enemy_killed(points):
	score += points

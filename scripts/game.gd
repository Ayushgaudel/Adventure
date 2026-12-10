extends Node2D
@export var enemy_scene: Array[PackedScene] = []
@onready var spawnposition: Marker2D = $spawnposition
@onready var enemyspawn: Timer = $enemyspawn

@onready var lasercontainer: Node2D = $lasercontainer
@onready var enemy_container: Node2D = $"enemy container"
@onready var hud = $ui/hud
@onready var go =$ui/gameover
@onready var background: ParallaxBackground = $Background
@onready var lasersound: AudioStreamPlayer = $sfx/lasersound
  
@onready var die: AudioStreamPlayer = $sfx/die



var player = null
var score := 0:
	
	
	
	set(value):
			
		
		score = value
		hud.score = score
var high_score


var scroll_speed = 100.0



func _ready():
	
	var save_file = FileAccess.open("user://save.data", FileAccess.READ)
	
	hud.score = 0
	player = get_tree().get_first_node_in_group("player") 
	if save_file!=null:
		high_score = save_file.get_32()
	else:
		
		high_score = 0
		save_game( )
	
	
	assert(player!=null)
	player.global_position = spawnposition.global_position
	player.laser_shot.connect(_on_player_laser_shot)
	
	
	player.killed.connect(_on_player_killed)
	
	
	
	
func save_game():
	
	var save_file =  FileAccess.open("user://save.data", FileAccess.WRITE)
	save_file.store_32(high_score )
func _process(delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	elif Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()	
		
	if enemyspawn.wait_time > 0.5:
			enemyspawn.wait_time -= delta*0.01	
	elif enemyspawn.wait_time < 0.1:
		enemyspawn.wait_time =  0.1
		
		
	background.scroll_offset.y += delta * scroll_speed 	
		
		

func _on_player_laser_shot(laser_scene, location):
	var laser = laser_scene.instantiate()
	laser.global_position = location
	lasercontainer.add_child(laser)
	
	lasersound.play()  
	
func _on_enemyspawn_timeout() -> void:
	
	var e = enemy_scene.pick_random().instantiate()
	enemy_container.add_child(e)
	
	var x = randf_range(0, get_viewport_rect().size.x )
	
	e.killed.connect(_on_enemy_killed)
	e.global_position = Vector2(x, 20) 
	

	
func _on_enemy_killed(points):
	score += points
	if score > high_score:
		high_score = score 
	
	
	
	
func _on_player_killed():
	
	die.play()
	go.set_score(score)
	go.set_high_score(high_score)
	save_game() 
	
	await get_tree(). create_timer(0.6).timeout
	
	go.visible = true
	

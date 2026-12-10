extends Control


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()



func set_score(value):
	$Panel/score1.text = "SCORE :" +  str(value)
	
	
	
func set_high_score(value):
	$Panel/highscore.text = "HIGH-SCORE :" +  str(value)
			  

extends Control


@onready var scorelabel: Label = %scorelabel



var score: int = 0:
	
	
	set(value):
		score = value
		scorelabel.text = "SCORE:" + str(value)

	

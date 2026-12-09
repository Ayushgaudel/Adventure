extends Control


@onready var score: Label = %score:

	set(value):
		%score.text = "SCORE : " + str(value)

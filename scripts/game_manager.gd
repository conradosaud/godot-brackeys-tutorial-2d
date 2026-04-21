extends Node

var score = 0

@onready var label: Label = $Label
@onready var sfx: AudioStreamPlayer2D = $SFX
const COIN = preload("uid://mnm1cky7piae")

func add_point():
	score +=1 
	label.text = str(score) + " moedas coletadas"
	
func play_coin():
	sfx.stream = COIN
	sfx.pitch_scale = RandomNumberGenerator.new().randf_range(0.8, 1.2)
	sfx.play()

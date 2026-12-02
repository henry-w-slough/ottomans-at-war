extends AudioStreamPlayer

var SOUNDTRACK: AudioStreamMP3 = preload("res://Assets/soundtrack.mp3")

func _ready() -> void:
	SOUNDTRACK.loop = true
	stream = SOUNDTRACK
	play()

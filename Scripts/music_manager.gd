extends AudioStreamPlayer

var SOUNDTRACK: AudioStreamMP3 = preload("res://Assets/soundtrack.mp3")

func _ready() -> void:
	SOUNDTRACK.loop = true
	playback_type = AudioServer.PLAYBACK_TYPE_STREAM
	stream = SOUNDTRACK
	play()

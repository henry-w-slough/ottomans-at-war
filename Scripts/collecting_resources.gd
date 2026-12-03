extends Node2D

@onready var _peasant_sprite: AnimatedSprite2D = $Peasant

func _ready() -> void:
	var animations: PackedStringArray = _peasant_sprite.sprite_frames.get_animation_names()
	_peasant_sprite.play(animations[randi_range(0, animations.size() - 1)])

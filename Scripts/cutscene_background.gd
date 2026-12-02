extends Node2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	var animations: PackedStringArray = animated_sprite.sprite_frames.get_animation_names()
	animated_sprite.play(animations[randi_range(0, animations.size() - 1)])

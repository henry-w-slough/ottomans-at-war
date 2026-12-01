extends Node2D
class_name UI

@onready var _sprite: Sprite2D = $Sprite2D

var _backgrounds : Dictionary[Globals.Battle, Texture] = {
	Globals.Battle.Byzantine: preload("res://Assets/byzantine.png")
}


func _ready() -> void:
	pass


func set_background(battle: Globals.Battle) -> void:

	match battle:
		Globals.Battle.Byzantine:
			_sprite.texture = _backgrounds[battle]
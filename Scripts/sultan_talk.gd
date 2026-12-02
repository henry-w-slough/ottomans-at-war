extends Node2D

@export var dialogue: DialogueResource
@export var dialogue_cue: String = "start"

@onready var _sultan_sprite: AnimatedSprite2D = $SultanSprite
@onready var _background_sprite: AnimatedSprite2D = $BackgroundSprite

func _ready() -> void:
	var animations: PackedStringArray = _background_sprite.sprite_frames.get_animation_names()
	_background_sprite.play(animations[randi_range(0, animations.size() - 1)])
	match Globals.BATTLE_NUM:
		0:
			_sultan_sprite.play("osman_1")
		1:
			_sultan_sprite.play("mehmed_2")
		_:
			push_error("SultanTalk: No sultan sprite configured for battle %d" % Globals.BATTLE_NUM)
	DialogueManager.show_dialogue_balloon(dialogue, dialogue_cue)

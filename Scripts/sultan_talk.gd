extends Node2D

@export var dialogue: DialogueResource
@export var dialogue_cue: String = "start"

@onready var _sultan_sprite: AnimatedSprite2D = $SultanSprite
@onready var _background_sprite: AnimatedSprite2D = $BackgroundSprite

func _ready() -> void:
	match Globals.BATTLE_NUM:
		0:
			_sultan_sprite.play("osman_1")
			_background_sprite.play("bursa_grand_mosque")
		1:
			_sultan_sprite.play("mehmed_2")
			_background_sprite.play("topkapi_palace")
		_:
			push_error("SultanTalk: No sultan sprite configured for battle %d" % Globals.BATTLE_NUM)

	var dialogue_to_show: DialogueResource = dialogue
	if Globals.BATTLE_NUM == 1:
		dialogue_to_show = load("res://Dialogue/sultan_talk_2.dialogue") as DialogueResource
	if dialogue_to_show == null:
		push_error("SultanTalk: No dialogue resource configured for battle %d" % Globals.BATTLE_NUM)
		return

	DialogueManager.show_dialogue_balloon(dialogue_to_show, dialogue_cue)

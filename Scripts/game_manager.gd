extends Node

enum State {
	SultanTalk,
	CollectingResources,
	CollectingTaxes,
	War,
	End
}


@export var _state: State = State.SultanTalk

var _dialogue_is_over: bool = true


func _ready() -> void:
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)


func _process(_delta: float) -> void:
	if not _dialogue_is_over:
		return

	match _state:

		State.SultanTalk:
			SceneManager.change_scene("Scenes/sultan_talk.tscn")
			_dialogue_is_over = false
			_state = State.CollectingResources
			return

		State.CollectingResources:
			SceneManager.change_scene("Scenes/collecting_resources.tscn")
			_dialogue_is_over = false
			SceneManager.start_dialogue("Dialogue/collecting_resources.dialogue")
			_state = State.CollectingTaxes
			return

		State.CollectingTaxes:
			SceneManager.change_scene("Scenes/collecting_taxes.tscn")
			_dialogue_is_over = false
			SceneManager.start_dialogue("Dialogue/collecting_taxes.dialogue")
			_state = State.War
			return

		State.War:
			if Globals.BATTLE_NUM == 1:
				_state = State.End
				return
			Globals.BATTLE_NUM += 1
			_state = State.SultanTalk

		State.End:
			SceneManager.change_scene("Scenes/end.tscn")


func _on_dialogue_ended(_resource: DialogueResource) -> void:
	_dialogue_is_over = true
	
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
var _is_advancing_state: bool = false
var _war_scene_active: bool = false


func _ready() -> void:
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)


func _process(_delta: float) -> void:

	if Globals.WAR_OVER == false:
		return

	match _state:

		State.SultanTalk:
			_dialogue_is_over = false
			await SceneManager.change_scene("Scenes/sultan_talk.tscn")
			_state = State.CollectingResources

		State.CollectingResources:
			_dialogue_is_over = false
			await SceneManager.change_scene("Scenes/collecting_resources.tscn")
			SceneManager.start_dialogue("Dialogue/collecting_resources.dialogue")
			_state = State.CollectingTaxes

		State.CollectingTaxes:
			_dialogue_is_over = false
			await SceneManager.change_scene("Scenes/collecting_taxes.tscn")
			SceneManager.start_dialogue("Dialogue/collecting_taxes.dialogue")
			_state = State.War

		State.War:
			_dialogue_is_over = false
			if Globals.BATTLE_NUM == 2:
				_state = State.End
				await SceneManager.change_scene("Scenes/end.tscn")
			else:
				await SceneManager.change_scene("Scenes/war.tscn")
			Globals.BATTLE_NUM += 1

		State.End:
			_dialogue_is_over = false
			await SceneManager.change_scene("Scenes/end.tscn")

	_is_advancing_state = false


func _on_dialogue_ended(_resource: DialogueResource) -> void:
	_dialogue_is_over = true
	
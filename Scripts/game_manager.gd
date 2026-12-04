extends Node

enum State {
	SultanTalk,
	CollectingResources,
	CollectingTaxes,
	War,
	End
}

const MAX_BATTLES := 1

var _state: State = State.SultanTalk
var _dialogue_is_over := true
var _is_advancing_state := false
var _war_scene_active := false
var _is_finished := false


func _ready() -> void:
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)


func _process(_delta: float) -> void:
	if _is_advancing_state or _is_finished or not _dialogue_is_over:
		return

	if _state == State.War and _war_scene_active and not Globals.WAR_OVER:
		return

	_is_advancing_state = true
	await _advance_state()
	_is_advancing_state = false


func _advance_state() -> void:
	match _state:
		State.SultanTalk:
			_dialogue_is_over = false
			await SceneManager.change_scene("Scenes/sultan_talk.tscn")
			_state = State.CollectingResources

		State.CollectingResources:
			_dialogue_is_over = false
			await SceneManager.change_scene("Scenes/collecting_resources.tscn")
			var resources_dialogue := "Dialogue/collecting_resources.dialogue"
			if Globals.BATTLE_NUM >= MAX_BATTLES:
				resources_dialogue = "Dialogue/collecting_resources_2.dialogue"
			SceneManager.start_dialogue(resources_dialogue)
			if Globals.BATTLE_NUM >= MAX_BATTLES:
				_state = State.End
			else:
				_state = State.CollectingTaxes

		State.CollectingTaxes:
			_dialogue_is_over = false
			await SceneManager.change_scene("Scenes/collecting_taxes.tscn")
			SceneManager.start_dialogue("Dialogue/collecting_taxes.dialogue")
			_state = State.War

		State.War:
			if _war_scene_active:
				_war_scene_active = false
				Globals.BATTLE_NUM += 1
				_state = State.SultanTalk
			elif Globals.BATTLE_NUM >= MAX_BATTLES:
				_state = State.End
			else:
				_war_scene_active = true
				Globals.WAR_OVER = false
				await SceneManager.change_scene("Scenes/war.tscn")

		State.End:
			await SceneManager.change_scene("Scenes/end.tscn")
			_is_finished = true
			get_tree().quit()


func _on_dialogue_ended(_resource: DialogueResource) -> void:
	_dialogue_is_over = true

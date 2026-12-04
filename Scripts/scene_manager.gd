extends Node

signal transition_finished

const TRANSITION_DURATION := 0.4

var _transition_rect: ColorRect
var _is_changing_scene := false


func _ready() -> void:
	var canvas_layer := CanvasLayer.new()
	canvas_layer.layer = 100
	add_child(canvas_layer)

	_transition_rect = ColorRect.new()
	_transition_rect.color = Color(0, 0, 0, 0)
	_transition_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_transition_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	canvas_layer.add_child(_transition_rect)


func change_scene(path: String) -> void:
	if _is_changing_scene:
		push_warning("SceneManager: Ignoring scene change while a transition is in progress")
		return
	var resource_path := _resolve_resource_path(path)
	if not ResourceLoader.exists(resource_path):
		push_warning("Scene Manager: Attempted to change scene to non-real path: " + resource_path)
		return

	_is_changing_scene = true
	await _fade_to_black()

	var error := get_tree().change_scene_to_file(resource_path)
	if error != OK:
		push_error("SceneManager: Failed to change scene to %s: %s" % [resource_path, error_string(error)])
		await _fade_from_black()
		_finish_transition()
		return

	await get_tree().process_frame
	await _fade_from_black()
	_finish_transition()


func start_dialogue(dialogue_path: String, dialogue_cue: String = "start") -> void:
	var resource_path := _resolve_resource_path(dialogue_path)
	if not ResourceLoader.exists(resource_path):
		push_error("SceneManager: Attempted to set dialogue to nonexistent path: " + resource_path)
		return

	if _is_changing_scene:
		await transition_finished

	DialogueManager.show_dialogue_balloon(load(resource_path), dialogue_cue)


func _resolve_resource_path(path: String) -> String:
	if path.begins_with("res://") or path.begins_with("uid://"):
		return path
	return "res://" + path.trim_prefix("/")


func _finish_transition() -> void:
	_is_changing_scene = false
	transition_finished.emit()


func _fade_to_black() -> void:
	_transition_rect.mouse_filter = Control.MOUSE_FILTER_STOP
	var tween := create_tween()
	tween.tween_property(_transition_rect, "color", Color.BLACK, TRANSITION_DURATION)
	await tween.finished


func _fade_from_black() -> void:
	var tween := create_tween()
	tween.tween_property(_transition_rect, "color", Color(0, 0, 0, 0), TRANSITION_DURATION)
	await tween.finished
	_transition_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE

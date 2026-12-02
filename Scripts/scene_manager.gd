extends Node


func change_scene(path: String) -> void:

	if not FileAccess.file_exists(path):
		push_warning("Scene Manager: Attempted to change scene to non-real path: "+path)
		return
		
	get_tree().change_scene_to_file(path)


func start_dialogue(dialogue_path: String, dialogue_cue: String = "start") -> void:

	if not FileAccess.file_exists(dialogue_path):
		push_error("SceneManager: Attempted to set dialogue to nonexistent path: "+dialogue_path)
		return

	DialogueManager.show_dialogue_balloon(load(dialogue_path), dialogue_cue)

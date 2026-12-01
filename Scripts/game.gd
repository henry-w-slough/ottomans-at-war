extends Node2D


@export var ui: UI = null


func _process(delta: float) -> void:
	ui.set_background(Globals.Battle.Byzantine)

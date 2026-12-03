extends CharacterBody2D

@export var signal_name: StringName = &"button_pressed"
@export var label_text: String = "Send Troops"

@onready var _label: Label = $Label


func _ready() -> void:
	_label.text = label_text

	if signal_name.is_empty():
		push_error("Button: signal_name must not be empty")
		return
	if has_signal(signal_name):
		push_error("Button: signal '%s' already exists" % signal_name)
		return

	add_user_signal(signal_name)
	input_event.connect(_on_input_event)


func _on_input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		emit_signal(signal_name)
		get_viewport().set_input_as_handled()

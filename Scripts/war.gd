extends Node2D

const ACTION_ANIMATION_DURATION := 1.0

@onready var _background_sprite: AnimatedSprite2D = $BackgroundSprite
@onready var _action_sprite: AnimatedSprite2D = $Camera2D/ActionSprite

var _action_reset_timer: Timer

func _ready() -> void:

	_action_reset_timer = Timer.new()
	_action_reset_timer.one_shot = true
	_action_reset_timer.timeout.connect(_reset_action_animation)
	add_child(_action_reset_timer)
	_action_sprite.visible = false

	if Globals.BATTLE_NUM == 0:
		_background_sprite.play("constantinople")
	if Globals.BATTLE_NUM == 1:
		_background_sprite.play("byzantine")

	_connect_button_signal("EndBattleButton", _on_end_war)
	_connect_button_signal("SendGunmanButton", _on_gunman)
	_connect_button_signal("ShootCannonButton", _on_cannon)


func _connect_button_signal(button_path: NodePath, handler: Callable) -> void:
	var button: Node = get_node(button_path)
	var button_signal: StringName = StringName(button.get("signal_name"))
	if not button.has_signal(button_signal):
		push_error("War: Button at %s does not define signal '%s'" % [button_path, button_signal])
		return
	button.connect(button_signal, handler)


func _on_end_war() -> void:
	Globals.WAR_OVER = true


func _on_gunman() -> void:
	_play_action_animation("gunman")


func _on_cannon() -> void:
	_play_action_animation("cannon")


func _play_action_animation(animation: StringName) -> void:
	_action_sprite.visible = true
	_action_sprite.play(animation)
	_action_reset_timer.start(ACTION_ANIMATION_DURATION)


func _reset_action_animation() -> void:
	_action_sprite.visible = false

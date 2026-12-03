extends Node2D

@onready var _background_sprite: AnimatedSprite2D = $BackgroundSprite
@onready var _action_sprite: AnimatedSprite2D = $Camera2D/ActionSprite

func _ready() -> void:
	if Globals.BATTLE_NUM == 1:
		_background_sprite.play("constantinople")
	else:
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
	_action_sprite.play("gunman")


func _on_cannon() -> void:
	_action_sprite.play("cannon")

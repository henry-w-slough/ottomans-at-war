extends Node2D

const ACTION_ANIMATION_DURATION := 1.0
const ACTION_SOUND_INTERVAL := 3.0

@onready var _background_sprite: AnimatedSprite2D = $BackgroundSprite
@onready var _action_sprite: AnimatedSprite2D = $Camera2D/ActionSprite

var _action_reset_timer: Timer
var _action_sound_timer: Timer
var _action_audio_player: AudioStreamPlayer

func _ready() -> void:
	_action_reset_timer = Timer.new()
	_action_reset_timer.one_shot = true
	_action_reset_timer.timeout.connect(_reset_action_animation)
	add_child(_action_reset_timer)

	_action_sound_timer = Timer.new()
	_action_sound_timer.wait_time = ACTION_SOUND_INTERVAL
	_action_sound_timer.timeout.connect(_play_action_sound)
	add_child(_action_sound_timer)

	_action_audio_player = AudioStreamPlayer.new()
	add_child(_action_audio_player)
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
	_action_sound_timer.stop()
	_action_audio_player.stop()
	Globals.WAR_OVER = true


func _on_gunman() -> void:
	_play_action_animation("gunman")
	_start_action_sound("res://Assets/gunman.mp3")


func _on_cannon() -> void:
	_play_action_animation("cannon")
	_start_action_sound("res://Assets/cannon.mp3")


func _play_action_animation(animation: StringName) -> void:
	_action_sprite.visible = true
	_action_sprite.play(animation)
	_action_reset_timer.start(ACTION_ANIMATION_DURATION)


func _reset_action_animation() -> void:
	_action_sprite.visible = false


func _start_action_sound(sound_path: String) -> void:
	var sound := load(sound_path) as AudioStreamMP3
	if sound == null:
		push_error("War: Failed to load action sound at %s" % sound_path)
		_action_sound_timer.stop()
		_action_audio_player.stop()
		return

	_action_audio_player.stream = sound
	_action_audio_player.play()
	_action_sound_timer.start()


func _play_action_sound() -> void:
	_action_audio_player.play()

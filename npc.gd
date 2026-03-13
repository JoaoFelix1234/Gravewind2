# =========================
# NPC1.gd (FULL SCRIPT) - CHUCK / NPC1
# Freeze on talk
# Unfreeze on:
#   - find_brother (quest)
#   - end_talk (okay/exit)
# Allows talking again immediately after okay (no need to leave area)
# =========================
extends CharacterBody2D

const SPEED := 30.0
enum { IDLE, NEW_DIR, MOVE }

var current_state: int = IDLE
var dir: Vector2 = Vector2.RIGHT

var is_roaming := true
var is_chatting := false
var player_in_area := false
var leaving := false

var player: CharacterBody2D = null

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var interact_label: Label = $chat_detection/CollisionShape2D/InteractLabel

func _ready() -> void:
	randomize()
	Dialogic.signal_event.connect(_on_dialogic_signal)
	interact_label.visible = false

func _process(delta: float) -> void:
	if leaving:
		anim.play("up-walk")
		position.y -= SPEED * delta
		return

	# Start dialogue
	if player_in_area and !is_chatting and Input.is_action_just_pressed("interact"):
		run_dialogue("chuckGiving")

	# Anim
	if is_chatting:
		anim.play("idle")
	elif current_state == IDLE or current_state == NEW_DIR:
		anim.play("idle")
	elif current_state == MOVE and is_roaming:
		if dir.x < 0:
			anim.play("w-walk")
		elif dir.x > 0:
			anim.play("e-walk")

	# Roam
	if is_roaming and !is_chatting:
		match current_state:
			IDLE:
				pass
			NEW_DIR:
				dir = choose([Vector2.RIGHT, Vector2.LEFT])
			MOVE:
				move_roam(delta)

func run_dialogue(timeline_name: String) -> void:
	if is_chatting:
		return
	if player == null:
		return

	is_chatting = true
	is_roaming = false

	_freeze_player()
	Dialogic.start(timeline_name)

func _freeze_player() -> void:
	if player == null:
		return

	player.velocity = Vector2.ZERO
	player.set("can_move", false)

	player.set_physics_process(false)
	player.set_process_input(false)
	player.set_process_unhandled_input(false)

func _unfreeze_player() -> void:
	if player == null:
		return

	player.set_physics_process(true)
	player.set_process_input(true)
	player.set_process_unhandled_input(true)

	player.set("can_move", true)
	player.velocity = Vector2.ZERO

func _on_dialogic_signal(arg: String) -> void:
	if arg == "find_brother":
		_unfreeze_player()

		leaving = true
		is_roaming = false
		is_chatting = false
		interact_label.visible = true


		# OPTIONAL: show Rowan
		var rowan = get_tree().get_first_node_in_group("Rowan")
		if rowan:
			rowan.visible = true
			var col = rowan.get_node_or_null("CollisionShape2D")
			if col:
				col.disabled = false
		return

	if arg == "end_talk":
		_unfreeze_player()
		is_chatting = false
		if !leaving:
			is_roaming = true

		# KEY FIX: if player is still in range, let them talk again immediately
		player_in_area = true
		return

func choose(array: Array) -> Variant:
	array.shuffle()
	return array.front()

func move_roam(delta: float) -> void:
	position += dir * SPEED * delta

func _on_timer_timeout() -> void:
	$Timer.wait_time = choose([0.5, 1.0, 1.5])
	current_state = choose([IDLE, NEW_DIR, MOVE])

func _on_chat_detection_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		player_in_area = true
		player = body as CharacterBody2D
		interact_label.visible = true


func _on_chat_detection_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		player_in_area = false
		interact_label.visible = false

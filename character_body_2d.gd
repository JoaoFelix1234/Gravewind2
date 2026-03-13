extends CharacterBody2D

@export var speed: float = 60.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var lantern_light: PointLight2D = $LanternLight

var last_facing := "down"
var is_attacking := false
var can_move := true
var can_attack := false

var has_lantern := false
var lantern_on := false

var move_dir := Vector2.ZERO


@export var inventory: Inventory

func unlock_attack():
	can_attack = true
	can_move = true
	print("attack unlocked")
	
func _ready() -> void:
	anim.animation_finished.connect(_on_animation_finished)
	$AnimatedSprite2D.play("idle")

func pickup_lantern() -> void:
	has_lantern = true

func _input(event: InputEvent) -> void:
	if !can_move:
		return

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if !can_attack or is_attacking:
			return
		is_attacking = true
		velocity = Vector2.ZERO
		anim.play("attack_" + last_facing)

	if event.is_action_pressed("toggle_lantern"):
		if !has_lantern:
			return
		lantern_on = !lantern_on
		lantern_light.enabled = lantern_on

func _physics_process(delta: float) -> void:
	if !can_move:
		velocity = Vector2.ZERO
		move_and_slide()
		anim.stop()
		is_attacking = false
		return

	if move_dir == Vector2.ZERO:
		if Input.is_action_pressed("ui_up"):
			move_dir = Vector2.UP
		elif Input.is_action_pressed("ui_down"):
			move_dir = Vector2.DOWN
		elif Input.is_action_pressed("ui_left"):
			move_dir = Vector2.LEFT
		elif Input.is_action_pressed("ui_right"):
			move_dir = Vector2.RIGHT
	else:
		if move_dir == Vector2.LEFT and not Input.is_action_pressed("ui_left"):
			move_dir = _get_held_direction()
		elif move_dir == Vector2.RIGHT and not Input.is_action_pressed("ui_right"):
			move_dir = _get_held_direction()
		elif move_dir == Vector2.UP and not Input.is_action_pressed("ui_up"):
			move_dir = _get_held_direction()
		elif move_dir == Vector2.DOWN and not Input.is_action_pressed("ui_down"):
			move_dir = _get_held_direction()

	if move_dir != Vector2.ZERO and !is_attacking:
		if move_dir == Vector2.RIGHT:
			last_facing = "right"
		elif move_dir == Vector2.LEFT:
			last_facing = "left"
		elif move_dir == Vector2.DOWN:
			last_facing = "down"
		elif move_dir == Vector2.UP:
			last_facing = "up"

	if is_attacking:
		velocity = Vector2.ZERO
	else:
		velocity = move_dir * speed

	move_and_slide()

	if is_attacking:
		return

	if move_dir == Vector2.ZERO:
		anim.stop()
	else:
		if move_dir == Vector2.RIGHT:
			anim.play("walk_right")
		elif move_dir == Vector2.LEFT:
			anim.play("walk_left")
		elif move_dir == Vector2.DOWN:
			anim.play("walk_down")
		elif move_dir == Vector2.UP:
			anim.play("walk_up")

func _get_held_direction() -> Vector2:
	if Input.is_action_pressed("ui_up"):
		return Vector2.UP
	if Input.is_action_pressed("ui_down"):
		return Vector2.DOWN
	if Input.is_action_pressed("ui_left"):
		return Vector2.LEFT
	if Input.is_action_pressed("ui_right"):
		return Vector2.RIGHT
	return Vector2.ZERO

func _on_animation_finished() -> void:
	if anim.animation.begins_with("attack_"):
		is_attacking = false

extends Node2D

@onready var pickup_area: Area2D = $PickupArea
@onready var interact_label: Label = $PickupArea/CollisionShape2D/InteractLabel

var player_in_range := false
var player_ref: Node = null

func _ready() -> void:
	interact_label.visible = false
	pickup_area.body_entered.connect(_on_body_entered)
	pickup_area.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		player_in_range = true
		player_ref = body
		interact_label.visible = true

func _on_body_exited(body: Node) -> void:
	if body == player_ref:
		player_in_range = false
		player_ref = null
		interact_label.visible = false

func _process(_delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"):
		interact_label.visible = false
		player_ref.call("pickup_lantern")
		queue_free()

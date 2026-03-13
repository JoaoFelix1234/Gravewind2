extends CharacterBody2D

var player_in_area = false
var rowan_done := false

func _ready():
	visible = false
	#Cant walk into it when hidden
	$CollisionShape2D.disabled = true
	#receive signal
	Dialogic.signal_event.connect(DialogicSignal)
	$chat_detection/InteractLabel.visible = false

func _process(delta):
	if player_in_area:
		if Input.is_action_just_pressed("e"):
			if !rowan_done:
				run_dialogue("rowanGiving")   
			else:
				run_dialogue("rowanSkeleton")
			
func run_dialogue(dialogue_string):
	Dialogic.start(dialogue_string)
	
func _on_chat_detection_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_area = true
		$chat_detection/InteractLabel.visible = true

func _on_chat_detection_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_area = false
		$chat_detection/InteractLabel.visible = false

func DialogicSignal(arg: String) -> void:
	if arg == "skeleton":
		var players := get_tree().get_nodes_in_group("player")
		rowan_done = true
		for p in players:
			if p.has_method("unlock_attack"):
				###########CAN NOW USE SPEAR##########
				p.unlock_attack()
				return

	# Get all nodes in "player" group and pick the one that has unlock_attack()
	#var players := get_tree().get_nodes_in_group("player")
	#for p in players:
		#if p.has_method("unlock_attack"):
			#p.unlock_attack()
			#return
	

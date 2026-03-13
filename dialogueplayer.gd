
extends Control
#
##Export the script
#@export_file("*.json") var d_file
##Put into a list
#var dialogue = []
##know how far we are in dialogue
#var current_dialogue_id  = 0
#
#func _ready():
	#start()
	#
#func start():
	#dialogue = load_dialogue()
	#current_dialogue_id = -1
	##Calls next array (0) so very first line
	#next_script()
#
#func load_dialogue():
	##drag dialogue 
	#var file = FileAccess.open("res://dialogue/worker_dialogueu.txt", FileAccess.READ)
	#var content = JSON.parse_string(file.get_as_text())
	#return content
#
##able to go through dialogue
#func _input(event):
	#if event.is_action_pressed('ui_accept'):
		#next_script()
	#
	#
	#
	#
#func next_script():
	#current_dialogue_id += 1
	#if current_dialogue_id >= len(dialogue):
		#return
	##takes name from whatever is in the script, takes very first tem and name
	#$NinePatchRect/Name.text = dialogue[current_dialogue_id]['name']
	#$NinePatchRect/Name.text = dialogue[current_dialogue_id]['text']

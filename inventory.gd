extends Control

@onready var inventory_panel = $InventoryPanel
@onready var hotbar = $Hotbar
@onready var slot1 = $Hotbar/Slot
@onready var inventory: Inventory = preload("res://inventory/playerInventory.tres")
#var lantern_texture = preload("res://Lantern.png")
signal opened
signal closed

@onready var Slot: Array = $Hotbar.get_children()

func update():
	for i in range(min(inventory.items.size(), Slot.size())):
		Slot[i].update(inventory.items[i])

func _ready() -> void:
	update()
	inventory_panel.visible = false

	for slot in hotbar.get_children():
		slot.slot_clicked.connect(_on_slot_clicked)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_inventory"):
		inventory_panel.visible = true
		opened.emit()
	
	if event.is_action_released("ui_inventory"):
		inventory_panel.visible = false
		closed.emit()

func refresh_hotbar() -> void:
	print("refresh_hotbar called")


func _on_slot_clicked(slot) -> void:
	print("clicked slot:", slot.name)


func _on_closed() -> void:
	get_tree().paused = false


func _on_opened() -> void:
	get_tree().paused = true

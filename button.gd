extends Button

@export var item_name: String = ""
@export var item_icon: Texture2D

@onready var icon_rect = $Icon

func _ready() -> void:
	update_slot()
	pressed.connect(_on_pressed)

func update_slot() -> void:
	if item_icon:
		icon_rect.texture = item_icon
		icon_rect.visible = true
	else:
		icon_rect.texture = null
		icon_rect.visible = false

func _on_pressed() -> void:
	print("Clicked slot:", name, " item:", item_name)

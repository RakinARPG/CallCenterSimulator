extends Control

@onready var resolved_label = $VBoxContainer/ResolvedLabel
@onready var complaints_label = $VBoxContainer/ComplaintsLabel
@onready var message_label = $VBoxContainer/MessageLabel
@onready var retry_btn = $VBoxContainer/RetryBtn

func _ready():
	resolved_label.text = "Resueltas: " + str(GameData.resolved)
	complaints_label.text = "Reclamos: " + str(GameData.complaints)
	message_label.text = _supervisor_message()
	retry_btn.pressed.connect(_on_retry)

func _supervisor_message() -> String:
	if GameData.complaints >= 4:
		return "El supervisor pide hablar contigo mañana."
	elif GameData.complaints >= 2:
		return "Rendimiento aceptable. Por ahora."
	else:
		return "Buen turno. Mañana serán 10 llamadas."

func _on_retry():
	GameData.call_number = 0
	GameData.resolved = 0
	GameData.complaints = 0
	get_tree().change_scene_to_file("res://scenes/call_screen.tscn")

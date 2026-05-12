extends Node

enum State { IDLE, RINGING, IN_CALL, ENDING }
var state: State = State.IDLE

var patience: float = 100.0
var drain_rate: float = 8.0

@onready var patience_bar = $"../HUD/PatienceBar"
@onready var client_context = $"../PCScreen/ClientContext"
@onready var hang_up_btn = $"../PCScreen/HangUpBtn"
@onready var call_number_label = $"../HUD/CallNumberLabel"
@onready var client_name_label = $"../HUD/ClientNameLabel"
@onready var status_label = $"../HUD/StatusLabel"

var ring_timer: Timer

func _ready():
	hang_up_btn.pressed.connect(_on_hang_up_pressed)
	hang_up_btn.visible = false
	ring_timer = Timer.new()
	ring_timer.wait_time = 2.0
	ring_timer.one_shot = true
	ring_timer.timeout.connect(_start_call)
	add_child(ring_timer)
	_next_call()

func _next_call():
	if GameData.call_number >= GameData.max_calls:
		_end_shift()
		return
	state = State.RINGING
	status_label.text = "*** LLAMADA ENTRANTE ***"
	call_number_label.text = "Llamada " + str(GameData.call_number + 1) + "/8"
	ring_timer.start()

func _start_call():
	state = State.IN_CALL
	var call = GameData.get_current_call()
	patience = call.patience
	patience_bar.value = patience
	patience_bar.max_value = call.patience
	client_name_label.text = "Cliente: " + call.client
	client_context.text = "[b]Problema:[/b] " + call.problem
	hang_up_btn.visible = true
	status_label.text = "En llamada..."

func _physics_process(delta):
	if state != State.IN_CALL:
		return
	patience -= delta * drain_rate
	patience_bar.value = patience
	if patience <= 0:
		_call_failed()

func _on_hang_up_pressed():
	if state != State.IN_CALL:
		return
	state = State.ENDING
	GameData.resolved += 1
	status_label.text = "Llamada resuelta."
	hang_up_btn.visible = false
	_finish_call()

func _call_failed():
	state = State.ENDING
	GameData.complaints += 1
	status_label.text = "RECLAMO GENERADO."
	hang_up_btn.visible = false
	_finish_call()

func _finish_call():
	GameData.next_call()
	await get_tree().create_timer(2.0).timeout
	_next_call()

func _end_shift():
	status_label.text = "Fin del turno."
	get_tree().change_scene_to_file("res://score_card.tscn")

extends Node

var call_number: int = 0
var max_calls: int = 8
var client_patience: float = 100.0
var complaints: int = 0
var resolved: int = 0
var agent_stress: float = 0.0

var calls_data = [
	{
		"client": "Sr. Martínez",
		"problem": "Lleva 5 días sin internet. El técnico fue y dijo que 'quedó bien'.",
		"patience": 60.0
	},
	{
		"client": "Sra. Rojas",
		"problem": "Le están cobrando un servicio que canceló hace 3 meses.",
		"patience": 45.0
	},
	{
		"client": "Don Pedro",
		"problem": "La velocidad contratada es 100MB pero recibe 8MB.",
		"patience": 80.0
	},
	{
		"client": "Usuario anónimo",
		"problem": "Solo dice 'saben lo que hacen' y no habla más.",
		"patience": 30.0
	}
]

func get_current_call() -> Dictionary:
	if call_number < calls_data.size():
		return calls_data[call_number]
	return {"client": "---", "problem": "No hay más llamadas.", "patience": 100.0}

func next_call():
	call_number += 1
	client_patience = 100.0

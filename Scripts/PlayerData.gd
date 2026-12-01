extends Node

var available_spaces: Array
var spins: Dictionary
var money: int = 0

var round: int = 0

var cur_slot: int = 0

var tutorial: bool = true

var copy: bool = false

## 1 - new hire 2 - senior 3 - clown
var main_char: int = 0
var cur_char: Char

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func save_data() -> Dictionary:
	return {
		
	}
	
func load_data(data: Dictionary):
	pass

func reset_data():
	pass

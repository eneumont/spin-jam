extends Control

@onready var map = $"../../SpaceManager"
@onready var room = $"../../Backgrounds/Room"

func room_pause(pause: bool = true):
	room.process_mode = Node.PROCESS_MODE_DISABLED if pause else Node.PROCESS_MODE_INHERIT

func map_pause(pause: bool = true):
	map.process_mode = Node.PROCESS_MODE_DISABLED if pause else Node.PROCESS_MODE_INHERIT

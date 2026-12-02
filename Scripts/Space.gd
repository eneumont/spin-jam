extends Node2D
class_name Space

enum Type {
	START, FIGHT, ELITE_FIGHT, BOSS_FIGHT,
	EVENT, RANDOM, SPIN, TREASURE,
	TELEPORT, END, SHOP,
}

class Data:
	var bgTex: Texture
	var tp_pos: Vector3
	var dialogue: Array
	var options: Array
	var enemy_list: Array
	var item_list: Array
	
	##e.g. "bg": texture
	func _init(keys: Dictionary) -> void:
		for k in keys.keys():
			match k:
				"bg":
					bgTex = keys[k]
				"tp":
					tp_pos = keys[k]
				"enemy":
					enemy_list = keys[k]
				"item":
					item_list = keys[k]

var space_type: Type
var data: Data

var marker: Marker
var visited: bool = false

var manager

func setup(type: Type, new_data: Data, mark: Marker):
	space_type = type
	data = new_data
	mark.assign_space(self)
	position = marker.position
	
	$Sprite.texture = load("res://Textures/Circles/" + Type.keys()[space_type].to_lower() + "_circle.png")
	$Area2D.input_event.connect(click)

func activate():
	visited = true 
	
	match space_type:
		Type.START:
			manager.changeRoom(Room.RoomType.START)
		Type.FIGHT, Type.ELITE_FIGHT, Type.BOSS_FIGHT:
			manager.changeRoom(Room.RoomType.FIGHT)
		Type.EVENT:
			manager.changeRoom(Room.RoomType.EVENT)
		Type.RANDOM:
			pass
		Type.SPIN:
			manager.changeRoom(Room.RoomType.SPIN)
		Type.TREASURE:
			manager.changeRoom(Room.RoomType.TREASURE)
		Type.TELEPORT:
			manager.changeRoom(Room.RoomType.TELEPORT)
		Type.END:
			manager.changeRoom(Room.RoomType.END)
		Type.SHOP:
			manager.changeRoom(Room.RoomType.SHOP)

func fight():
	pass

func click(view: Node, evt: InputEvent, idx: int):
	if evt is InputEventMouseButton and evt.is_released():
		if PlayerData.available_spaces.has(self):
			manager.move_player(position)
			PlayerData.available_spaces = marker.available_Neighbors.values().map(func(mark): return mark.space)
			if !visited:
				activate()

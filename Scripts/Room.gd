extends AnimatedSprite2D
class_name Room

enum RoomType {
	DEFAULT, START, FIGHT, 
	EVENT, SPIN, TREASURE, 
	TELEPORT, END, SHOP
}

enum OptionType {
	LEVEL_UP, LEVEL_DOWN,
	MONEY_UP, MONEY_DOWN,
	STAT_UP, STAT_DOWN,
	RANDOM_BOON, CERTAIN_BOON,
	RANDOM_BITTERSWEET, CERTAIN_BITTERSWEET,
	RANDOM_ITEM, CERTAIN_ITEM,
}

var room_type: RoomType = RoomType.DEFAULT

func set_room():
	for n in get_children():
		n.visible = n.name == RoomType.find_key(room_type).capitalize()
	
	match room_type:
		RoomType.DEFAULT:
			default()
		RoomType.START:
			start()
		RoomType.FIGHT:
			fight()
		RoomType.EVENT:
			event()

func default():
	pass
	
func start():
	var options
	match PlayerData.round:
		1:
			options = [OptionType.LEVEL_UP, OptionType.STAT_UP, OptionType.MONEY_UP, 
			OptionType.RANDOM_BOON, OptionType.RANDOM_BITTERSWEET, OptionType.RANDOM_ITEM,
			OptionType.CERTAIN_BOON, OptionType.CERTAIN_BITTERSWEET, OptionType.CERTAIN_ITEM]
		2:
			options = []
		3:
			options = []
	
	for b in $Start/OptionsBox.get_children():
		if !b.visible: break
		
		var option = options.pick_random()
		options.erase(option)
		
		print(option)
		
		match option:
			OptionType.LEVEL_UP:
				b.text = "Level Up!!! \nGain two levels!!!"
				b.button_up.connect(func(): 
					PlayerData.cur_char.level_change(2)
					endRoom())
			OptionType.MONEY_UP:
				b.text = "Money Up!!! \nGain 100 money!!!"
				b.button_up.connect(func(): 
					PlayerData.money += 100
					endRoom())
			OptionType.RANDOM_BOON:
				b.text = "Random Boon!!! \nGain a random boon!!!"
				b.button_up.connect(func(): 
					print("Random Boon!")
					endRoom())
			OptionType.STAT_UP:
				#whole other thing
				b.text = "Stat Up!!! \nRaise stat by 5!!!"
				b.button_up.connect(func(): 
					print("Raise Stat")
					endRoom())
			OptionType.RANDOM_ITEM:
				b.text = "Random Item!!! \nGain a random item!!!"
				b.button_up.connect(func(): 
					print("Random item")
					endRoom())
			OptionType.CERTAIN_BOON:
				b.text = "Certain Boon!!! \nGain a certain boon!!!"
				b.button_up.connect(func(): 
					print("Certain Boon")
					endRoom())
			OptionType.CERTAIN_BITTERSWEET:
				b.text = "Certain Bittersweet!!! \nGain a certain bittersweet!!!"
				b.button_up.connect(func(): 
					print("Certain Bittersweet")
					endRoom())
			OptionType.CERTAIN_ITEM:
				b.text = "Certain Item!!! \nGain a certain item!!!"
				b.button_up.connect(func(): 
					print("Certain item")
					endRoom())
			OptionType.RANDOM_BITTERSWEET:
				b.text = "Random Bittersweet!!! \nGain a random bittersweet!!!"
				b.button_up.connect(func(): 
					print("Random Bittersweet")
					endRoom())
	
func fight():
	pass

func event():
	pass

func endRoom():
	room_type = RoomType.DEFAULT
	set_room()
	$"../../CanvasLayer/MainUI".map_pause(false)

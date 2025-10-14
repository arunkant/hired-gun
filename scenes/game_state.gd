extends Node2D

const blacklist = [
	['small', 0, 2],
	['medium', 0, 5],
	['large', 1, 6],
	['grand', 1, 10],
	['boss', 2, 12],
]

const starting_deck = [
	["sergent", 1],
	["sergent", 1],
	["sergent", 1],
	["sergent", 1],
	["major", 2],
	["major", 2],
	["major", 2],
	["general", 3],
	["general", 3],
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var card_scene = preload("res://scenes/card.tscn")
	for card_data in starting_deck:
		var new_card = card_scene.instantiate()
		new_card.rank = card_data[0]
		new_card.attack = card_data[1]
		$"../Deck".add_card(new_card)
	$"../Deck".shuffle()

	for i in range(6):
		$"../Deck".draw_card()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

extends Node2D

const CARD_SCENE_PATH = "res://scenes/card.tscn"
var player_deck = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$RichTextLabel.text = str(player_deck.size())

func draw_card():
	var card_drawn = player_deck[0]
	player_deck.erase(card_drawn)

	if player_deck.size() == 0:
		$Area2D/CollisionShape2D.disabled = true
		$DeckImage.visible = false
		$RichTextLabel.visible = false
	
	$RichTextLabel.text = str(player_deck.size())
	$"../CardManager".add_child(card_drawn)
	$"../PlayerHand".add_card_to_hand(card_drawn)

func set_deck(new_deck):
	player_deck = new_deck

func add_card(card):
	player_deck.append(card)
	$RichTextLabel.text = str(player_deck.size())

func shuffle():
	player_deck.shuffle()

extends Node2D

var hp = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func damage(value):
	var tween = get_tree().create_tween()
	tween.tween_property($Sprite2D, "scale", 0.8, 0.4)
	await tween.finished
	tween.tween_property($Sprite2D, "scale", 1, 0.4)
	print("OH NO, I'm HIT")
	hp = hp - value
	check_alive()

func check_alive():
	if hp <= 0:
		self.queue_free()
		print("HAHAHA, I DEAD")
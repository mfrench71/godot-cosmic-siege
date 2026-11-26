extends Node2D

const ALIEN_SCENE = preload("res://alien.tscn") # the alien scene, loaded once, ready to make copies of
const COLUMNS = 11 # the number of aliens in each row, as in the arcade
const ROWS = 5 # the number of rows of aliens
const SPACING = 16 # the number of pixels between the middles of neighbouring aliens, across and up

# Godot runs this once, when the grid is added to the game
func _ready():
	for row in range(ROWS):
		for column in range(COLUMNS):
			var alien = ALIEN_SCENE.instantiate()
			alien.position = Vector2(column * SPACING, -row * SPACING)
			add_child(alien)

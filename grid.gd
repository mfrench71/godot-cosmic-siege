extends Node2D

const BOTTOM_ALIEN = preload("res://alien.tscn") # the three kinds of alien, loaded once, ready to make copies of
const MIDDLE_ALIEN = preload("res://alien-middle.tscn")
const TOP_ALIEN = preload("res://alien-top.tscn")
const ROW_KINDS = [BOTTOM_ALIEN, BOTTOM_ALIEN, MIDDLE_ALIEN, MIDDLE_ALIEN, TOP_ALIEN] # the kind for each row, from the bottom, as in the arcade
const COLUMNS = 11 # the number of aliens in each row, as in the arcade
const ROWS = 5 # the number of rows of aliens
const SPACING = 16 # the number of pixels between the middles of neighbouring aliens, across and up

# Godot runs this once, when the grid is added to the game
func _ready():
	for row in range(ROWS):
		for column in range(COLUMNS):
			var alien = ROW_KINDS[row].instantiate()
			alien.position = Vector2(column * SPACING, -row * SPACING)
			add_child(alien)

extends CharacterBody2D

@export var move_speed : float = 200.0
@export var max_missed : int = 3
@onready var game_board: Node2D = $".."

var direction : float
var collected : int = 0
var missed : int

func _process(_delta: float) -> void:
	velocity.x = direction * move_speed
	move_and_slide()
	
func _unhandled_input(_event: InputEvent) -> void:
	direction = Input.get_axis("ui_left", "ui_right")

func collect () -> void:
	collected += 1

func miss () -> void:
	missed += 1
	if missed >= max_missed:
		game_board.game_over()
		print ("Game Over")

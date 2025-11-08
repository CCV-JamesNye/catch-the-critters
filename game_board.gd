extends Node2D

@onready var collected_value: Label = $"CanvasLayer/Control/HBoxContainer/Collected Value"
@onready var hat: CharacterBody2D = $Hat
@onready var misses_value: Label = $"CanvasLayer/Control/HBoxContainer2/Misses Value"
@onready var timer: Timer = $Path2D/PathFollow2D/Timer
@onready var button: Button = $CanvasLayer/Control/Button
@onready var game_over_label: Label = $CanvasLayer/Control/GameOverLabel



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collected_value.text = str(hat.collected)
	misses_value.text = str(hat.missed)
	game_over_label.visible = false
	button.visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if hat != null:
		collected_value.text = str(hat.collected)
		misses_value.text = str(hat.missed)
	pass

func game_over () -> void:
	timer.stop()
	game_over_label.visible = true
	button.visible = true
	button.pressed.connect( reload )
	await get_tree().physics_frame
	hat.queue_free()
	
func reload() -> void:
	get_tree().reload_current_scene()

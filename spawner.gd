extends PathFollow2D

const RABBIT = preload("uid://bb4vxm4t0y163")
@onready var timer: Timer = $Timer

func _ready() -> void:
	timer.timeout.connect(spawn_animal)

func spawn_animal() -> void:
	progress = randi_range(0,100)
	var animal = RABBIT.instantiate()
	animal.global_position = global_position
	get_parent().add_sibling(animal)

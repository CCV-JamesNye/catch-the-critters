class_name Rabbit extends CharacterBody2D

@export var fall_speed : float = 50.0

func _ready() -> void:
	velocity.y = fall_speed 

func _physics_process(_delta: float) -> void:
	move_and_slide()

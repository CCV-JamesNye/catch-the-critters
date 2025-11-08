extends Area2D

@onready var hat: CharacterBody2D = $"../Hat"

func _ready() -> void:
	body_entered.connect( _on_body_entered )

func _on_body_entered ( body : CharacterBody2D ) -> void:
	if body is Rabbit:
		body.queue_free()
		if hat != null:
			hat.miss()
	pass

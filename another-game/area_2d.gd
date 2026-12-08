extends Area2D

@onready var pickup_sound: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		
		hide()
		collision_shape.set_deferred("disabled", true)
		
		if body.has_method("collect_orange"):
			body.collect_orange()
		
		pickup_sound.play()
		await pickup_sound.finished
		queue_free()

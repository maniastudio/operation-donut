extends Area2D

@export var player: CharacterBody2D
@export var audio: AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.get_name() == "Player":
		if player.bag > 0:
			audio.play()
		player.points += player.bag
		player.bag = 0

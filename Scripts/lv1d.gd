extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

@export var player: CharacterBody2D
@export var camera: Camera2D
@export var lv0cam: Camera2D
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _lv1d() -> void:
	player.position = Vector2(0, 0)

func _on_body_entered(body: Node2D) -> void:
	if body.get_name() == "Player":
		player.position = Vector2(-130, 585)
		lv0cam.make_current()

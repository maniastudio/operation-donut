extends Camera2D

func _ready() -> void:
	zoom = Vector2(5, 5)

func _process(_delta: float) -> void:
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.get_name() == "Player":
		zoom = Vector2(6, 6)


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.get_name() == "Player":
		zoom = Vector2(5, 5)

extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play("a um no thank you")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
		pass



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.get_name() == "Player":
		play("open")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.get_name() == "Player":
		play("close")

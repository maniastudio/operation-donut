extends AnimatedSprite2D

@onready var wall = $"../../donuts/Donuts3"
@export var music: AudioStreamPlayer2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play("front")
	await  get_tree().create_timer(15).timeout
	visible = false
	music.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	music.stop()

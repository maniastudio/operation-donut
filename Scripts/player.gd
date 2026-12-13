extends CharacterBody2D

const Speed = 60
@onready var animation = $AnimatedSprite2D
@export var donuts: TileMap
@onready var audio = $AudioStreamPlayer2D
@onready var audio2 = $AudioStreamPlayer2D2
var lastdir = 0
var bag = 0
var maxbag = 1
var points = 0

func _physics_process(_delta: float) -> void:
	if Input.is_key_pressed(KEY_W):
		lastdir = 1
	if Input.is_key_pressed(KEY_A):
		lastdir = 2
	if Input.is_key_pressed(KEY_S):
		lastdir = 3
	if Input.is_key_pressed(KEY_D):
		lastdir = 4
	velocity = Vector2.ZERO
	if Input.get_vector("ui_left","ui_right","ui_up","ui_down"):
		var direction: Vector2 = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
		velocity = direction * Speed
	if Input.get_vector("ui_left","ui_right","ui_up","ui_down"):
		var dir = velocity.angle()
		rotation = dir
		if not audio.is_playing():
			audio.play()
		animation.play("walk")
	else:
		animation.play("idle")
	if Input.is_key_pressed(KEY_SPACE) and not velocity:
		animation.play("grab")
		if lastdir == 4 and not donuts.get_cell_tile_data(0, Vector2i((round(position.x/16)), ((round(position.y/16))-1))) == null and bag < maxbag:
			donuts.erase_cell(0, Vector2i((round(position.x/16)), ((round(position.y/16))-1)))
			bag += 1
			audio2.play()
		if lastdir == 2 and not donuts.get_cell_tile_data(0, Vector2i(((round(position.x/16))-1), ((round(position.y/16))-1))) == null and bag < maxbag:
			donuts.erase_cell(0, Vector2i(((round(position.x/16))-1), ((round(position.y/16))-1)))
			bag += 1
			audio2.play()
		if lastdir == 1 and not donuts.get_cell_tile_data(0, Vector2i((round(position.x/16)), ((round(position.y/16))-1))) == null and bag < maxbag:
			donuts.erase_cell(0, Vector2i((round(position.x/16)), ((round(position.y/16))-1)))
			bag += 1
			audio2.play()
		if lastdir == 3 and not donuts.get_cell_tile_data(0, Vector2i((round(position.x/16)), (round(position.y/16)))) == null and bag < maxbag:
			donuts.erase_cell(0, Vector2i((round(position.x/16)), (round(position.y/16))))
			bag += 1
			audio2.play()
	move_and_slide()

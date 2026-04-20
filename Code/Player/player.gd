extends CharacterBody2D

const TILE_SIZE: Vector2 = Vector2(16, 16)
var sprite_node_pos_tween: Tween

func _ready():
	print("START")
func _input(event):
	print(event)

func _physics_process(delta: float) -> void:
	if sprite_node_pos_tween and sprite_node_pos_tween.is_running():
		return
	if Input.is_action_pressed("ui_up") and !$Up.is_colliding():
		_move(Vector2(0, -1))
	elif Input.is_action_pressed("ui_down") and !$Down.is_colliding():
		_move(Vector2(0, 1))
	elif Input.is_action_pressed("ui_left") and !$Left.is_colliding():
		_move(Vector2(-1, 0))
	elif Input.is_action_pressed("ui_right") and !$Right.is_colliding():
		_move(Vector2(1, 0))

func _move(dir: Vector2):
	
	global_position += dir * TILE_SIZE
	$Sprite2D.global_position -= dir * TILE_SIZE
	
	if sprite_node_pos_tween:
		sprite_node_pos_tween.kill()
	sprite_node_pos_tween = create_tween()
	sprite_node_pos_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	sprite_node_pos_tween.tween_property($Sprite2D, "global_position",
		global_position, 0.185).set_trans(Tween.TRANS_SINE)
	print(global_position)
	
	

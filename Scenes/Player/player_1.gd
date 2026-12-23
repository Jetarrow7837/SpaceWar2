extends CharacterBody2D

@export var move_speed :int = 50
@export var  max_speed : int = 100
@export var rotation_speed :float= 1.5
@export var gravity :float = 1.2
@export var texture : Texture2D 
const Forward : = Vector2.RIGHT
@export_group("Keys")
@export var KEY_thrust = "p1_thrust"
@export var KEY_right = "p1_right"
@export var KEY_left = "p1_left"
@export var KEY_shoot = "p1_shoot"

@onready var sprite: Sprite2D = $Sprite

@onready var screen_size = get_viewport_rect().size
func _ready() -> void:
	if texture:
		sprite.texture = texture
func _physics_process(delta: float) -> void:
	screen_wrap()
	movement(delta)
	
	
	
	move_and_slide()

func movement(delta)-> void:
	
	var rotation_dir = Input.get_axis(KEY_left,KEY_right)
	if Input.is_action_pressed(KEY_thrust):
		velocity += transform.x * move_speed * delta
	rotation += rotation_dir * rotation_speed * delta
	velocity = velocity.limit_length(max_speed)
	
	
func screen_wrap()-> void:
	position.x = wrapf(position.x, 0, screen_size.x)
	position.y = wrapf(position.y, 0, screen_size.y)

extends CharacterBody2D

@export var move_speed :int = 70
@export var  max_speed : int = 100
@export var rotation_speed : float = 2 
@export var rotation_speed_moving :float= 1.5
@export var gravity :float = 0.09
@export var texture : Texture2D 
const Forward : = Vector2.RIGHT
@export_group("Keys")
@export var KEY_thrust = "p1_thrust"
@export var KEY_right = "p1_right"
@export var KEY_left = "p1_left"
@export var KEY_shoot = "p1_shoot"


@onready var muzzle: Marker2D = $Muzzle
@onready var sprite: Sprite2D = $Sprite
@onready var screen_size = get_viewport_rect().size
var screen_center : Vector2

func _ready() -> void:
	if texture:
		sprite.texture = texture
	screen_center = Vector2(screen_size.x/2, screen_size.y/2)
	print(screen_center)
	
func _physics_process(delta: float) -> void:
	
	# Apply Gravity Towards Center
	var gravity_direction = screen_center - position
	velocity += gravity_direction * gravity * delta
	
	
	screen_wrap()
	movement(delta)
	
	if Input.is_action_just_pressed(KEY_shoot):
		Bullet.Shoot(transform.x, rotation,  muzzle)
		
	
	move_and_slide()

func movement(delta)-> void:
	var current_rotation_speed = rotation_speed
	var rotation_dir = Input.get_axis(KEY_left,KEY_right)
	if Input.is_action_pressed(KEY_thrust):
		current_rotation_speed = rotation_speed_moving
		velocity += transform.x * move_speed * delta
	else: 
		current_rotation_speed = rotation_speed
	rotation += rotation_dir * current_rotation_speed * delta
	velocity = velocity.limit_length(max_speed)
	print(transform.x)


func screen_wrap()-> void:
	position.x = wrapf(position.x, 0, screen_size.x)
	position.y = wrapf(position.y, 0, screen_size.y)

class_name Bullet extends Area2D



var speed = 200
var direction : Vector2 = Vector2.UP
@onready var screen_size = get_viewport_rect().size
const BULLET_SCENE = preload("uid://qitx3wen2nvs")


static func Shoot(dir: Vector2, rotaion ,  muzzle:Marker2D):
	var bullet : Bullet = BULLET_SCENE.instantiate()
	bullet.direction = dir
	bullet.rotation = rotaion
	var parent = Engine.get_main_loop().current_scene
	if parent == null : return
	parent.add_child(bullet) 
	bullet.global_position = muzzle.global_position
	

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta
	screen_wrap()

func _on_area_entered(area: Area2D) -> void:
	print(area.name, "of type ", area)


func screen_wrap()-> void:
	position.x = wrapf(position.x, 0, screen_size.x)
	position.y = wrapf(position.y, 0, screen_size.y)


func _on_life_time_timeout() -> void:
	queue_free()

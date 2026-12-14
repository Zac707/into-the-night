extends AnimatableBody2D


const SPRITE_FORWARD := Vector2.UP

@export var orientation: Vector2
@export var spear_head: Area2D
@export var pulley_progress: float


func _ready() -> void:
	var direction := Vector2.from_angle(snappedf(orientation.angle(), PI / 2)).round()
	rotation = SPRITE_FORWARD.angle_to(direction)
	spear_head.manual_init()

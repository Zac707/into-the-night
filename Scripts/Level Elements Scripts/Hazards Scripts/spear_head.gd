extends AnimatableBody2D
 
 
const TILE := 16
const SPEED := 480.0
const SPRITE_FORWARD := Vector2.UP
 
@export var length: int = 4
@export var orientation: Vector2
@export var activation_timer: Timer
@export var deactivation_timer: Timer
 
var original_position: Vector2
var extended_position: Vector2
var target_position: Vector2
 
 
func _ready() -> void:
	# original position will need to be altered when spear is moving along pulley. Instead build on thae base and set it as parent
	original_position = global_position
	extended_position = original_position + orientation.normalized() * TILE * length
	var direction := Vector2.from_angle(snappedf(orientation.angle(), PI / 2)).round()
	rotation = SPRITE_FORWARD.angle_to(direction)
	set_physics_process(false)
	activation_timer.start()
 
 
func _on_activation_timer_timeout() -> void:
	target_position = extended_position
	set_physics_process(true)
 
 
func _on_deactivation_timer_timeout() -> void:
	target_position = original_position
	set_physics_process(true)
 
 
func _physics_process(delta: float) -> void:
	global_position = global_position.move_toward(target_position, SPEED * delta)
 	
	if global_position.is_equal_approx(target_position):
		global_position = target_position
		set_physics_process(false)
		if target_position == extended_position:
			deactivation_timer.start()
		else:
			activation_timer.start()

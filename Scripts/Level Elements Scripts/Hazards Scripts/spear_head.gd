extends Area2D
 
 
const TILE := 16
const SPEED := 480.0
const SPRITE_FORWARD := Vector2.UP
 
@export var length: int = 4
@export var activation_timer: Timer
@export var deactivation_timer: Timer
@export var spear_body_line: Line2D
@export var spear_body_collision: CollisionShape2D

var orientation: Vector2 = Vector2(0.0, -1.0)
var original_position: Vector2
var extended_position: Vector2
var target_position: Vector2
var attacked_area: Area2D

signal position_changed


func manual_init() -> void:
	# original position will need to be altered when spear is moving along pulley. Instead build on thae base and set it as parent
	original_position = position
	extended_position = original_position + orientation.normalized() * TILE * length
	set_physics_process(false)
	activation_timer.start()
	position_changed.connect(spear_body_line.change_length)
	position_changed.connect(spear_body_collision.change_length)
 
 
func _on_activation_timer_timeout() -> void:
	target_position = extended_position
	set_physics_process(true)
 
 
func _on_deactivation_timer_timeout() -> void:
	target_position = original_position
	set_physics_process(true)
 
 
func _physics_process(delta: float) -> void:
	position = position.move_toward(target_position, SPEED * delta)
	position_changed.emit(original_position, position)
	
	if position.is_equal_approx(target_position):
		position = target_position
		if target_position == extended_position:
			deactivation_timer.start()
		else:
			activation_timer.start()
		set_physics_process(false)


func _on_area_entered(area: Area2D) -> void:
	if area.has_method("get_player_damage"):
		attacked_area = area
		deal_damage(attacked_area)


func deal_damage(area: Area2D) -> void:
	var attack = Attack.new()
	attack.attack_damage = 1
	attack.attack_direction = Vector2(attacked_area.global_position.x - self.global_position.x, 0.0)
	attack.knockback_force = 10
	area.get_player_damage(attack)
	attacked_area = null

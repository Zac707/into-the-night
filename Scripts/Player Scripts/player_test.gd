extends CharacterBody2D

# movement variables
@export var move_speed: float = 120
@export var max_move_speed: float = 300
@export var friction: float = 30.0     
@export var acceleration: float = 15.0  
# Jump variables
@export var jump_height: float = 64
@export var jump_time_to_peak: float = 0.5
@export var jump_time_to_descent: float = 0.35
@export var jump_time_to_descent_slowed: float = 0.4
@export var walljump_height: float = 20
@export var walljump_time_to_peak: float = 0.18
@export var gravity_on_wall: float = 100
@export var bounce_height: float = 32
@export var bounce_time_to_peak: float = 0.25
# Hookshot variables
@export var hook_spring_strength: float = 15.0
@export var hook_damping: float = 0.05
@export var fling_decay_duration: float = 1.0
@export var fling_decay_curve: Curve
@export var fling_friction: float = 5.0
# Player Components
@export var attack_component: Area2D
@export var health_component: Area2D
@export var animation_player: AnimationPlayer
@export var wall_check_right: RayCast2D
@export var wall_check_left: RayCast2D
@export var hurtbox: CollisionShape2D
@export var sprite: Sprite2D

var _horizontal: float = 0.0
var last_direction_angle: int
var directions_currently_pressed: Dictionary = {"right_held" : false, "left_held" : false}
var _fling_speed: float
var fling_velocity: Vector2 = Vector2.ZERO
var fling_timer: float = 0.0
var last_horizontal_direction_pressed: String = "left"
var wall_direction: String
var hurt: bool = false
var bouncing: bool = false
var wallcling_active: bool = false
var slow_fall_active: bool = false

@onready var jump_velocity: float = ((2.0 * jump_height) / jump_time_to_peak) * -1.0
@onready var jump_gravity: float = ((-2.0 * jump_height) / (jump_time_to_peak * jump_time_to_peak)) * -1.0
@onready var fall_gravity: float = ((-2.0 * jump_height) / (jump_time_to_descent * jump_time_to_descent)) * -1.0
@onready var fall_gravity_slowed: float = ((-2.0 * jump_height) / (jump_time_to_descent_slowed * jump_time_to_descent_slowed)) * -1.0
@onready var walljump_velocity: float = ((2.0 * walljump_height) / walljump_time_to_peak) * -1.0
@onready var walljump_gravity: float = ((-2.0 * walljump_height) / (walljump_time_to_peak * walljump_time_to_peak)) * -1.0
@onready var bounce_velocity: float = ((2.0 * bounce_height) / bounce_time_to_peak) * -1.0
@onready var bounce_gravity: float = ((-2.0 * bounce_height) / (bounce_time_to_peak * bounce_time_to_peak)) * -1.0

signal new_direction


func _physics_process(delta: float) -> void:
	move_and_slide()


func respawn():
	self.global_position = PlayerRespawn.respawn_position

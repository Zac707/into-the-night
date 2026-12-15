extends AnimatableBody2D


@export var collision_shape: CollisionShape2D
@export var pulley_progress: float


func _on_deactivation_timer_timeout() -> void:
	collision_shape.disabled = true


func _on_reactivation_timer_timeout() -> void:
	collision_shape.disabled = false

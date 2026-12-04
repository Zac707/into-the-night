extends AnimatableBody2D


@export var collision_shape: CollisionShape2D


func _on_deactivation_timer_timeout() -> void:
	collision_shape.disabled = true


func _on_reactivation_timer_timeout() -> void:
	collision_shape.disabled = false

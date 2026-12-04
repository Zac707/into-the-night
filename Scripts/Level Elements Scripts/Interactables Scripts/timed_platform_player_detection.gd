extends Area2D


@export var platform_sprite: AnimatedSprite2D
@export var deactivation_timer: Timer
@export var reactivation_timer: Timer

var is_platform_crumbling: bool = false


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and body.velocity.y >= 0.0 and not is_platform_crumbling:
		platform_sprite.play("shaking")
		deactivation_timer.start()
		is_platform_crumbling = true


func _on_deactivation_timer_timeout() -> void:
	reactivation_timer.start()
	platform_sprite.play("fallen")


func _on_reactivation_timer_timeout() -> void:
	print("platform back up")
	platform_sprite.play("default")
	is_platform_crumbling = false

extends StaticBody2D


@export var direction: Vector2
@export var sprite: AnimatedSprite2D
@export var projectile: PackedScene
@export var projectile_offset: int 
@export var reload_timer: Timer
@export var pulley_progress: float

var spitter_activated: bool = false


func _ready() -> void:
	scale.x = direction.x


func _on_animated_sprite_2d_animation_finished() -> void:
	spawn_projectile()
	reload_timer.start()


func _on_activation_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		sprite.play("activated")
		spitter_activated = true


func _on_activation_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		spitter_activated = false


func _on_reload_timer_timeout() -> void:
	if spitter_activated == false:
		sprite.play("deactivated")
	else:
		sprite.play("activated")


func spawn_projectile()-> void:
	var instance = projectile.instantiate()
	add_child(instance)
	instance.global_position = self.global_position + (projectile_offset * direction)
	instance.get_direction(direction)

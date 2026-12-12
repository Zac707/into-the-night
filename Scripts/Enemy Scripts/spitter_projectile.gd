extends Area2D


@export var speed: int = 120

var direction: Vector2


func get_direction(orientation: Vector2)-> void:
	direction = orientation


func _process(delta: float) -> void:
	global_position += direction * speed * delta


func _on_area_entered(area: Area2D) -> void:
	if area.has_method("get_player_damage"):
		var attack = Attack.new()
		attack.attack_damage = 1
		attack.attack_direction = direction
		attack.knockback_force = 10.0
		area.get_player_damage(attack)
		queue_free()



func _on_body_entered(body: Node2D) -> void:
	queue_free()

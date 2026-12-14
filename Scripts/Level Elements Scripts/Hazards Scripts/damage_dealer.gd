extends Node


@export var pulley_progress: float

var attacked_area: Area2D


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

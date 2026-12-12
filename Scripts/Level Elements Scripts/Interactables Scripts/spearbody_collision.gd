extends CollisionShape2D
 
 
@export var line: Line2D
@export var width := 8.0

var spear_offset:= Vector2(0, -21)
 
 
func _ready() -> void:
	# Built here so every spear instance gets its own shape instead of sharing one resource
	shape = RectangleShape2D.new()
	_update(line.get_point_position(0) + spear_offset, line.get_point_position(1))
 
 
func change_length(_departure_position: Vector2, target_position: Vector2) -> void:
	_update(line.get_point_position(0) + spear_offset, target_position)
 
 
func _update(start: Vector2, end: Vector2) -> void:
	(shape as RectangleShape2D).size = Vector2(width, maxf(start.distance_to(end), 1.0))
	position = (start + end) / 2.0
 

@tool
extends Line2D


@export var path: Path2D:
	set(value):
		_disconnect_curve()
		path = value
		_connect_curve()
		update_line()
@export var wheel: PackedScene

var curve: Curve2D


func _ready() -> void:
	_connect_curve()
	update_line()


func _connect_curve() -> void:
	if path == null or path.curve == null:
		return
	curve = path.curve
	if not curve.changed.is_connected(update_line):
		curve.changed.connect(update_line)


func _disconnect_curve() -> void:
	if curve != null and curve.changed.is_connected(update_line):
		curve.changed.disconnect(update_line)
	curve = null


func update_line() -> void:
	clear_points()
	for i in curve.get_point_count():
		add_point(curve.get_point_position(i))
	
	update_texture()


func update_texture() -> void:
	for child in get_children():
		child.queue_free()
	
	for i in curve.get_point_count():
		var scene = wheel.instantiate()
		scene.position = curve.get_point_position(i)
		add_child(scene)

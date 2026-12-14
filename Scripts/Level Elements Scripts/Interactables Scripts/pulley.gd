@tool
extends Path2D


@export var speed := 50.0  
@export var follow: PathFollow2D 
@export var loop := false

var _travelled := 0.0
var moving_objects: Dictionary = {} # child -> start distance along the path


func _ready() -> void:
	_register_children()


func _process(_delta: float) -> void:
	if not Engine.is_editor_hint() or curve == null:
		return
	
	for i in curve.point_count:
		if curve.get_point_in(i) != Vector2.ZERO:
			curve.set_point_in(i, Vector2.ZERO)
		if curve.get_point_out(i) != Vector2.ZERO:
			curve.set_point_out(i, Vector2.ZERO)
	
	for i in range(1, curve.point_count):
		var prev := curve.get_point_position(i - 1)
		var p := curve.get_point_position(i)
		var d := p - prev
		var target := prev + (Vector2(d.x, 0.0) if absf(d.x) >= absf(d.y) else Vector2(0.0, d.y))
		if p != target:
			curve.set_point_position(i, target)
	
	_register_children()


func _register_children() -> void:
	if curve == null:
		return
	# Place each child at its pulley_progress and remember where on the path it started
	var length := curve.get_baked_length()
	for child in get_children():
		if child.is_in_group("movable_object") and not moving_objects.has(child):
			var start = child.pulley_progress * length
			moving_objects[child] = start
			child.global_position = to_global(curve.sample_baked(start))


func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint() or curve == null:
		return
	
	var length := curve.get_baked_length()
	if length <= 0.0:
		return
	_travelled = fposmod(_travelled + speed * delta, 2.0 * length)
	if follow:
		follow.progress = _distance_along_path(0.0, length)
	
	for object in moving_objects.keys():
		if not is_instance_valid(object):
			moving_objects.erase(object)
			continue
		var distance := _distance_along_path(moving_objects[object], length)
		object.global_position = to_global(curve.sample_baked(distance))


func _distance_along_path(start: float, length: float) -> float:
	var d := start + _travelled
	return fposmod(d, length) if loop else pingpong(d, length)

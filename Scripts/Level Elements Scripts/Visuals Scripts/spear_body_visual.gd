extends Line2D


var spear_offset:= Vector2(0, -21) # determined by the transform on SpearHead


func change_length(departure_position, target_position)-> void:
	set_point_position(1, target_position - spear_offset)

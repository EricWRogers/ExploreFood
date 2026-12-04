extends Node3D

#collect 10 fragments to make a waypoint
var needed_amount = 10
@export var current_amount_portal_frag = 0

#collect waypoint fragment
func _on_area_3d_body_entered(body: Node3D) -> void:
	if(body.is_in_group("Player")):
		current_amount_portal_frag += 1
		# delete fragment object
		$".".queue_free()
		print(current_amount_portal_frag)
		if current_amount_portal_frag >=10:
			current_amount_portal_frag == 0
			#unlock a portal??

## function to unlock the portal? what are these supposed to do eactly?

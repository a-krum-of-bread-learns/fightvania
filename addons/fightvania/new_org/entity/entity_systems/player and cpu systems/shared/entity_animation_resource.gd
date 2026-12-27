## this resurces holds the smothing of the animations and helper funtions
## you need to manualy set the dispacment for the x and y seprately then you can
## chose to smoothing using teh curves taht the highet of the cuve reperestes 
## the % of total dipalcment vs the width witch is % of total frames 
class_name PlayerAnimationResource extends Resource
@export var time_in_frames: int = 30
@export var displacement: Vector2 
@export var curve_x: Curve
@export var curve_y: Curve

#evil that initalison order is like this 
func _init(n_time_in_frames: int = time_in_frames,
		n_displacement: Vector2 = displacement, 
		n_curve_x: Curve = curve_x, 
		n_curve_y: Curve = curve_y
		) -> void:
	time_in_frames = n_time_in_frames
	displacement = n_displacement
	curve_x = n_curve_x
	curve_y = n_curve_y
	

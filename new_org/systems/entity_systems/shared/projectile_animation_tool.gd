#FIXME fix this for after the player one is well fixed
class_name ProjectileAnimationTool extends Node
var projectile: ProjectileArea
var current_animation_stuff: Array[ProjectileAnimationResource]
var current_frame: int = 0
var keep_on_right: bool
var current_part_index: int
var current_part: ProjectileAnimationResource
var dispacment: Vector2 
var current_loop: int = 0
var max_loops: int = 0
var origin: Vector2

#REFACTOR
func start_animation(is_facing_right: bool, 
		animation_stuff: Array[ProjectileAnimationResource], 
		loops_times: int = 1,
	) -> void:
	if animation_stuff.is_empty(): return
	current_loop = 0
	current_frame = 0
	current_part_index = 0
	current_animation_stuff = animation_stuff
	keep_on_right = is_facing_right
	max_loops = loops_times
	if max_loops < 1:
		push_error("loop times is not set correctly, should be greater than or equal to 1")
		return
	current_loop = 0
	current_frame = 0
	current_part = current_animation_stuff[0]
	origin = projectile.global_position
	projectile.top_level = true
	projectile.position = origin
	print("this has a start")
#REFACTOR
func set_things():
	if current_animation_stuff.is_empty(): return
	current_part = current_animation_stuff[current_part_index]
	dispacment = Vector2(
		current_part.displacement.x*HelperFuncs.facing_sign(keep_on_right),
		current_part.displacement.y)

	

#TODO combine functions _ease and calcuate detla
func _ease(curve: Curve, t: float) -> float:
	if curve == null:
		return t
	return curve.sample_baked(t)

func calculate_delta(curve: Curve) -> float:
	var time_1 = current_frame / float(current_part.time_in_frames)
	var time_2 = (current_frame + 1) / float(current_part.time_in_frames)
	return _ease(curve, time_2) - _ease(curve, time_1)

func _physics_process(_delta: float) -> void:
	if (current_animation_stuff.is_empty() 
		or projectile == null 
		or projectile.is_active == false):return #REFACTOR
	if current_frame >= current_part.time_in_frames:
		current_frame = 0 
		current_part_index += 1
		if current_part_index >= current_animation_stuff.size():
			current_part_index = 0
			current_loop += 1
			if current_loop >= max_loops:
				projectile.is_active = false
				projectile.top_level = false
				projectile.position = Vector2.ZERO
				return
	
	set_things() #REFACTOR
	
	projectile.position.x += dispacment.x * calculate_delta(current_part.smoothing_curve_x)
	projectile.position.y += dispacment.y * calculate_delta(current_part.smoothing_curve_y)
	current_frame += 1
	print("projectile scale "+ str(projectile.global_scale))

class_name PlayerAnimationTool extends Node
@export var player: EntityBase
var current_animation_stuff: Array[PlayerAnimationResource]
var current_frame: int = 0
var current_is_facing_right: bool
var current_part_index: int
var current_part: PlayerAnimationResource
var dispacment: Vector2 
var keep_momentum_end_vec: Vector2 
var current_loop: int = 0
var max_loops: int = 0

func start_animation(is_facing_right: bool, 
		animation_stuff: Array[PlayerAnimationResource], 
		keep_momentum_end_x: bool,
		keep_momentum_end_y: bool,
		loops_times: int = 1,
	) -> void:
	if animation_stuff.is_empty(): return
	keep_momentum_end_vec = Vector2i(keep_momentum_end_x,keep_momentum_end_y)
	current_animation_stuff = animation_stuff
	current_is_facing_right = is_facing_right
	player.is_animating = true
	max_loops = loops_times
	if max_loops < 1:
		push_error("loop times is not set correctly, should be greater than or equal to 1")
		return
	current_loop = 0
	current_frame = 0
	current_part_index = 0
	current_part = current_animation_stuff[0]
	print("this has a start and reset")
	
func set_things():
	current_part = current_animation_stuff[current_part_index]
	dispacment = Vector2(
		current_part.displacement.x*HelperFuncs.facing_sign(current_is_facing_right),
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
	if player.is_animating == false:
		return
	if current_frame >= current_part.time_in_frames:
		current_frame = 0 
		current_part_index += 1
		if current_part_index >= current_animation_stuff.size():
			current_part_index = 0
			current_loop += 1
			if current_loop >= max_loops:
				player.is_animating = false
				player.velocity *= keep_momentum_end_vec
				return
	set_things()
	player.velocity.x = dispacment.x * calculate_delta(current_part.curve_x) * Engine.physics_ticks_per_second
	player.velocity.y = dispacment.y * calculate_delta(current_part.curve_y) * Engine.physics_ticks_per_second
	current_frame += 1
	

extends Marker2D
var swinging: bool = false
@export_range(0,1000,1) var frames_per_cycle: int = 100
@export var min_angle_rad: float = 0
@export var max_angle_rad: float = PI
@export var trigger: Area2D
var moving_right: bool = true
func _ready() -> void:
	trigger.body_entered.connect(_on_body_entered)
	
func _on_body_entered(body):
	if body is EntityBase:
		swinging = true

func _physics_process(_delta: float) -> void:
	if swinging == false: return
	if moving_right == true:
		rotation = move_toward(rotation, max_angle_rad, max_angle_rad/frames_per_cycle)
		if is_equal_approx(rotation,max_angle_rad): moving_right = false
	elif moving_right == false:
		rotation = move_toward(rotation, min_angle_rad, max_angle_rad/frames_per_cycle)
		if is_equal_approx(rotation,min_angle_rad): moving_right = true

	
	
	

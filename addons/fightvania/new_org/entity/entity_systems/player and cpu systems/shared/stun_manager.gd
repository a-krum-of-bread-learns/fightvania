
## Holds stun information and moves the entity while stunned.
##
## [member current_type] tracks which [enum STUN_TYPE] is active, set in
## [method start_stun_with_tween]. Each frame, [method continue_stun] computes
## [member next_type] (defaulting to no change) and applies it at the end of the call.
## DEFUALT_KNOCK_DOWN and DEFUALT_AIR/DEFUALT_LAUNCH both eventually transition into
## DEFUALT_ON_FLOOR then DEFUALT_WAKEUP before calling [method end_stun].
class_name StunManager extends BehaviourBase
@export var default_stuns: DefualtStunAnimations
## these 3 are usbale for hitboxes and are expoeted on them
enum HIT_BOX_STUN_TYPE {CUSTOM = 0, DEFUALT_KNOCK_DOWN = 1, DEFUALT_LAUNCH = 4,}
##type of stun
enum STUN_TYPE {
	CUSTOM = 0, ##the most flexable option 
	DEFUALT_KNOCK_DOWN = 1, ##best for hiting some one straight down to the ground and out of the air
	DEFUALT_LAUNCH = 4, ## for launching someone into the air as a combostarter
	DEFUALT_ON_FLOOR = 2, ## otg state meaing they are hit-able on the floor and have not yet entered inot an invunrable state
	DEFUALT_WAKEUP = 3, ## cant be hit and cant act when waking up may be cahnged for wake up options
	DEFUALT_AIR = 5, ## if any attack with air stun overide off this will take prioty over that attack's set option
	BLOCK = 40 ## block stun 
	}
var current_type: int ## type need to be tracked
var next_type: int
var stun_dir: int
var remaining_duration: int = 0 
const PUSH_BACK_TIME_IN_FRAMES: int = 5 ## the time in witch push back is fully done should be small value 
const ON_FLOOR_TIME: int = 45
const WAKE_UP_TIME: int = 45
signal stun_has_started(_stun_type)
signal stun_has_ended
#TODO make the viusals for stuns of type like fire and electricty or ice here
# FIXME error for hit type overides blocking = grab?
func _ready():
	HelperFuncs.check_if_null(host,"host",self)

func start_stun(attack_data: HitBoxData, attacker_is_facing_right: bool, blocked: bool):
	#TODO difrent hit stop for on block and on hit same with screen shake maybe per attack?
	HitStopAndShake.hit_stop_start(attack_data.hit_stop_frames)
	host.is_stuned = true
	if blocked: next_type = STUN_TYPE.BLOCK
	elif host.is_on_floor() == false and attack_data.air_stun_overide == false:
		next_type = STUN_TYPE.DEFUALT_AIR
	else: next_type = attack_data.stun_type
	current_type = next_type
	
	remaining_duration = attack_data.block_stun_duration if blocked else attack_data.hit_stun_duration
	var vec: Vector2 = Vector2(attack_data.block_back_distance,0) if blocked else attack_data.hit_back_distance_vector 
	var block_or_custom_animation_part: = PlayerAnimationResource.new(PUSH_BACK_TIME_IN_FRAMES,vec,null,null)
	var block_or_custom_animation: Array[PlayerAnimationResource] = [block_or_custom_animation_part]
	
	match current_type:
		STUN_TYPE.CUSTOM, STUN_TYPE.BLOCK:
			host.player_animation_tool.start_animation(attacker_is_facing_right,block_or_custom_animation,false,false)
			
		STUN_TYPE.DEFUALT_KNOCK_DOWN: 
			host.player_animation_tool.start_animation(attacker_is_facing_right,default_stuns.knock_down,true,true)
			next_type = STUN_TYPE.DEFUALT_ON_FLOOR
			
		STUN_TYPE.DEFUALT_AIR:
			host.player_animation_tool.start_animation(attacker_is_facing_right,default_stuns.air_stun,true,true)
			next_type = STUN_TYPE.DEFUALT_ON_FLOOR
		
		STUN_TYPE.DEFUALT_LAUNCH:
			host.player_animation_tool.start_animation(attacker_is_facing_right,default_stuns.launch,true,true)
			next_type = STUN_TYPE.DEFUALT_ON_FLOOR
	stun_has_started.emit(current_type)
	
func continue_stun():
	match current_type:
		STUN_TYPE.DEFUALT_ON_FLOOR when host.is_on_floor():
			host.velocity = Vector2.ZERO
			remaining_duration -= 1
			if remaining_duration <= 0:
				next_type = STUN_TYPE.DEFUALT_WAKEUP
			
		STUN_TYPE.DEFUALT_WAKEUP: 
			host.velocity = Vector2.ZERO
			remaining_duration -= 1
			host.primary_boxes_and_sprites.disable_all_pimary_boxes_exluding()
			if remaining_duration <= 0:
				end_stun()
			
		STUN_TYPE.CUSTOM, STUN_TYPE.BLOCK:
			remaining_duration -= 1
			if remaining_duration <= 0:
				host.velocity = Vector2.ZERO
				end_stun()
				
		
		
	if next_type != current_type:
		current_type = next_type
		match current_type:
			STUN_TYPE.DEFUALT_ON_FLOOR: remaining_duration = ON_FLOOR_TIME
			STUN_TYPE.DEFUALT_WAKEUP: remaining_duration = WAKE_UP_TIME
			STUN_TYPE.DEFUALT_KNOCK_DOWN: remaining_duration = 45

## ends the stun and clears info here only use when you want the entity to leave hit stun other wise set the next stun type 
func end_stun():
	stun_has_ended.emit()
	host.is_stuned = false
	remaining_duration = 0

func _physics_process(_delta: float) -> void:
	if host.is_stuned: continue_stun()
	pass

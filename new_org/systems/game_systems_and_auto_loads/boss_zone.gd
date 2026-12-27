class_name BossZone extends Area2D
@export var boss_scene: PackedScene
enum TRIGGER_TYPE {on_cutscene_end = 1,on_player_enter = 2}# may want to implemt or remove tigger type
@export var trigger_type: TRIGGER_TYPE = 1# may want to implemt or remove tigger type
signal boss_zone_done
var boss: EntityBase
var player: EntityBase
@export var cutsecene_on_done: CutsceneArea


func _ready() -> void:
	body_entered.connect(player_entered)
	
func player_entered(body) -> void:
	if (body is not EntityBase 
		or trigger_type == TRIGGER_TYPE.on_cutscene_end):# may want to implemt or remove tigger type
		return
	player = body
	boss = boss_scene.instantiate()
	self.add_child.call_deferred(boss)
	boss.health_component.zero_or_less_health.connect(boss_died)
	
func boss_died() -> void:
	boss_zone_done.emit()
	boss.queue_free()
	if cutsecene_on_done:
		cutsecene_on_done.start_cutscene(player)
	
	

	
	
	
	

@tool
class_name CutsceneArea extends Area2D
#TODO disable a few otehr improtn nodes for the player
#TODO make an auto load scene witch seems to be posible cool
#TODO make diolog have a typewriter effect feture creep?
var text_is_writing : bool
#TODO make a dialouge resource that takes strings and textures dor linerar flow of text 
@export var text: Array[String] =[
	"set of text 1 this fjfuiodsfniudnasfkndiuasbfyudba",
	"set of text 2 vkiomfdvjofdvdfnvdnsuicn",
	"set of text 3 asytvdatydvashbctasvcibysdvbtzuicybdsbyc"
	]
@export var new_position_ray: RayCast2D
@export var there_is_a_scene_change: bool
@export var the_next_scene: PackedScene
@export_group("not implemted yet")
#@export var is_there_a_menu: bool

#TODO decide on how you want to disable the cutscenes quefree or disabling or say it haapens agian 

signal cutscene_starting
signal cutscene_ending 

func _ready() -> void:
	if new_position_ray:
		new_position_ray.enabled = false
	body_entered.connect(start_cutscene)
	collision_mask = 2 # detect player body make sure body is corectly set



##starts cutscene is expexting enity base with colison layer 2 meaning a player
func start_cutscene(body):
	if body is not EntityBase: return
	var player: EntityBase = body 
	player.global_position = self.global_position
	MenuControllerRoot.dialogue_menu.start_dialogue(text)
	MenuControllerRoot.open_menu(MenuControllerRoot.dialogue_menu)
	cutscene_starting.emit()
	player.cutsecene_start()
	await MenuControllerRoot.dialogue_menu.dialogue_end
	end_cutscene(player)
		
func end_cutscene(player: EntityBase):
	if new_position_ray:
		player.position += new_position_ray.target_position
	if there_is_a_scene_change:
		get_tree().change_scene_to_packed.call_deferred(the_next_scene)
	player.cutsecene_end()
	cutscene_ending.emit()
	

## Extends [HitBoxArea] for hitboxes that persist beyond their spawning [Frame] — projectiles.
##
## Recommended to add via [Frame]'s add-projectile tool button rather than manually, since
## it wires up the required children automatically.[br]
## [member attached_to_entity] controls lifecycle: true means it behaves like a normal
## attached hitbox, following [Frame]/[Attack] timing and the entity's transform. False
## means it detaches on activation ([member top_level] is set true) and manages its own
## enable/disable state via [member is_active] until [member max_lifespan_in_frames] expires
## or it's manually reset.[br]
## [b]Known issue:[/b] a detached projectile's boxes can be disabled for one frame by its
## parent [Frame] advancing past it, before this class's own logic re-enables them.

@tool
class_name ProjectileArea extends HitBoxArea
var animation_tool: ProjectileAnimationTool
var is_active_previous: bool
var is_active: bool = false
var boxes: Array[CollisionShape2D]
@export var add_sprite_button: bool = false ## adds a Sprite2D to the frame
var sprites_array: Array[Sprite2D]
# animation stuff
@export_range(1,10) var animation_loops: int 
@export var animation_stuff: Array[ProjectileAnimationResource]


func _ready():
	super._ready()
	collision_mask = 6
	collision_layer = 6
	treat_as_projectile = true
	for child in get_children():
		if child is CollisionShape2D: boxes.append(child)
		if child is ProjectileAnimationTool: 
			animation_tool = child
			child.projectile = self
		if child is Sprite2D: sprites_array.append(child)
	if animation_stuff.is_empty():
		push_warning("ProjectileArea: animation_stuff is empty on " +str(get_parent().name) + " in " +str(get_parent().get_parent().name) + ", projectile will not move")

func launch(facing_right: bool, exclude: Node2D):
	attacker_to_exclude = exclude
	is_active = true
	animation_tool.start_animation(facing_right,animation_stuff)
	
func enable_disable_boxes():
	if is_active == true:
		for box in boxes:
			box.disabled = false
			box.visible = true
		for sprite in sprites_array:
			sprite.visible = true
	elif is_active == false:
		for box in boxes:
			box.disabled = true
			box.visible = false
		for sprite in sprites_array:
			sprite.visible = false


## adds a Sprite2D to the scene tree hidden by default to match frame disabled state
func add_new_sprite():
	var sprite: Sprite2D = Sprite2D.new()
	add_child(sprite)
	sprite.owner = get_tree().edited_scene_root
	sprites_array.append(sprite)
	print(get_children(true))
	print("added sprite")
	add_sprite_button = false
	
	
func _physics_process(_delta):
	if Engine.is_editor_hint(): 
		if add_sprite_button: add_new_sprite()
	else:
		enable_disable_boxes()
		

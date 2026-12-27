## the smothing curces should be treadis difrently for the entitys when thery 
##have their velocity changed and for the projectiles when they have their 
##posion changed
## this resurces holds the smothing of the animations and helper funtions
## you need to manualy set the dispacment for the x and y seprately then you can
## chose to smoothing using teh curves taht the highet of the cuve reperestes 
## the % of total dipalcment vs the width witch is % of total frames 
class_name ProjectileAnimationResource extends Resource
@export var smoothing_curve_x: Curve = null ## y compnent of Curve is % postion of the animation and the x is the % total frames
@export var smoothing_curve_y: Curve = null ## y compnent of Curve is % postion of the animation and the x is the % total frames
@export var time_in_frames: int = 30
@export var displacement: Vector2 

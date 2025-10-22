extends Control

@onready var tprogbar = $TextureProgressBar
@onready var fish = $Fish
@onready var target = $Target
@onready var timer = $Timer
@onready var tween = create_tween() 
@onready var tween2: Tween

var offset = Vector2(670, 0)
var offset_origin = Vector2(1, 0)



func _ready():
	pass # Replace with function body.


func _process(delta):
	move_fish()
	stop_fish()
	

func move_fish():
	tween.tween_property(fish, "position", offset, 3.0)
	tween.finished.connect(return_fish)


func return_fish():
		tween2 = create_tween()
		tween2.tween_property(fish, "position", offset_origin, 3.0)

func stop_fish():
	var input = Input.is_action_just_pressed("interact")
	if input:
		tween.kill()
		if tween2:
			tween2.kill()
	

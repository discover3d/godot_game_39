extends Area2D


onready var bigCircle = $BigCircle
onready var smallCircle = $BigCircle/SmallCircle

onready var max_distance = $CollisionShape2D.shape.radius
onready var originalPos = smallCircle.position




var touched = false
var mobile = false

func _ready():
	smallCircle.position = originalPos
	
	if OS.get_name() == "Android":
		mobile = true
	else:
		mobile = false

	
				
func _physics_process(delta):

	
	if mobile:
		if touched:
			smallCircle.global_position = get_global_mouse_position()
		
		
		if smallCircle.position.x > originalPos.x :
			Input.action_press("right")
		else:
			Input.action_release("right")
		if smallCircle.position.x < originalPos.x:
			Input.action_press("left")		
		else:
			Input.action_release("left")
		
		smallCircle.position.x = clamp(smallCircle.position.x, originalPos.x-max_distance, originalPos.x+max_distance)
		smallCircle.position.y = clamp(smallCircle.position.y, originalPos.y-max_distance, originalPos.y+max_distance)
	
		

func _on_BigCircle_pressed():
	touched = true
	

func _on_BigCircle_released():
	touched = false
	smallCircle.position = originalPos

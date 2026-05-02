extends KinematicBody2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var motion = Vector2.ZERO
onready var originalPos = position
var facingLeft = true
var dead = false
onready var curLevel = get_node("/root/Game").curLevel
onready var player = get_node("/root/Game/Level" + String(curLevel) + "/Player")
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	player = get_node("/root/Game/Level" + String(curLevel) + "/Player")
	curLevel = get_node("/root/Game").curLevel
	if !dead:
		$AnimatedSprite.play("walk")
		self.show()
		$BodyCollision.disabled = false
		if facingLeft:
			motion.x = -50
			if global_position.x < originalPos.x - 96:
				facingLeft = false
				
			$AnimatedSprite.flip_h = false
		else:
			motion.x = 50
			if global_position.x > originalPos.x:
				facingLeft = true
			
			$AnimatedSprite.flip_h = true
				
		motion = move_and_slide(motion)
		for index in get_slide_count():
				var collision = get_slide_collision(index)
				var body = collision.collider
				if body.name == "Player":
					if body.falling == false and !body.dead:
						body.shouldDie = true
	else:
		$BodyCollision.disabled = true
		self.hide()
		if player.dead:
			dead = false

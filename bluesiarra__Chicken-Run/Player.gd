extends KinematicBody2D


const UP = Vector2(0, -1)
const accel = 40
const topSpeed = 200
const jumpForce = 400
const gravity = 20
const maxFall = 400
const doubleJumpForce = 450

var dead = false
var startPos
var motion = Vector2.ZERO
var facingRight = true
var canDoubleJump = true
var numOfKeys = 0
var keysFound = [false, false, false]
var deathFlash
var touchingEnemy = false

export var falling = false
export var shouldDie = false

var levelCompleteScreen = false



# Called when the node enters the scene tree for the first time.
func _ready():
	startPos = position
	deathFlash = get_node("/root/Game/HUD/DeathFlash")
	deathFlash.hide()
	$DeathFlashTimer.one_shot = true
	
	



func die():
	dead = true
	keysFound = [false, false, false]
	get_node("../Key1").show()
	get_node("../Key2").show()
	get_node("../Key3").show()
	numOfKeys = 0
	$DeathFlashTimer.start()
	deathFlash.show()

func _physics_process(_delta):
	
	get_node("/root/Game/HUD/KeysLabel").text = "Keys Found: " + String(numOfKeys) + "/3"	
	
	
	#Check if all keys collected
	if numOfKeys == 3 or levelCompleteScreen:
		levelCompleteScreen = true
		get_node("/root/Game/HUD/Label").show()
		get_node("/root/Game/HUD/nextButton").show()
		get_node("/root/Game/HUD/replayButton").show()
		
		get_node("/root/Game/HUD/Joystick").hide()
		get_node("/root/Game/HUD/TouchScreenButton").hide()		
		
		get_node("/root/Game/HUD/nextButton").disabled = false
		get_node("/root/Game/HUD/replayButton").disabled = false	
	
	else:
		get_node("/root/Game/HUD/Label").hide()
		get_node("/root/Game/HUD/nextButton").hide()
		get_node("/root/Game/HUD/replayButton").hide()
		
		
		if get_node("/root/Game/HUD").mobile: 
			get_node("/root/Game/HUD/Joystick").show()
			get_node("/root/Game/HUD/TouchScreenButton").show()	
		
		get_node("/root/Game/HUD/nextButton").disabled = true
		get_node("/root/Game/HUD/replayButton").disabled = true			

	
	if get_node("/root/Game").justChangedLevel:
		get_node("/root/Game").justChangedLevel = false
		levelCompleteScreen = false
		numOfKeys = 0
		keysFound = [false, false, false]		
		
		
	if !levelCompleteScreen:
		
		if shouldDie:
			shouldDie = false
			die()
		
		#Gravity
		motion.y += gravity
		if motion.y > maxFall:
			motion.y = maxFall
		
		#Left-to-Right movement
		if Input.is_action_pressed("left"):
			motion.x -= accel
			facingRight = false
			
		elif Input.is_action_pressed("right"):
			motion.x += accel
			facingRight = true
		else:
			motion.x = 0
		
		motion.x = clamp(motion.x, -topSpeed, topSpeed)
		
		#Jump
		if Input.is_action_just_pressed("jump") :
			if is_on_floor():
				motion.y = -jumpForce
				canDoubleJump = true
				$JumpSoundPlayer.play()
			if motion.y > 0 and canDoubleJump:
				motion.y = -doubleJumpForce
				canDoubleJump = false
				$JumpSoundPlayer.play()
				
		if motion.y > 0 and !is_on_floor():
			falling = true
			
		if is_on_floor() and !touchingEnemy:
			falling = false
		
		#Move
		motion = move_and_slide(motion, UP)
		for index in get_slide_count():
			var collision = get_slide_collision(index)
			var body = collision.collider
			if body.name.left(5) == "Enemy":
				touchingEnemy = true
				if falling:
					body.dead = true
				else:
					die()
			else:
				touchingEnemy = false
		

	
		
		
		#Die
		if position.y > startPos.y + 300 and !dead:
			die()
		
		#Animations
		if facingRight:
			$AnimatedSprite.flip_h = false
		else:
			$AnimatedSprite.flip_h = true
			
		if motion.x != 0 and is_on_floor():
			$AnimatedSprite.play("run")
		else:
			$AnimatedSprite.play("idle")
		
	

		
	
#Spikes

func onSpikesCollision(_body):
	die()

#Keys
func findsKey1(_body):
	if !keysFound[0]:
		keysFound[0] = true
		numOfKeys += 1
		get_node("../Key1").hide()
		get_node("/root/Game/HUD/KeysLabel").text = "Keys Found: " + String(numOfKeys) + "/3"
		
func findsKey2(_body):
	if keysFound[1] == false:
		keysFound[1] = true
		numOfKeys += 1
		get_node("../Key2").hide()
		get_node("/root/Game/HUD/KeysLabel").text = "Keys Found: " + String(numOfKeys) + "/3"
	
func findsKey3(_body):
	if !keysFound[2]:
		keysFound[2] = true
		numOfKeys += 1
		get_node("../Key3").hide()
		get_node("/root/Game/HUD/KeysLabel").text = "Keys Found: " + String(numOfKeys) + "/3"
	
	
#Jump Pad

func onJumpPadCollision(_body):
	motion.y = -650
	$JumpSoundPlayer.play()
	canDoubleJump = true

#Death Timer
func _on_DeathFlashTimer_timeout():
	dead = false
	position = startPos
	deathFlash.hide()

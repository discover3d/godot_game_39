extends CanvasLayer


# Declare member variables here. Examples:
# var a = 2
# var b = "text"

export var mobile = false
onready var game = get_node("/root/Game")

# Called when the node enters the scene tree for the first time.
func _ready():
	if OS.get_name() == "Android":
		mobile = true
		$Joystick.show()
		$TouchScreenButton.show()
	else:
		mobile = false
		$Joystick.hide()
		$TouchScreenButton.hide()
		
	$nextButton.disabled = true
	$replayButton.disabled = true

func _process(_delta):
	$FPSLabel.text = "FPS: " + String(Engine.get_frames_per_second())
	
func _on_TouchScreenButton_pressed():
	if mobile:
		Input.action_press("jump")



func _on_TouchScreenButton_released():
	if mobile:
		Input.action_release("jump")
		

func _on_nextButton_button_down():
	if game.curLevel < 2:
		game.willChangeLevel = true
		game.changeTo = game.curLevel + 1
		
		$nextButton.disabled = true
		$nextButton.hide()
		$replayButton.disabled = true
		$replayButton.hide()
		$Label.hide()



func _on_replayButton_button_down():
	if game.curLevel < 3:
		game.willChangeLevel = true
		game.changeTo = game.curLevel
		
		$nextButton.disabled = true
		$nextButton.hide()
		$replayButton.disabled = true
		$replayButton.hide()
		$Label.hide()

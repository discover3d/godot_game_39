extends Node2D


export var curLevel = 3
export var willChangeLevel = false
export var changeTo = 0
export var justChangedLevel = false
# Called when the node enters the scene tree for the first time.
func _ready():

	var newLevel = load("res://Levels/Level" + String(curLevel) + ".tscn")
	self.add_child(newLevel.instance())
	#$BGMusic.play()

	
	
func changeLevel(levelNum):
	var newLevel = load("res://Levels/Level" + String(levelNum) + ".tscn")

	self.remove_child(get_node("/root/Game/Level" + String(curLevel)))
	self.add_child(newLevel.instance())

	
	curLevel = levelNum
	justChangedLevel = true
			
	
func _process(_delta):
	if willChangeLevel:
		changeLevel(changeTo)
		willChangeLevel = false
		


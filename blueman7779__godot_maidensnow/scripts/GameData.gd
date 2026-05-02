class_name GameData
extends Resource

## ゲームの全体的なデータ管理を行うシングルトン
## RPG Maker VX Aceからの移植データを統括管理

# プレイヤーデータ
@export var player_name: String = "ローラン"
@export var player_level: int = 1
@export var player_exp: int = 0
@export var player_hp: int = 100
@export var player_mp: int = 30

# 装備システム
@export var equipped_items: Dictionary = {}
@export var inventory: Dictionary = {}

# ゲーム進行
@export var current_map: String = ""
@export var game_variables: Dictionary = {}
@export var game_switches: Dictionary = {}

# 言語設定
@export var current_language: String = "japanese"

func _init():
	print("GameData初期化完了") 
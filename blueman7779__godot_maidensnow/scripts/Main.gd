extends Node2D

# 簡単なテスト用メインスクリプト

func _ready():
	print("=== MaiDenSnow Eve - Godot版テスト ===")
	print("プロジェクト正常起動")
	print("基本システム構築完了")
	
	# UIノードの確認
	var ui_node = get_node_or_null("UI")
	if ui_node:
		print("UIノード見つかりました")
	else:
		print("UIノードが見つかりません")
	
	# プレイヤーノードの確認
	var player_node = get_node_or_null("Player")
	if player_node:
		print("プレイヤーノード見つかりました")
	else:
		print("プレイヤーノードが見つかりません")

func _input(event):
	if event.is_action_pressed("ui_accept"):
		print("Enterキーが押されました")
	
	if event.is_action_pressed("ui_cancel"):
		print("Escapeキーが押されました")
		
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_F1:
			print("F1キー: テスト機能")
		elif event.keycode == KEY_F2:
			print("F2キー: テスト機能")
		elif event.keycode == KEY_Q:
			print("終了します")
			get_tree().quit() 
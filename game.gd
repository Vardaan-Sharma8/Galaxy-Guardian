extends Node2D

@onready var lazer_scene : PackedScene = load("res://lazer.tscn")
@onready var player: CharacterBody2D = $Player

func _on_player_shoot_lazer() -> void:
	var lazer = lazer_scene.instantiate()
	$Lazers.add_child(lazer)
	lazer.position = player.muzzel.global_position

extends Control

@export var animation_player: AnimationPlayer

func _on_gem_player_won() -> void:
	animation_player.play("ending")
	await animation_player.animation_finished
	visible = true

func _on_replay_button_down() -> void:
	get_tree().reload_current_scene()

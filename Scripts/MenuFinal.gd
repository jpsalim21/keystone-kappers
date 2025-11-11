extends MarginContainer

@onready var label: Label = $Panel2/Label

func aparecer(playerGanhou : bool):
	visible = true
	if playerGanhou:
		label.text = "Venceu!"
	else:
		label.text = "Perdeu!"

func _on_recomecar_pressed() -> void:
	get_tree().reload_current_scene()

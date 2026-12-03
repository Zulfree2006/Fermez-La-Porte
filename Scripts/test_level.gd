extends Node2D

@onready var lever = $Lever
@onready var door = $Door
@onready var message_label: Label = $UI/Label

var level_finished := false

func _ready() -> void:
	lever.toggled.connect(door.set_open)
	door.player_entered.connect(_on_player_entered_door)

func _on_player_entered_door(body: Node2D) -> void:
	if level_finished:
		return
	level_finished = true
	message_label.show()
	await get_tree().create_timer(3.0).timeout
	get_tree().quit()

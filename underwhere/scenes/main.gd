extends Node3D

var key = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.d
func _process(delta: float) -> void:
	$CamOrigin.position = lerp($CamOrigin.position, $Player.position, 0.05)
	if $Player.position.y <= -20:
		get_tree().change_scene_to_file("res://scenes/lose/lose.tscn")


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		key = true
		$Area3D.queue_free()


func _on_area_3d_2_body_entered(body: Node3D) -> void:
	if body.name == "Player" and key:
		get_tree().change_scene_to_file("res://scenes/win/win.tscn")

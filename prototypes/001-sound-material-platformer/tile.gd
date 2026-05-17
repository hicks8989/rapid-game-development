extends StaticBody3D

@onready var mesh: MeshInstance3D = $MeshInstance3D

var is_bouncy := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if mesh.material_override == null:
		mesh.material_override = StandardMaterial3D.new()
	update_visual()

func toggle_bounce():
	is_bouncy = !is_bouncy
	update_visual()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_visual():
	if is_bouncy:
		mesh.material_override.albedo_color = Color.GREEN
	else:
		mesh.material_override.albedo_color = Color.GRAY

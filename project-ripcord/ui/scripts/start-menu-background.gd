extends ColorRect
@export var center_offset_start: float = 1;
@export var center_offset_final: float = -0.11;
@export var amplitude_start:float = 1;
@export var amplitude_final:float = 1;

var center_offset: float:
	get:
		return center_offset;
	set(val):
		center_offset = val;
		(material as ShaderMaterial).set_shader_parameter("center_offset", Vector2(0, center_offset));

var amplitude:float:
	get:
		return amplitude;
	set(val):
		amplitude = val;
		(material as ShaderMaterial).set_shader_parameter("amplitude_scale", amplitude);
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_animate_in()
	
func _animate_in():
	var t := create_tween()
	t.set_ease(Tween.EASE_OUT);
	t.set_trans(Tween.TRANS_QUAD);
	t.set_parallel()
	t.tween_property(self, "center_offset", center_offset_final, 0.5).from(center_offset_start);
	t.tween_property(self, "amplitude", amplitude_final, 0.5).from(amplitude_start);

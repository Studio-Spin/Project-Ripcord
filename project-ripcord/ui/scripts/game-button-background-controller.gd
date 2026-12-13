extends Control

@export_group("Animation")
@export var animation_time:float = 0.1;

@export_range(0.5, 1.5, 0.01, "or_greater") var hover_scale = 1.1;
func animate_movement(new_scale:float):
	var t := create_tween();
	t.set_ease(Tween.EASE_OUT);
	t.set_trans(Tween.TRANS_CIRC);
	#t.set_parallel();
	#t.tween_property(self, "offset_transform_rotation", new_rotation, animation_time);
	t.tween_property(self, "offset_transform_scale", Vector2(new_scale, new_scale), animation_time);

func mouse_over():
	animate_movement(hover_scale);
	
	
func mouse_out():
	animate_movement(1);

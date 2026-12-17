@tool
extends Polygon2D

@export_tool_button("Insert Geometry") var c = append_current_geometry;
@export_tool_button("Save Geometry to Current") var c2 = save_current_geometry;

@export var saved_geometry: Array[PackedVector2Array];
@export_custom(PROPERTY_HINT_RANGE, "") var current_index: int:
	get:
		return current_index;
	set(val):
		current_index = val;
		polygon = saved_geometry[current_index]

func validate_saved_geometry_not_empty():
	if (saved_geometry == null):
		saved_geometry = [[]];

func append_current_geometry():
	validate_saved_geometry_not_empty()
	print('hi')
	saved_geometry.push_back(polygon);
	current_index = saved_geometry.size() - 1;
	notify_property_list_changed()
	
	pass;
func save_current_geometry():
	validate_saved_geometry_not_empty()
	
	saved_geometry[current_index] = polygon;
	notify_property_list_changed()
	
func _validate_property(property: Dictionary) -> void:
	if (property["name"] == "current_index"):
		print("hi")
		property["hint_string"] = "0,%s,1" % [saved_geometry.size() - 1];


func _ready() -> void:
	if (Engine.is_editor_hint()):
		
		return;
	polygon = saved_geometry[0];
	var t := create_tween()
	t.set_loops();
	t.tween_interval(0.5);
	t.loop_finished.connect(set_index);
	
func set_index(looping_index:int):
	current_index = looping_index % saved_geometry.size();

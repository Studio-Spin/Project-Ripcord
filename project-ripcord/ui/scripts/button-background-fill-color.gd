extends Polygon2D

@export_group("In sync with Themes")
@export var normal: Color = Color.WHITE;
@export var hover: Color = Color.WHITE;
@export var pressed: Color = Color.WHITE;

var _hovered: bool = false;

func mouse_over():
	_hovered = true;
	color = hover;

func mouse_out():
	_hovered = false;
	color = normal;

func mouse_pressed():
	color = pressed;

func mouse_release():
	color = hover if _hovered else normal;

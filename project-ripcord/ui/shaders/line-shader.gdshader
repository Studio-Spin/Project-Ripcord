shader_type canvas_item;

uniform vec4 line_color: source_color;
uniform vec4 left_color: source_color;
uniform vec4 right_color: source_color;

uniform float rotation_radians: hint_range(-3.14, 3.14, 0.01) = 0;

uniform float uv_line_location = 0;
uniform float uv_line_width = 0;
mat2 rotate2d(float _angle){
	
	return mat2(vec2(cos(_angle),-sin(_angle)),
				vec2(sin(_angle),cos(_angle)));
}

vec4 get_color(vec2 uv)
{
	float x = uv.x;
	
	float diff = (uv_line_location + 0.015 * cos(TIME)) - x;
	float abs_diff = abs(diff);
	float is_line =  step(abs_diff, uv_line_width);
	float is_left = (sign(diff) + 1.) * 0.5;
	vec4 bg = mix(left_color, right_color, 1.-is_left);
	return mix(bg, line_color, is_line);
}
void fragment() {
	vec2 uv = UV - vec2(0.5);
	uv *= rotate2d(rotation_radians + 0.02 * sin(TIME * 0.5));
	
	COLOR = get_color(uv);
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

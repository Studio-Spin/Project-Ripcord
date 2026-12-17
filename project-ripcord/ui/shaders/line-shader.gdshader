shader_type canvas_item;

group_uniforms Backdrop_Main;
uniform vec4 line_color: source_color;
uniform vec4 left_color: source_color;
uniform vec4 right_color: source_color;

uniform float rotation_radians: hint_range(-3.14, 3.14, 0.01) = 0;

uniform float uv_line_location = 0;
uniform float uv_line_width = 0;
uniform float line_movement_strength = 1;
uniform float line_rotation_strength = 1;

group_uniforms Right_side_texture;
uniform sampler2D right_side_texture:filter_nearest;
group_uniforms Right_side_squares;
uniform float square_size;
uniform vec2 square_ratio;
uniform float square_inner_threshold;
uniform vec2 square_scroll_direction_speed;
uniform vec4 inner_square_color: source_color;
mat2 rotate2d(float _angle){
	
	return mat2(vec2(cos(_angle),-sin(_angle)),
				vec2(sin(_angle),cos(_angle)));
}
float is_on_edge_of_diamond(vec2 _uv)
{
	vec2 square = vec2(square_size * square_ratio.x / square_ratio.y, square_size);
	
	_uv = fract((_uv + TIME * square_scroll_direction_speed) / square);
	
	_uv = abs(_uv - vec2(0.5));
	float threshold = (_uv.x + _uv.y);
	return step(threshold, square_inner_threshold);
	
}
vec4 get_color(vec2 original_uv)
{
	vec2 uv = original_uv - vec2(0.5);
	uv *= rotate2d(rotation_radians + 0.02 * sin(TIME * 0.5) * line_rotation_strength);
	float x = uv.x;
	
	float diff = (uv_line_location + 0.015 * cos(TIME) * line_movement_strength) - x;
	float abs_diff = abs(diff);
	float is_line =  step(abs_diff, uv_line_width);
	float is_left = (sign(diff) + 1.) * 0.5;
	vec4 right = mix(right_color, inner_square_color, is_on_edge_of_diamond(original_uv)) + texture(right_side_texture, original_uv).r * 0.2;
	vec4 bg = mix(left_color, right, 1.-is_left);
	return mix(bg, line_color, is_line);
}


void fragment() {
	
	
	
	COLOR = get_color(UV);
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

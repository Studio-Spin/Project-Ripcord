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

group_uniforms Left_side_texture;
uniform sampler2D left_side_texture: filter_linear_mipmap_anisotropic, repeat_enable;
group_uniforms Right_side_texture;
uniform sampler2D right_side_texture: filter_linear_mipmap_anisotropic, repeat_enable;
uniform float texture_sample_scale = 1.;
uniform float right_side_texture_strength = 0.2;
group_uniforms Right_side_squares;
uniform float square_size;
uniform vec2 square_ratio;
uniform float square_inner_threshold;
uniform vec2 square_scroll_direction_speed;
uniform float scroll_rotation_radians: hint_range(-3.14, 3.14, 0.01) = 0;
uniform vec4 inner_square_color: source_color;
mat2 rotate2d(float _angle){
	
	return mat2(vec2(cos(_angle),-sin(_angle)),
				vec2(sin(_angle),cos(_angle)));
}
float is_on_edge_of_diamond(vec2 _uv)
{
	vec2 og_uv = _uv;
	mat2 rot = rotate2d(scroll_rotation_radians);
	_uv *= rotate2d(scroll_rotation_radians);
	//_uv += TIME * square_scroll_direction_speed;
	vec2 square = vec2(square_size * square_ratio.x / square_ratio.y, square_size);
	
	vec2 uv_offset = vec2(0.005 * cos(og_uv.y + TIME), 0.02* sin(og_uv.x * 16. + TIME));
	_uv += uv_offset;
	//_uv.y += sin(_uv.x * 2. + TIME * 0.02);
	_uv = fract((_uv) / square);
	
	//_uv += TIME*square_scroll_direction_speed;
	vec2 unrotated_uv = _uv * rotate2d(-scroll_rotation_radians);
	_uv = abs(unrotated_uv - vec2(0.5));
	//_uv *= rotate2d(-scroll_rotation_radians);
	//float threshold = _uv.x * _uv.x + _uv.y * _uv.y;
	float threshold = _uv.x + _uv.y;
	//return threshold;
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
	vec4 right = mix(right_color, inner_square_color, is_on_edge_of_diamond(original_uv)) + texture(right_side_texture, original_uv * texture_sample_scale).r * right_side_texture_strength;
	vec4 left = mix(left_color, texture(left_side_texture, original_uv * texture_sample_scale), 0.05);
	vec4 bg = mix(left, right, 1.-is_left);
	return mix(bg, line_color, is_line);
}


void fragment() {
	
	COLOR = get_color(UV);
}

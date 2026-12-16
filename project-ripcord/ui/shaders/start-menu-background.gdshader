shader_type canvas_item;

uniform vec4 left_color: source_color = vec4(1,1,1,1);
uniform vec4 right_color: source_color = vec4(0, 0, 0, 1);
uniform vec2 center_offset = vec2(0);
uniform float rotation_radians: hint_range(-3.14, 3.14, 0.01) = 0;
//uniform float step_width = 0.01;

uniform float period_scale = 1.;
uniform float amplitude_scale = 1.;


float get_proper_sample_position(float x, float _step)
{
	float left = round(x / _step) * _step;
	float right = round((x + _step) / _step) * _step;
	return mix(left, right, (x - _step) / (right - left));	
}
float over_under_function(vec2 uv)
{
	//from desmos
	//f\left(x\right)\ =\ 0.2\cdot\sin\left(2\pi\ \cdot x\right)\ +\ 0.2\cdot\sin\left(x\ +\ 2.3\right)\ -\ 0.1\cdot\sin\left(2\pi\cdot x\ -\ 21\right)
	//float x = get_proper_sample_position(uv.x, step_width);
	float x = uv.x;
	float y = 0.1 * sin(3. * PI * x) + 0.2 * sin(0.5* x + 2.3) - 0.1 * sin(PI * x - 21.);
	
	float proper_period_sin = sin(PI * uv.x);
	float diff = uv.y - y;
	diff = clamp(diff * 1000., 0., 1.);
	return diff;
}
mat2 rotate2d(float _angle){
	
	return mat2(vec2(cos(_angle),-sin(_angle)),
				vec2(sin(_angle),cos(_angle)));
}
void fragment() {
	vec2 uv = UV - vec2(0.5);
	uv *= rotate2d(rotation_radians);
	
	COLOR = mix(left_color, right_color, over_under_function(vec2(uv.x * period_scale, uv.y* amplitude_scale ) + center_offset + vec2(TIME * 0.2 * period_scale, 0.)));
	
}

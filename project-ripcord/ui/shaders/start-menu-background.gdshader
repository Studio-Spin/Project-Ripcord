shader_type canvas_item;

group_uniforms Wiggly_Line;
uniform vec4 left_color: source_color = vec4(1,1,1,1);
uniform vec4 right_color: source_color = vec4(0, 0, 0, 1);
uniform vec2 center_offset = vec2(0);
uniform float wiggle_rotation_radians: hint_range(-3.14, 3.14, 0.01) = 0;
uniform float period_scale = 1.;
uniform float amplitude_scale = 1.;
uniform int pulsate_fps = 4;
group_uniforms Lines;
uniform vec4 line_color : source_color;  
uniform float line_rotation_radians: hint_range(-3.14, 3.14, 0.01) = 0;
uniform float speed = 10.0; 
uniform vec2 line_start_offset = vec2(0);
uniform float line_scale = 1.;


float over_under_function(vec2 uv)
{
	//from desmos
	//f\left(x\right)\ =\ 0.2\cdot\sin\left(2\pi\ \cdot x\right)\ +\ 0.2\cdot\sin\left(x\ +\ 2.3\right)\ -\ 0.1\cdot\sin\left(2\pi\cdot x\ -\ 21\right)
	float x = uv.x;
	float y = 0.1 * sin(3. * PI * x) + 0.2 * sin(0.5* x + 2.3) - 0.1 * sin(PI * x - 21. + TIME*0.2);
	
	float proper_period_sin = sin(PI * uv.x);
	float diff = uv.y - y;
	diff = clamp(diff * 1000., 0., 1.);
	return diff;
}

mat2 rotate2d(float _angle){
	
	return mat2(vec2(cos(_angle),-sin(_angle)),
				vec2(sin(_angle),cos(_angle)));
}
float stripe(vec2 uv) {
	
	return cos(uv.y * uv.y + TIME*speed);
}
void fragment() {
	
	// part 1 - wiggly line
	
	vec2 uv = UV - vec2(0.5);
	uv *= rotate2d(wiggle_rotation_radians);
	
	float color_lerp = over_under_function(vec2(uv.x * period_scale, uv.y* amplitude_scale ) + center_offset + vec2(TIME * 0.2 * period_scale, 0.));
	
	
	uv = UV;
	uv *= rotate2d(line_rotation_radians);
	uv += line_start_offset;
	uv *= line_scale;
	float line = stripe(uv);
	line = step(line, 0.95);
	//vec4 if_fill_color = mix(right_color, line_color, 1.-line);
	COLOR = mix(left_color, right_color, color_lerp);
	
	
	
	// part 2 - side bars
}

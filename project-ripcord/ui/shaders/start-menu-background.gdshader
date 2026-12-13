shader_type canvas_item;

uniform vec4 left_color: source_color = vec4(1,1,1,1);
uniform vec4 right_color: source_color = vec4(0, 0, 0, 1);
uniform float rotation_radians: hint_range(-3.14, 3.14, 0.01) = 0;

float over_under_function(float UVx)
{
	float sinX = sin(UVx);
	float sin3 = sinX * sinX * sinX;
	
	float sin2 = sinX * sinX;
	float cosX = cos(UVx);
	float diff = UVx - sinX;
	diff = clamp(diff * 1000., 0., 1.);
	return diff;
}
mat2 rotate2d(float _angle){
	
	return mat2(vec2(cos(_angle),-sin(_angle)),
				vec2(sin(_angle),cos(_angle)));
}
void fragment() {
	vec2 uv = (UV - vec2(0.5))*2.;
	uv *= rotate2d(rotation_radians);
	
	COLOR = mix(left_color, right_color, over_under_function(uv.x));
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

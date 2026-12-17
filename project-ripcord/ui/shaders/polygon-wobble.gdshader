shader_type canvas_item;

uniform float fps = 4;
uniform float shimmer_strength = 1;
uniform int frame_count:hint_range(1,24,1) = 3;
uniform int random_ish_seed = 0;

float random (vec2 uv) {
	return fract(sin(dot(uv.xy,
		vec2(12.9898,78.233))) * 43758.5453123);
}
vec2 random_vector(float _frame_count, vec2 position)
{
	return vec2(random(position * sin(_frame_count * 0.2f) * 0.5f), random(-position * cos(_frame_count) * 0.5f));
}
void vertex() {
	float frame_counter = float(int(floor(TIME * fps)) % frame_count) + float(random_ish_seed);
	
	VERTEX += (random_vector(frame_counter, VERTEX) - vec2(0.5)) * shimmer_strength;
	// Called for every vertex the material is visible on.
}

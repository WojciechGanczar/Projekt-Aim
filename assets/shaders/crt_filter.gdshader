shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear;
uniform float blur_strength : hint_range(0.0, 1.5) = 0.75;
uniform float aberration : hint_range(0.0, 1.0) = 0.5;
uniform float vignette_strength : hint_range(0.0, 1.0) = 0.5;
uniform float curvature : hint_range(0.0, 0.05) = 0.025;
uniform float scanline_strength : hint_range(0.0, 0.2) = 0.1;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 uv = SCREEN_UV - vec2(0.5);
	float d = dot(uv, uv);
	uv = uv * (1.0 + d * curvature);
	uv += vec2(0.5);
	
	float step = SCREEN_PIXEL_SIZE.x * blur_strength;
	float offset = SCREEN_PIXEL_SIZE.x * aberration;
	vec3 left = texture(screen_tex, uv - vec2(step, 0.0)).rgb;
	vec3 center = texture(screen_tex, uv).rgb;
	vec3 right = texture(screen_tex, uv + vec2(step, 0.0)).rgb;
	vec3 blurred = (left + center + right) / 3.0;
	
	blurred.r = texture(screen_tex, uv - vec2(offset, 0.0)).r;
	blurred.b = texture(screen_tex, uv + vec2(offset, 0.0)).b;
	
	float dist = distance(uv, vec2(0.5, 0.5));
	float vignette = 1.0 - (dist * dist * vignette_strength);
	blurred *= vignette;
	
	vec2 edge = abs(uv - vec2(0.5));
	blurred = blurred * smoothstep(0.5, 0.495, edge.x) * smoothstep(0.5, 0.495, edge.y);
	
	float scanline = sin(SCREEN_UV.y * 240.0 * 3.14159 * 2.0);
	float scanline_mask = 1.0 - ((scanline * 0.5 + 0.5) * scanline_strength);
	
	blurred *= scanline_mask;
	
	COLOR = vec4(blurred, 1.0);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

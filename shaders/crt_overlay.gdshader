shader_type canvas_item;

uniform float scanline_intensity : hint_range(0.0, 1.0) = 0.08;
uniform float scanline_frequency : hint_range(100.0, 1000.0) = 400.0;
uniform float vignette_intensity : hint_range(0.0, 1.0) = 0.4;
uniform float chromatic_aberration : hint_range(0.0, 5.0) = 0.8;
uniform float flicker_intensity : hint_range(0.0, 0.1) = 0.02;
uniform float noise_intensity : hint_range(0.0, 0.2) = 0.03;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

float random(vec2 uv) {
	return fract(sin(dot(uv, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec2 uv = SCREEN_UV;
	float aberration = chromatic_aberration / 1000.0;
	float r = texture(screen_texture, uv + vec2(aberration, 0.0)).r;
	float g = texture(screen_texture, uv).g;
	float b = texture(screen_texture, uv - vec2(aberration, 0.0)).b;
	float a = texture(screen_texture, uv).a;
	vec4 color = vec4(r, g, b, a);

	// Scanlines
	float scanline = sin(uv.y * scanline_frequency * PI) * 0.5 + 0.5;
	scanline = pow(scanline, 1.5);
	color.rgb -= scanline * scanline_intensity;

	// Vignette
	vec2 center = uv - 0.5;
	float vignette = 1.0 - dot(center, center) * vignette_intensity * 2.0;
	vignette = clamp(vignette, 0.0, 1.0);
	color.rgb *= vignette;

	// Flicker
	float flicker = 1.0 - flicker_intensity * random(vec2(TIME * 0.1, 0.0));
	color.rgb *= flicker;

	// Film grain
	float noise = random(uv + vec2(TIME * 0.01, TIME * 0.02)) * noise_intensity;
	color.rgb += noise - noise_intensity * 0.5;

	COLOR = color;
}

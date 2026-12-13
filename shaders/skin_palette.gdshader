shader_type spatial;
render_mode cull_disabled;
// A pixel-textured skin whose scales, belly, bone and eyes can each take another colour. The mask
// (R scales, G belly and chest, B bone, A eyes) says which a pixel is; a recoloured pixel gets the
// chosen colour times its own brightness over the region's mean, so the painted relief stays.

uniform sampler2D albedo_tex : source_color, filter_nearest_mipmap, repeat_disable;
uniform sampler2D mask_tex : filter_nearest, repeat_disable;
uniform float roughness = 0.85;
uniform vec4 source_luma = vec4(0.1);        // mean linear brightness of scales, belly, bone, eyes
uniform vec4 contrast = vec4(1.0);           // how much of the texture's own light and dark each region keeps
// Chosen colours (rgb, linear); a = 0 keeps the texture's own.
uniform vec4 scale_color : source_color = vec4(0.0);
uniform vec4 belly_color : source_color = vec4(0.0);
uniform vec4 bone_color : source_color = vec4(0.0);
uniform vec4 eye_color : source_color = vec4(0.0);
uniform float eye_glow = 0.5;
uniform float eye_roughness = 0.12;

// Brighter than 0.6 is squeezed towards 1 instead of cut, so highlights keep their relief.
vec3 shoulder(vec3 c) {
	vec3 over = max(c - 0.6, vec3(0.0));
	return min(c, vec3(0.6)) + 0.4 * (vec3(1.0) - exp(-over / 0.4));
}

vec3 recolor(vec3 base, vec4 target, float luma, float mean_luma, float keep, float weight) {
	float relief = clamp(pow(luma / max(mean_luma, 1e-4), keep), 0.0, 2.5);
	return mix(base, shoulder(target.rgb * relief), weight * target.a);
}

void fragment() {
	vec3 col = texture(albedo_tex, UV).rgb;
	vec4 m = texture(mask_tex, UV);
	float luma = dot(col, vec3(0.2126, 0.7152, 0.0722));
	vec3 out_col = recolor(col, scale_color, luma, source_luma.x, contrast.x, m.r);
	out_col = recolor(out_col, belly_color, luma, source_luma.y, contrast.y, m.g);
	out_col = recolor(out_col, bone_color, luma, source_luma.z, contrast.z, m.b);
	out_col = recolor(out_col, eye_color, luma, source_luma.w, contrast.w, m.a);
	ALBEDO = out_col;
	ROUGHNESS = mix(roughness, eye_roughness, m.a);
	EMISSION = out_col * m.a * eye_glow;  // the pupil, being black, stays dark
}

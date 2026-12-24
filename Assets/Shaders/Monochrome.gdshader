shader_type canvas_item;
// Redraws a coloured pixel-art sprite in the game's black and white: the edge
// of its silhouette becomes a white outline, and inside it light pixels turn
// white, middling ones grey and dark ones black.

uniform vec4 grey : source_color = vec4(0.42, 0.42, 0.48, 1.0);
// Brightness above which an inside pixel is white, and above which it is grey.
// With grey_above at or over white_above, there is no grey.
uniform float white_above = 0.6;
uniform float grey_above = 0.3;

// Whether the pixel at uv, whose colour is sample, is see-through. Past the
// texture's own edge counts as clear, so a sprite cropped tight to its pixels
// is still outlined there.
bool clear(vec4 sample, vec2 uv) {
	return sample.a < 0.5 || uv.x < 0.0 || uv.y < 0.0 || uv.x > 1.0 || uv.y > 1.0;
}

void fragment() {
	vec4 colour = texture(TEXTURE, UV);
	if (colour.a < 0.5) {
		COLOR = vec4(0.0);
	} else {
		vec2 right = UV + vec2(TEXTURE_PIXEL_SIZE.x, 0.0);
		vec2 left = UV - vec2(TEXTURE_PIXEL_SIZE.x, 0.0);
		vec2 below = UV + vec2(0.0, TEXTURE_PIXEL_SIZE.y);
		vec2 above = UV - vec2(0.0, TEXTURE_PIXEL_SIZE.y);
		bool edge = clear(texture(TEXTURE, right), right)
				|| clear(texture(TEXTURE, left), left)
				|| clear(texture(TEXTURE, below), below)
				|| clear(texture(TEXTURE, above), above);
		float brightness = dot(colour.rgb, vec3(0.299, 0.587, 0.114));
		if (edge || brightness > white_above) {
			COLOR = vec4(1.0);
		} else if (brightness > grey_above) {
			COLOR = grey;
		} else {
			COLOR = vec4(0.0, 0.0, 0.0, 1.0);
		}
	}
}

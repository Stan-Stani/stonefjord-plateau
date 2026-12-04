shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_nearest;

// ellipseish
uniform vec2 size = vec2(16.0, 16.0);

uniform vec4 tone0 : source_color;
uniform vec4 tone1 : source_color;
uniform vec4 tone2 : source_color;
uniform vec4 tone3 : source_color;



void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	// Represents an art pixel
	vec2 px = floor(UV * size) + 0.5;
	// d represents distance to center
	vec2 d = (px / size - 0.5) * 2.0;
	
	
	//COLOR = vec4(px / size, 0.0, 1.0);
	
	if (dot(d, d) > 1.0) {
		discard;
	}
	
	 // Which tone is underneath?
    vec3 behind = texture(screen_tex, SCREEN_UV).rgb;
    vec3 tones[4] = vec3[4](tone0.rgb, tone1.rgb, tone2.rgb, tone3.rgb);
    int idx = 0;
    float best = 99.0;
    for (int i = 0; i < 4; i++) {
        float dist = distance(behind, tones[i]);
        if (dist < best) { best = dist; idx = i; }
    }

    // One step darker, stopping at black
    COLOR = vec4(tones[max(idx - 1, 0)], 1.0);
	
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

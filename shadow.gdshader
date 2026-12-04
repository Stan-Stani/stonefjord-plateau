shader_type canvas_item;

uniform sampler2D screen_text : hint_screen_texture, filter_nearest;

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
	vec2 px = floor(UV * size) + 0.5;
	//vec2 d = (px / size - 0.5) * 2.0;
	
	float value = fract(sin(dot(px, vec2(12.9898, 78.233))) * 43758.5453);
	
	COLOR = vec4(px / size, 0.0, 1.0);
	
	//if (dot(d, d) > 1.0) {
		//discard;
	//}
	
	
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

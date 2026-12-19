shader_type canvas_item;

uniform float width_in_art_pixels = 8.0;
uniform float height_in_art_pixels = 8.0;



void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {

bool is_in_even_art_width_coord = mod(floor(UV.x * width_in_art_pixels), 2.0) == 0.0;
bool is_in_even_art_height_coord = mod(floor(UV.y * height_in_art_pixels), 2.0) == 0.0;

if (is_in_even_art_width_coord && is_in_even_art_height_coord) {
	COLOR = vec4(0,0.5,0.5,1.0);
}

if (!is_in_even_art_width_coord && is_in_even_art_height_coord) {
	COLOR = vec4(0,0.25,0.25,1.0);
}

if (!is_in_even_art_width_coord && !is_in_even_art_height_coord) {
	COLOR = vec4(0,0.5,0.5,1.0);
}

if (is_in_even_art_width_coord && !is_in_even_art_height_coord) {
	COLOR = vec4(0,0.25,0.25,1.0);
}

}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

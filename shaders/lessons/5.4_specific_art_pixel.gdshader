shader_type canvas_item;

uniform float width_in_art_pixels = 2.0;
uniform float height_in_art_pixels = 2.0;



void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {

float art_x = floor(UV.x * width_in_art_pixels);
float art_y = floor(UV.y * height_in_art_pixels);

if (art_x == 1.0 && art_y == 0.0) {
	COLOR = vec4(0.0, 0.0, 0.0, 1.0);
}






}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

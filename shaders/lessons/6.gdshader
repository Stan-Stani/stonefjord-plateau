shader_type canvas_item;

uniform int width_sprite_in_art_pixels = 16;
uniform int height_sprite_in_art_pixels = 16;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
COLOR = vec4(1.0,1.0,1.0,1.0);

float what_x_in_art_pixels = floor(UV.x * float(width_sprite_in_art_pixels)) + 0.5;
float what_y_in_art_pixels = floor(UV.y * float(height_sprite_in_art_pixels)) + 0.5;

vec2 coordInCenterOriginSystem = vec2(2,2) * vec2((float(what_x_in_art_pixels) / float(width_sprite_in_art_pixels)), (float(what_y_in_art_pixels)) / float(height_sprite_in_art_pixels))- vec2(1,1);

	// using pythagorean theorem to make everything inside unit circle
	// white, but don't need sqrt because sqrt of 1 is 1
	if (coordInCenterOriginSystem.x * coordInCenterOriginSystem.x 
	+ coordInCenterOriginSystem.y * coordInCenterOriginSystem.y
	<= 1.0) {
		
		COLOR = vec4(0.0, 0.0, 0.0, 1.0);
		//if (what_x_art_pixel % 2 == 0) {
		//	COLOR = vec4(1.0, 0.0, 0.0, 1.0);
		//}
		
		//if (UV.x < .5) {
		//	COLOR = vec4(1.0, 1.0, 0.0, 1.0);
		//}
		}
	

}


//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

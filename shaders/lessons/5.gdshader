shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
COLOR = vec4(UV.x,UV.y,0,1.0);


vec2 coordInCenterOriginSystem = vec2(2,2) * UV - vec2(1,1);

	// using pythagorean theorem to make everything inside unit circle
	// white, but don't need sqrt because sqrt of 1 is 1
	if (coordInCenterOriginSystem.x * coordInCenterOriginSystem.x 
	+ coordInCenterOriginSystem.y * coordInCenterOriginSystem.y
	<= 1.0) {
		COLOR = vec4(1.0, 1.0, 1.0, 1.0);
	}

}


//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

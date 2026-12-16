shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
COLOR = vec4(UV.x,UV.y,0,1.0);

// for one axis formula 2x - 1 = y is a projection of 0.0 to 1.0 onto
// -1.0 to 1.0
vec2 coordInCenterOriginSystem = vec2(2,2) * UV - vec2(1,1);

if (coordInCenterOriginSystem.x < 0.0 && coordInCenterOriginSystem.y < 0.0) {
	COLOR = vec4(1,0,0,1);
}
if (coordInCenterOriginSystem.x < 0.0 && coordInCenterOriginSystem.y > 0.0) {
	COLOR = vec4(0,1,0,1);
}
if (coordInCenterOriginSystem.x > 0.0 && coordInCenterOriginSystem.y < 0.0) {
	COLOR = vec4(0,0,1,1);
}
if (coordInCenterOriginSystem.x > 0.0 && coordInCenterOriginSystem.y > 0.0) {
	COLOR = vec4(1,1,1,1);
}

}


//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

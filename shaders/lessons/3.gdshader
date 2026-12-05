shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

uniform vec3 pickedColor : source_color;
uniform float strength : hint_range(0, 1, 0.1) = 0.5;

void fragment() {
COLOR = vec4(UV.x,UV.y,0,1.0);

COLOR = vec4(mix(COLOR.xyz, pickedColor, strength), 1);


}


//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

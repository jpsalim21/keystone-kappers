shader_type canvas_item;

uniform bool branco = false;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	if(branco){
		COLOR.rgb = vec3(1.0);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}

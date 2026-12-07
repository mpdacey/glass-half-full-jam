shader_type canvas_item;

instance uniform vec2 rect_size;
uniform vec2 angle_nobs = vec2(1.0);
varying vec2 label_uv;

void vertex() {
	label_uv = VERTEX.xy / max(rect_size, vec2(0.00001));
}

void fragment() {
	float angle = asin((1.0-label_uv.x*angle_nobs.x)/(label_uv.y*angle_nobs.y));
	if (angle > 0.0)
		COLOR.rgb *= 0.7;
}

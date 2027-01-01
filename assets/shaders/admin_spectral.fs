extern float seed;

vec2 random(vec2 value){
	value = vec2( dot(value, vec2(127.1,311.7)+seed),
				  dot(value, vec2(269.5,183.3)+seed));
	return -1.0 + 2.0 * fract(sin(value) * 43758.5453123);
}

vec3 getColour(int id) {
	vec3 colours[4];
	
	colours[0] = vec3(1);					// White
	colours[1] = vec3(0x63,0x8f,0xe1)/255.;	// Blue
	colours[2] = vec3(0xdc,0xc6,0x59)/255.;	// Yellow
	colours[3] = vec3(0x4e,0x57,0x79)/255.;	// Dark Blue

	return colours[id];
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec4 col = Texel(texture,texture_coords);

	vec2 noise = random(texture_coords);
	
	vec3 noiseA = mix(getColour(0),getColour(1),noise.x+.5);
	vec3 noiseB = mix(getColour(2),getColour(3),noise.x+.5);
	vec3 noiseCol = mix(noiseA,noiseB,noise.y+.5);

	col = col.rgb==vec3(0x7a,0xa4,0xf2)/255. ? vec4(noiseCol,col.a) : col;

	return col;
}
extern float time;
extern vec2 size;
extern vec4 offset;

vec3 getColour(int id) {
	vec3 colours[4];
	
	colours[0] = vec3(0x4f,0x63,0x67)/255.;	// Slightly darker black
	colours[1] = vec3(0x6b,0x7f,0x82)/255.;	// Balatro black
	colours[2] = vec3(0xbf,0xd4,0xd5)/255.;	// Grey
	colours[3] = vec3(1);					// White

	
	return colours[id];
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec2 coord = vec2((texture_coords.x-offset.b/offset.r)*offset.r,(texture_coords.y-offset.a/offset.g)*offset.g);
	vec4 col = Texel(texture,texture_coords);

	int offset = floor(mod(coord.x+coord.y-time*2,8))<2 ? 2 : 0;
	col = col.rgb==vec3(1.,0.,0.) ? vec4(getColour(0+offset),col.a) : col;
	col = col.rgb==vec3(0.,1.,0.) ? vec4(getColour(1+offset),col.a) : col;

	return col;
}
// SPDX-FileCopyrightText: 2026 PCJohn (Jan Pečiva, peciva@fit.vut.cz)
//
// SPDX-License-Identifier: MIT-0

#version 460

// color primaries
vec2 srgbPrimaries[] =
	vec2[](

		// sRGB, BT709, extended sRGB: BT709 primaries (~35% of visible color spectrum)
		vec2(0.640, 0.330),
		vec2(0.300, 0.600),
		vec2(0.150, 0.060),
		vec2(0.640, 0.330)  // the last value repeats the first value

	);

out gl_PerVertex {
	vec4 gl_Position;
};


void main()
{
	// get chromacity coordinates
	vec2 chroma = srgbPrimaries[gl_VertexIndex];

	// vertex screen position
	gl_Position = vec4(chroma.x*2-1, -chroma.y*2+1, 0.5, 1.0);
}

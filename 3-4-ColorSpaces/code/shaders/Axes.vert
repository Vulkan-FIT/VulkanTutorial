// SPDX-FileCopyrightText: 2026 PCJohn (Jan Pečiva, peciva@fit.vut.cz)
//
// SPDX-License-Identifier: MIT-0

#version 460

//
// To draw square around (0,0) to (1,1), the example code is as follows:
// vk::cmdBindPipeline(commandBuffer, vk::PipelineBindPoint::eGraphics, axisPipeline);
// vk::cmdDraw(  // draw square using line list
//    commandBuffer,
//    8,  // vertexCount
//    1,  // instanceCount
//    0,  // firstVertex
//    0   // firstInstance
// );
//
// To draw axis markings, the example code is as follows:
// vk::cmdBindPipeline(commandBuffer, vk::PipelineBindPoint::eGraphics, axisPipeline);
// vk::cmdDraw(  // draw axis markings using line list
//    commandBuffer,
//    72,  // vertexCount
//    1,  // instanceCount
//    8,  // firstVertex
//    0   // firstInstance
// );
//
// To draw diagonal line, the example code is as follows:
// vk::cmdBindPipeline(commandBuffer, vk::PipelineBindPoint::eGraphics, axisPipeline);
// vk::cmdDraw(  // draw diagonal line using line
//    commandBuffer,
//    2,  // vertexCount
//    1,  // instanceCount
//    80,  // firstVertex
//    0   // firstInstance
// );
//
// To draw everything (square + axis markings + diagonal line), the example code is as follows:
// vk::cmdBindPipeline(commandBuffer, vk::PipelineBindPoint::eGraphics, axisPipeline);
// vk::cmdDraw(  // draw square + axis markings + diagonal line using line list
//    commandBuffer,
//    82,  // vertexCount
//    1,  // instanceCount
//    0,  // firstVertex
//    0   // firstInstance
// );
//

layout(constant_id = 0) const float halfPixelSize = 0;
const float longMarkingLength = 0.042;
const float middleMarkingLength = 0.03;
const float shortMarkingLength = 0.02;

vec2 coords[] =
	vec2[](

		// square
		vec2(-1+halfPixelSize, -1+halfPixelSize),  // top-left
		vec2(+1-halfPixelSize, -1+halfPixelSize),  // top-right
		vec2(+1-halfPixelSize, -1+halfPixelSize),
		vec2(+1-halfPixelSize, +1-halfPixelSize),  // bottom-right
		vec2(+1-halfPixelSize, +1-halfPixelSize),
		vec2(-1+halfPixelSize, +1-halfPixelSize),  // bottom-left
		vec2(-1+halfPixelSize, +1-halfPixelSize),
		vec2(-1+halfPixelSize, -1+halfPixelSize),  // top-left

		// top markings
		vec2(-0.8, -1+halfPixelSize+shortMarkingLength),
		vec2(-0.8, -1+halfPixelSize),
		vec2(-0.6, -1+halfPixelSize+middleMarkingLength),
		vec2(-0.6, -1+halfPixelSize),
		vec2(-0.4, -1+halfPixelSize+shortMarkingLength),
		vec2(-0.4, -1+halfPixelSize),
		vec2(-0.2, -1+halfPixelSize+middleMarkingLength),
		vec2(-0.2, -1+halfPixelSize),
		vec2( 0.0, -1+halfPixelSize+longMarkingLength),
		vec2( 0.0, -1+halfPixelSize),
		vec2( 0.2, -1+halfPixelSize+middleMarkingLength),
		vec2( 0.2, -1+halfPixelSize),
		vec2( 0.4, -1+halfPixelSize+shortMarkingLength),
		vec2( 0.4, -1+halfPixelSize),
		vec2( 0.6, -1+halfPixelSize+middleMarkingLength),
		vec2( 0.6, -1+halfPixelSize),
		vec2( 0.8, -1+halfPixelSize+shortMarkingLength),
		vec2( 0.8, -1+halfPixelSize),

		// bottom markings
		vec2(-0.8,  1-halfPixelSize-shortMarkingLength),
		vec2(-0.8,  1-halfPixelSize),
		vec2(-0.6,  1-halfPixelSize-middleMarkingLength),
		vec2(-0.6,  1-halfPixelSize),
		vec2(-0.4,  1-halfPixelSize-shortMarkingLength),
		vec2(-0.4,  1-halfPixelSize),
		vec2(-0.2,  1-halfPixelSize-middleMarkingLength),
		vec2(-0.2,  1-halfPixelSize),
		vec2( 0.0,  1-halfPixelSize-longMarkingLength),
		vec2( 0.0,  1-halfPixelSize),
		vec2( 0.2,  1-halfPixelSize-middleMarkingLength),
		vec2( 0.2,  1-halfPixelSize),
		vec2( 0.4,  1-halfPixelSize-shortMarkingLength),
		vec2( 0.4,  1-halfPixelSize),
		vec2( 0.6,  1-halfPixelSize-middleMarkingLength),
		vec2( 0.6,  1-halfPixelSize),
		vec2( 0.8,  1-halfPixelSize-shortMarkingLength),
		vec2( 0.8,  1-halfPixelSize),

		// left markings
		vec2(-1+halfPixelSize+shortMarkingLength,  -0.8),
		vec2(-1+halfPixelSize,                     -0.8),
		vec2(-1+halfPixelSize+middleMarkingLength, -0.6),
		vec2(-1+halfPixelSize,                     -0.6),
		vec2(-1+halfPixelSize+shortMarkingLength,  -0.4),
		vec2(-1+halfPixelSize,                     -0.4),
		vec2(-1+halfPixelSize+middleMarkingLength, -0.2),
		vec2(-1+halfPixelSize,                     -0.2),
		vec2(-1+halfPixelSize+longMarkingLength,    0.0),
		vec2(-1+halfPixelSize,                      0.0),
		vec2(-1+halfPixelSize+middleMarkingLength,  0.2),
		vec2(-1+halfPixelSize,                      0.2),
		vec2(-1+halfPixelSize+shortMarkingLength,   0.4),
		vec2(-1+halfPixelSize,                      0.4),
		vec2(-1+halfPixelSize+middleMarkingLength,  0.6),
		vec2(-1+halfPixelSize,                      0.6),
		vec2(-1+halfPixelSize+shortMarkingLength,   0.8),
		vec2(-1+halfPixelSize,                      0.8),

		// right markings
		vec2( 1-halfPixelSize-shortMarkingLength,  -0.8),
		vec2( 1-halfPixelSize,                     -0.8),
		vec2( 1-halfPixelSize-middleMarkingLength, -0.6),
		vec2( 1-halfPixelSize,                     -0.6),
		vec2( 1-halfPixelSize-shortMarkingLength,  -0.4),
		vec2( 1-halfPixelSize,                     -0.4),
		vec2( 1-halfPixelSize-middleMarkingLength, -0.2),
		vec2( 1-halfPixelSize,                     -0.2),
		vec2( 1-halfPixelSize-longMarkingLength,    0.0),
		vec2( 1-halfPixelSize,                      0.0),
		vec2( 1-halfPixelSize-middleMarkingLength,  0.2),
		vec2( 1-halfPixelSize,                      0.2),
		vec2( 1-halfPixelSize-shortMarkingLength,   0.4),
		vec2( 1-halfPixelSize,                      0.4),
		vec2( 1-halfPixelSize-middleMarkingLength,  0.6),
		vec2( 1-halfPixelSize,                      0.6),
		vec2( 1-halfPixelSize-shortMarkingLength,   0.8),
		vec2( 1-halfPixelSize,                      0.8),

		// diagonal line
		vec2(-1+halfPixelSize, -1+halfPixelSize),  // top-left
		vec2(+1-halfPixelSize, +1-halfPixelSize)   // bottom-right

	);

out gl_PerVertex {
	vec4 gl_Position;
};


void main()
{
	// vertex screen position
	gl_Position = vec4(coords[gl_VertexIndex].xy, 0.5, 1.0);
}

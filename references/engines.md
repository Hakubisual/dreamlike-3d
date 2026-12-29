# The same look in each tool

Core: `dream_water.glsl`, function `dreamWater(uv)`. Order inside: refraction, halation, grade, clouds, caustics, lifted blacks, grain. Amount 0 returns the input exactly (checked by pixel difference). Runs on display-referred colour, so it belongs at the very end. The heaviest part is halation (40 texture reads per pixel).

Depth: 0 far, 1 near. Mask: subject 1. Unknown: depth 0.5, mask 0.55 everywhere. A real mask makes the largest difference: haze goes behind and light bends over the body.

| Tool | State | How |
|---|---|---|
| three.js 0.188, WebGLRenderer | tested in headless Chrome 2026-12-29 | `dream-pass.js`, last pass after OutputPass |
| three.js WebGPURenderer | not tested | needs a TSL version; GLSL strings do not run there |
| Blender 5.3 compositor | tested on a 300 frame film and on footage, 2026-12-29 | node groups DREAM_WATER and DREAM_WATER_FOOTAGE in `blender/dream_water.blend`, guide in `blender/README.md` |
| TouchDesigner GLSL TOP | not tested | paste the function; image, depth and mask as inputs 0, 1, 2 (replace the sampler names by sTD2DInputs[0..2] and texture coordinates by vUV.st); write TDOutputSwizzle(vec4(dreamWater(vUV.st),1.)); uTime from absTime.seconds * 0.5 |
| Unreal 5 | not tested | below |
| After Effects | not tested | same order with layers: Turbulent Displace, precomposed net with depth as displacement, Glow with high threshold and warm colour, Tint plus Curves, grain last |

## Unreal 5, checked against Epic's page on post process materials (2026-12-29)

- Material Domain **Post Process**, result into **Emissive Color**, assigned to a Post Process Volume under **Blendables** (or on the camera).
- Read the picture by **SceneTexture: PostProcessInput0**, not SceneColor (that one is a lower quality copy).
- Blendable Location: **After Tonemapping** suits this look, it is display-referred and cheapest. But depth and Custom Depth jitter there by a sub-pixel because of temporal anti-aliasing: if edges of the mask shimmer, move the part that uses depth to **Before Tonemapping** and expect HDR values.
- Subject mask: **Render Custom Depth** on the meshes, compare Custom Depth with Scene Depth, or the Custom Depth Stencil value.
- UV from **ScreenPosition, ViewportUV**; scale offsets with **InvSize** of SceneTexture.
- Epic advises using the volume's own bloom, depth of field, colour and grain where possible: they are cheaper than the same thing in a material.
- For soft blending between volumes, parameter defaults must make the pass do nothing.
- HLSL in a Custom node: vec2/3/4 to float2/3/4, mix to lerp, fract to frac, mat2 products need care with the order.

## Values of the GLSL version (still pictures and one three.js scene)

Caustics: `gather()` (converging rays) plus a weak net, scale 0.5, focus 0.52. Focus 1.0 gives strong prism-like patches, worth trying for abstract work.

refraction 0.6 bends straight horizons visibly: 0.3 to 0.4 with architecture. Caustics 0.8 on skin is lovely at the brow, distracting across an eye. Speed 1.0 is nervous, 0.5 is calm. Grade 0.85 needs protected warm colours.

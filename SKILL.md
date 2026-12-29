---
name: dreamlike-3d
description: "Art direction and recipes for a dreamlike look (몽환, 몽환적, dreamy, ethereal, surreal calm) in 3D renders, motion graphics and ordinary footage: what makes a picture dreamy, named techniques with starting values, an order of work, failure signs, checks. Use when the user says 몽환 or dreamy, or wants 3D, a shader, a grade or a video look in that direction (Blender, compositor, TouchDesigner, After Effects, three.js)."
---

# Dreamlike 3D

Values marked (t) worked in the goldfish film of 2026-12-29 (one job, under water); all others are starting points. Replace them by what works in your own job.

Dreamy is not blur. It is a clear subject in a world whose rules are slightly wrong. Without the clear subject it is only haze.

## Five decisions, before any 3D

1. **One impossible thing, quietly stated.** Water that is also sky, a fish in clouds, a room without a floor. One only; everything else behaves believably.
2. **One subject, much emptiness.** Subject 15 to 35 % of the frame, one clear silhouette, at least half of the picture calm.
3. **Two colour families.** One cool ground, one warm subject (teal and orange, violet and peach, ink blue and milk white). A third colour only as a tiny accent.
4. **Light comes from somewhere unseen.** From behind or above, through something: water, cloth, mist, fins. Never flat front light.
5. **Slow, and slightly late.** Everything soft follows its cause with a delay. Nothing starts or stops abruptly.

Write these five as five sentences in the brief. If one cannot be filled, ask or choose, but do not skip it.

## Techniques by name

| Layer | Technique | Start with | Too much looks like |
|---|---|---|---|
| Light | Low key from behind or above, strong rim, weak cool fill | key to fill 6:1 to 10:1; with translucent parts first light them from the far side, that decides more than the ratio (t) | stage show |
| Light | Volumetric lighting, soft shafts | density so low that the far end is still visible | fog machine |
| Light | Caustics = light GATHERED by waves (1 / area change), not drawn lines or sliding noise | soft knots, not lines: blur .4 and 1.2 % of picture size, single lines at 25 %, crossings at 125 %, in patches, net stretched 2:1 along the movement; only on the lit side of the subject, bent a little by blurred depth (t) | cracks of lava, tiger stripes, rings round the body |
| Material | Translucency and transmission in thin parts (fins, cloth, petals, ears) | closed membrane first, rays second and only a little brighter; opacity .93 at the root to .44 at the hem; slits only in the last 10 % (t) | plastic; combs if the rays come first |
| Material | PBR with small imperfections | roughness varies by 0.1 to 0.2 over the surface | dirt |
| Space | Atmospheric perspective: contrast and saturation fall with depth | three readable depth steps | grey soup |
| Space | Planar reflection or a sky seen in water | reflection a little darker and softer than the original | mirror |
| Lens | Cinematic depth of field | eyes or head sharp, one part of the subject may melt away | miniature |
| Lens | Halation: only the brightest parts bleed warm orange | from .62 to .97 of brightness, THREE radii 1, 3.6 and 9.5 % of picture size, each redder, added; keep off dark spots such as pupils (t) | glow filter on everything |
| Grade | Lifted blacks, soft shoulder | 15 to 30 % for haze and water (t), 4 to 8 % for night; white below 97 % | faded, washed out |
| Finish | Fine film grain, last of all, same size over the whole frame | sd about .018 at mid grey, less in the lights (t) | noise |
| Motion | Lag and overlap, cloth or follow-through | tips about 15 frames behind the root at 30 fps, growing with the DISTANCE from the root (t) | jelly; over 25 frames the parts shear into sticks |
| Motion | Speed changes instead of constant speed | 2 s impulse, 6 s glide under 60 % of top speed, top 3.8 times the lowest (t) | loop from a stock site |

## Order of work

1. Collect two or three references. Write down for each why it is dreamy, in the words of the table, not "nice mood".
2. Silhouette and emptiness in grey. If it is not already quiet and strange in grey, light will not save it.
3. Light alone, one lamp at a time.
4. Materials of the thin parts, tested against the light.
5. Motion at low quality, whole length.
6. Look layers in this order: refraction, caustics, haze, halation, grade, grain. Each with its own slider and a master; zero must return the untouched picture.
7. Compare with and without the look. If the plain picture is weak, go back to step 2: the look may only add.

## For ordinary footage

- Get depth and a subject mask first. Light patterns must bend over the body; haze goes behind the subject. Without depth use only refraction, haze, halation, grade and grain.
- Cheat translucency with a warm rim inside the edge of thin parts. Do not promise real light through hair or cloth.
- Footage with hard front flash or strong own colours needs a neutral grade before the look.

## Traps found in real work

- Loop: noise on a circle in the 4th dimension, waves in whole turns; two drifting phases both at full strength in the middle of the change; let simulations run past the end and fade that into the start.
- Poses of fins, cloth or fingers: blend ANGLES, never points; points run through a flat strip.
- Look at thin parts in ALL frames, not only in the still; measure their breadth, the visible area hides a collapse.
- Clouds as wisps: small curl, thin ridges, one lit side in peach; one bank passes in front of the far part of the subject.
- Moving camera on real footage: fix light and haze to the ground by one homography per frame, else they slide; masks steady by a median of 5 frames; white clothes need caustics at .55.
- Teal and orange turn leaves brown: protect green by its share of brightness.
- Soft shafts carry no detail: render them small and seldom, then interpolate. Run the look on the GPU.

## Checks

- Thumbnail of 200 px: is the subject read in one second, and is something slightly wrong with the world?
- Greyscale: at least three separate value groups.
- Hue histogram: two peaks, not one and not five.
- Faces and eyes are sharp and not covered by any effect.
- Film: watch it once at double speed (jumps show) and once frame by frame at the fastest part.
- Turn off halation and grain. Is the picture still dreamy? If not, it was only a filter.

## Say it like this

Not "make it dreamier". Say for example: "Halation only on the top 5 % of the lights, warm; haze behind the fish, not over it; tail ends 10 frames behind the body; caustics bend over the back and fade towards the belly."

## Files

- `references/prompts.md`: prompts to fill in for a new scene, for ordinary footage, for Unreal and three.js, and a table symptom -> sentence for mending.
- `references/engines.md`: how to bring the look into three.js, Unreal, TouchDesigner, Blender, After Effects; what is tested and what is not; values.
- `references/dream_water.glsl`: the shader itself, one function, sliders 0 to 1. `references/dream-pass.js`: ready pass for three.js.
- `blender/`: the same look as compositor node group (Blender 5.3 or later), with a guide and the scripts for moving cameras.
- `references/notes-goldfish.md`: what worked and what failed in the first film, row by row.
- `references/sources.md`: free repositories and skills with their licences, and those NOT to use.

Read prompts.md before writing a brief, engines.md before touching a tool.

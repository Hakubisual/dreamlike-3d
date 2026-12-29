# Notes on the skill `dreamlike-3d`, from the goldfish job (2026-12-29)

File names such as `s1b/plain.png` or `out/s2/...` point to working pictures that are not in this repository; the film is in `media/`.
"Works" = the value that is in the final files. Measured = taken from the artist's own reference picture.

## The table, row by row

| Row | Skill says | Worked here | Verdict |
|---|---|---|---|
| Key / fill | 6:1 to 10:1, behind or above | sun low behind upper left, warm (1, .86, .70), softness 14 deg; cool top light far weaker; and one large light from BELOW through the fins | The direction is right, the ratio is not useful: with translucent parts the light from below or behind decides, not key to fill. Say "first light the thin parts from the far side". Proof: s1b/plain.png |
| Volumetric lighting | far end still visible | real homogeneous volume with a moving gobo, rendered ALONE at 25 % size every 5th frame, blurred, interpolated | Right. Missing: soft shafts carry no detail, so never pay for them at full size |
| Caustics | two noise layers sliding | does NOT work: reads as marble or cloud. Works: gathered light, 1 / area change of nine waves, with ONE step back along the ray (falloff .64, depth 1.3), three depths for the coloured edge | Replace the row. Without the step back one gets blobs, with it a connected net. Leave calm places and 2 or 3 strong knots |
| Caustics, softness | not mentioned | a net of thin lines reads as cracks of lava at small size. Works: blur it .36 % and 1.2 % of the picture size, single lines at 25 %, places where lines meet at 125 %, peaks pressed so nothing burns out, light only in patches as large as half the body | The most important missing point. In the reference light on the back is soft KNOTS, not lines. Proof: `out/s2/sheet_dream.jpg` against `out/s2b/sheet_dream.jpg` |
| Caustics, direction | not mentioned | net stretched 2 : 1 ALONG the swimming direction | Stretched across it, the light becomes tiger stripes |
| Caustics, where | (in "Say it like this") | multiply by mask squared, by brightness (off below .09, falls again above .55), by the slope turned to the light; bend by depth that was BLURRED INSIDE the mask (3.4 % of the picture size), and only a little: .41 pattern units over the whole depth range. At .75 the lines follow the height like a map and draw rings round the body | Missing in the skill. Sharp depth gives contour rings, unmasked blur gives yellow hairlines at the outline |
| Translucency | thickness varies, veins visible | closed membrane, opacity .93 at the root to about .44 at the hem, rays only a little brighter, slits only in the last 10 %, under side 42 % paler; 58 % translucent, 42 % diffuse | Right, but add: "membrane first, rays second". Our first try with rays first looked like combs (s1 against s1b) |
| PBR imperfections | roughness varies .1 to .2 | .22 from large noise, minus .20 on wet scales, coat broken by noise | Right. The outline of scales must stay weak (30 % of our first try), the broken wet coat shows them |
| Atmospheric perspective | three depth steps | exponential fog per material, .075 for the fish, .16 for particles | Right. Trap: in Cycles the fog must sit INSIDE the alpha mix, else clear parts get a ghost outline |
| Planar reflection / sky in water | darker, softer | not used as reflection; the "sky" is clouds drawn behind the subject in the look | Here water that is also sky came from the clouds alone |
| Depth of field | eyes sharp, one part melts | tail melts slightly, head sharp | Weak effect from above, because the fish lies flat. Not worth much noise |
| Halation | top 5 %, radius 2 to 4 % of height | threshold .62 to .97 of display brightness; THREE radii: 1.0, 3.6 and 9.5 % of the picture size, each more red | One radius looks like a glow filter. Keep it off dark spots (pupils turn milky) |
| Lifted blacks | black 4 to 8 %, white below 97 % | measured in the reference: darkest 1 % at 25 % brightness; ours 31 % | The range is much too low for this look. Say "15 to 30 % for haze and water, 4 to 8 % for night" |
| Film grain | visible only at full size | measured sd .018 at mid grey; ours .4 on the slider, 65 % grey and 35 % colour, less in the lights | Right, but give the number |
| Lag | 6 to 14 frames | rest shape delayed 15 frames (.50 s) at the tips, a quarter of that near the first pose, plus drag; pull back 2.3 per second at the tips | The upper end of your range is right. Our first film had 25 frames (.85 s): a fast turn then shears the lobes into sticks. The delay must follow the DISTANCE from the root, not the fraction of each ray, else short and long rays shear and the lobe closes. Too weak a pull lets the sheets close edge-on and look like strings |
| Speed changes | long glide after a short impulse | one push of 2 s, then 6.4 s under 60 % of the top speed; top speed 3.8 times the lowest (first film 1.9 times: it looked even) | Right. Trap: a loop needs a pose that is also reached again, it takes a third of the time |

## Wrong or useless
- "Two noise layers" for caustics (see above).
- Lifted blacks 4 to 8 %.
- Key to fill as a number when the subject is translucent.

## Missing
1. **Loops.** All noise must run on a circle in the 4th dimension, all waves in whole turns; drifting patterns need two phases faded into each other. Simulations: run a little past the end and fade that into the beginning.
2. **Clouds that are wisps**: small curl only (.24 and .075), thin ridges on top, a lit side in peach. Strong warping gives marble. One bank passes softly IN FRONT of the far parts, that ties subject and world together.
3. **Depth for ordinary ground.** With footage the light net should lie also on the near ground (a third of the strength). Only then the place becomes a pool floor.
4. **Smoothing maps in time** only where nothing moves, otherwise fast arms leave ghosts.
5. **Bright clothes**: caustics at .55 instead of .7, white cloth burns out first.
6. **Without a mask** the look still works on daylight footage (s3, second picture), better than the skill promises ("without depth only refraction, haze, ..."). Caustics may stay on.
7. **Two drifting phases of the light net** must both be at full strength in the middle of the change (each fades only below half weight). With a plain cross-fade the light nearly goes out twice per loop.
8. **Poses of fins must be blended as ANGLES, never as points.** Between two differently curled fans a straight blend of points runs through a flat strip. This, not the water, made our tail three sticks. The area seen by the camera did not show it (never under 52 %), the breadth across the long axis did (45 %): measure breadth. Proof: `out/makingof/5_tail_before_after.png`.
9. **Ground anchor for footage**: one homography per frame from the background without the subject (SIFT, MAGSAC; 0.2 px here), given to the node as three vectors. Without it light slides over the floor and the trick is seen at once.
10. **Steady masks**: median of 5 frames, halves the flicker.
11. **Greens**: teal and orange turns leaves brown. Protect by greenness relative to brightness, not absolute: dark leaves have little absolute green.
12. **Compositor on the GPU**: .14 to .4 s per 720p frame against about 190 CPU seconds, same picture (largest difference 1 of 255). Without this the look feels too slow to play with.
13. **Check the plain picture first at full size for silhouette of thin parts in ALL frames**, not only in the still: our tail was fine in the still and closed to strings in motion.

## What helped most
The five decisions, "compare with and without", "the look may only add", and the order of the look layers. The order was kept exactly, clouds take the place of haze.

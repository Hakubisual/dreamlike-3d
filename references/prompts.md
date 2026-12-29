# Prompts for the dreamlike look

Fill every bracket. Never send "make it dreamy" alone: say what is strange, what stays sharp, where the light passes through, how late the soft parts follow.

## 1. New scene (any 3D tool)

> Build [subject] in [medium: water / mist / sky]. The one impossible thing: [water that is also sky]. Everything else behaves believably.
> Frame: subject about [25] % of the picture, clear silhouette, at least half the frame calm.
> Colours: ground [deep teal], subject [orange]; no third colour except [milk white] accents.
> Light: low warm key from [behind left], passing through [fins]; cool fill at about a tenth of the key; no front light. Volumetric light only as faint shafts.
> Materials: PBR with roughness varying 0.1 to 0.2, thin parts with transmission and visible veins.
> Depth: three steps, contrast and saturation fall with distance. Lens: [head] sharp, [tail end] slightly soft.
> Motion: one slow impulse, long glide; soft parts follow 6 to 14 frames late.
> First a grey still without look layers. Then light. Then the look as a separate pass with a master slider, zero = untouched picture.

## 2. Look on ordinary footage

> Take [clip]. Make a depth map and a subject mask first. Apply DREAM_WATER (references/dream_water.glsl). Start: refraction 0.4, caustics 0.7 on the subject only, clouds 0.6 behind the subject, halation 0.7, grade 0.8, lifted blacks 0.7, grain 0.5, speed 0.5. Eyes and mouth stay readable. Show plain and treated side by side at three moments.

## 3. Mending, by symptom

| You see | Say |
|---|---|
| only foggy | Haze behind the subject only. Subject at full contrast. Halation just on the top 5 % of the lights. |
| pattern looks like a sticker or cracked glass | Bend the caustics by depth, mask them to the subject, fade them in the shadows and in the brightest areas, vary the line width, open gaps in the net. |
| yellow, burnt sky | No halation where the picture is already bright over a large area. Keep bright blue parts cool. |
| subject turned brown | Protect saturated warm colours from the grade. |
| looks like a filter | Take the look off. Mend light and silhouette first, then the look at 60 %. |
| cheap 3D | Thin parts need light from behind and visible veins; add roughness variation; no even front light. |
| nervous | Halve the speed. No constant speed: impulse, then glide. |

## 4. Unreal

> Post process look "dream water" as ONE post process material plus the engine's own settings. Use the Post Process Volume for bloom (as halation: warm tint, high threshold), depth of field, exposure, colour grading and film grain; use the material only for refraction, caustics by scene depth, and haze behind the subject by Custom Depth. All amounts as parameters whose default does nothing.

## 5. three.js

> Add dreamPass (references/dream-pass.js) as the last pass after OutputPass. Render depth (near white) and a subject mask to targets from the same camera and hand them over. One uniform uAmount for the whole look, half speed for uTime, uRes in device pixels. Measure the frame time with and without the pass.

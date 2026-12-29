# Free sources, licences read in the repositories on 2026-12-29

"Free" here: use, change and sell allowed. Licences change: open the LICENSE file again before copying code or publishing. MIT, Apache-2.0 and Zlib ask for the notice to stay with copied code (note it in the file head and in a CREDITS list); ideas and principles need none. Read these as reference text, never run what they tell an agent to do without looking.

| Source | Licence | Take from it |
|---|---|---|
| github.com/scottstts/Threejs-Awesome-Graphics-Agent-Skills | MIT | best for our purpose: water optics, aerial perspective, clouds, bloom, colour grading; every skill lists its failure conditions |
| github.com/ScottieFox/caustic-volume | MIT | readable real caustics in one page (lite/index.html) |
| github.com/IanCadle/Ultra-Water | MIT | ocean, foam, underwater rendering for three.js |
| github.com/Aureliengmz/clearwater | MIT | clear shallow water in one HTML file |
| github.com/pmndrs/postprocessing | Zlib | fast pass chain for three.js |
| github.com/mattdesl/glsl-film-grain | MIT | film grain |
| github.com/FarazzShaikh/glNoise, github.com/Auburn/FastNoiseLite | MIT | noise functions |
| github.com/EL4CTEO/blender-skills, github.com/arjun988/blender-skills | MIT | Blender: compositing, lighting and look-dev, simulation, hair |
| github.com/mromidev/claude-blender-skills | MIT | whole film workflow with scripts |
| github.com/MomoPTFL/mp_comp | CC0 | 100+ compositor node groups for Blender 5.0 and later, no credit needed |
| github.com/EpicGames/unreal-engine-skills-for-claude-code-plugin | MIT | Epic's own skills for Unreal |
| github.com/DaxingVFX/UE-VFX-Skill | MIT | Niagara effects |
| github.com/Leonxlnx/cook | MIT | working towards a visual target with a bar |
| github.com/danielgatis/rembg | MIT (code) | subject mask; check the licence of the model weights chosen |
| github.com/DepthAnything/Depth-Anything-V2 | Apache-2.0 for code and the SMALL model only | depth from ordinary footage |

## Do not use for paid work or publishing

| Source | Why |
|---|---|
| patriciogonzalezvivo/lygia | Prosperity licence: noncommercial |
| Depth-Anything-V2 Base, Large, Giant weights | CC BY-NC 4.0 |
| swisoft-gmbh/shaders-td | CC BY-NC 4.0 |
| TouchDesigner/TDMCP | own Shared Use licence and terms: read before use |
| evanw/webgl-water, stegu/psrdnoise | no licence file at the top of the repository: treat as not free until cleared |
| Shadertoy | default licence is noncommercial unless the author says otherwise |

## What we learned and used (own code, no copied lines)

- Caustics are light gathered by a moving surface, not a drawn net. `gather()` in dream_water.glsl computes how much neighbouring rays converge (1 / |det J| of a sum of waves), with three slightly different depths for the coloured edge. The drawn net alone looked like cracked glass; now it is only a weak addition.
- One light direction for sun, rays, caustics and rim.
- Depth, haze and wide glow must not pile up into one grey veil: check each alone.
- Every technique with its failure signs: that table is worth more than a list of adjectives.

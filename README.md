# dreamlike-3d

Tell an AI agent "make it dreamy" and it adds blur. This is an agent skill (Claude Code, Codex and others that read `SKILL.md`) that says in names and numbers what a dreamlike look is made of, together with a shader that does it: **DREAM_WATER** for Blender and three.js.

![Left: plain render. Right: the same render through DREAM_WATER](media/preview.webp)

Left: a plain Blender render. Right: the same frames through the shader, nothing else. Better quality: [side by side](media/side-by-side.mp4), [with the look](media/dream.mp4).

## What is inside

| | |
|---|---|
| [`SKILL.md`](SKILL.md) | five decisions before any 3D, techniques with starting values and how "too much" looks, order of work, traps, checks |
| [`references/prompts.md`](references/prompts.md) | prompts to fill in, and a table "what you see -> what to say" |
| [`references/engines.md`](references/engines.md) | the look in three.js, Blender, Unreal, TouchDesigner, After Effects |
| [`references/dream_water.glsl`](references/dream_water.glsl) | the shader, one function, every slider 0 to 1 |
| [`references/dream-pass.js`](references/dream-pass.js) | ready pass for three.js |
| [`blender/`](blender) | the compositor node groups, guide in English and Korean |
| [`references/notes-goldfish.md`](references/notes-goldfish.md) | what worked and what failed while making the fish |
| [`references/sources.md`](references/sources.md) | free repositories worth reading, with their licences |

## Install the skill

```bash
git clone https://github.com/Hakubisual/dreamlike-3d ~/.claude/skills/dreamlike-3d
```

For other agents clone it into the folder they read skills from. Then ask for example: "Use the dreamlike-3d skill. A paper boat drifting through a flooded library."

## Use only the shader

**Blender 5.3 or later:** append `DREAM_WATER` from [`blender/dream_water.blend`](blender/dream_water.blend) and put it between your picture and the output of the compositor.

![The node group](media/nodes.png)

**three.js** (WebGLRenderer, tested with 0.188):

```js
composer.addPass(new RenderPass(scene, camera));
composer.addPass(new OutputPass());
const dream = dreamPass(glslText, { width, height, depth, mask }); // last, after OutputPass
composer.addPass(dream);
dream.uniforms.uTime.value = seconds * 0.5; // every frame
```

Give it a **subject mask** if you can, and depth. With the picture alone the light net also lies over the background; with a mask it bends over the subject and the clouds stay behind it.

## Honest state

- Tested: Blender 5.3.1 (a film of 300 frames and one clip of real footage), three.js 0.188 (WebGLRenderer).
- Only written down, not run yet: Unreal, TouchDesigner, After Effects, three.js WebGPURenderer.
- The numbers come from one film, under water. Take them as starting points.

## 한국어

AI에게 "몽환적으로"라고 하면 그냥 흐리게 만듭니다. 이 스킬은 몽환적인 느낌이 무엇으로 만들어지는지 이름과 숫자로 적어 둔 것이고, 그 느낌을 내는 셰이더 **DREAM_WATER**(블렌더, three.js)가 함께 들어 있습니다. 위 영상의 왼쪽은 그냥 렌더, 오른쪽은 같은 렌더에 셰이더만 씌운 것입니다. 블렌더 사용법은 [`blender/README.md`](blender/README.md)에 한국어로 있습니다.

## License

MIT. The film and pictures in `media/` are by HakubiSual.

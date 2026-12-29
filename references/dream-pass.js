// three.js (WebGLRenderer) wiring of dream_water.glsl. Tested with three 0.188 in headless Chrome, 2026-12-29.
// composer.addPass(new RenderPass(scene, camera)); composer.addPass(new OutputPass()); composer.addPass(dreamPass(glslText)); // LAST, after OutputPass
// Every frame: pass.uniforms.uTime.value = seconds * 0.5; on resize: pass.uniforms.uRes.value.set(w, h) in device pixels.
import * as THREE from "three";
import { ShaderPass } from "three/examples/jsm/postprocessing/ShaderPass.js";

const flat = (v) => { const t = new THREE.DataTexture(new Uint8Array([v, v, v, 255]), 1, 1); t.needsUpdate = true; return t; };

/** depth: 0 far .. 1 near, mask: 1 subject .. 0 background (textures, optional). amounts: 0..1 */
export function dreamPass(glsl, { width = 1, height = 1, depth, mask, amounts = {} } = {}) {
  const v = { uAmount: 1, uRefract: 0.6, uCaustic: 0.8, uCausticScale: 0.5, uCloud: 0.7, uHalation: 0.8, uGrade: 0.85, uLift: 0.8, uGrain: 0.6, ...amounts };
  const uniforms = { tImage: { value: null }, tDepth: { value: depth ?? flat(128) }, tMask: { value: mask ?? flat(140) }, uRes: { value: new THREE.Vector2(width, height) }, uTime: { value: 0 } };
  for (const k in v) uniforms[k] = { value: v[k] };
  return new ShaderPass(new THREE.ShaderMaterial({
    glslVersion: THREE.GLSL3, uniforms, depthTest: false, depthWrite: false,
    vertexShader: "out vec2 vUv; void main(){ vUv = uv; gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0); }",
    fragmentShader: "in vec2 vUv; out vec4 color;\n" + glsl + "\nvoid main(){ color = vec4(dreamWater(vUv), 1.0); }",
  }), "tImage");
}

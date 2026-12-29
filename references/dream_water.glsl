// DREAM_WATER, one pass. GLSL ES 3.00 / GLSL 3.30. Every amount is 0..1; uAmount 0 returns the input unchanged.
// tImage = picture (display-referred sRGB), tDepth = 0 far .. 1 near (0.5 everywhere if unknown), tMask = subject 1 / background 0 (0.55 everywhere if unknown: weak light, weak haze).
uniform sampler2D tImage, tDepth, tMask;
uniform vec2 uRes; uniform float uTime, uAmount, uRefract, uCaustic, uCausticScale, uCloud, uHalation, uGrade, uLift, uGrain;

float h21(vec2 p){ p=fract(p*vec2(123.34,456.21)); p+=dot(p,p+45.32); return fract(p.x*p.y); }
float vn(vec2 p){ vec2 i=floor(p),f=fract(p); f=f*f*(3.-2.*f); return mix(mix(h21(i),h21(i+vec2(1,0)),f.x),mix(h21(i+vec2(0,1)),h21(i+1.),f.x),f.y); }
float fbm(vec2 p){ float s=0.,a=.5; for(int i=0;i<5;i++){ s+=a*vn(p); p=mat2(1.6,1.2,-1.2,1.6)*p+7.1; a*=.5; } return s; }
float luma(vec3 c){ return dot(c,vec3(.2126,.7152,.0722)); }
vec2 h22(vec2 p){ return fract(sin(vec2(dot(p,vec2(127.1,311.7)),dot(p,vec2(269.5,183.3))))*43758.5453); }
// Distance to the nearest border between cells whose centres wander: a closed net, as light under water makes it.
float net(vec2 p,float t){ p+=.8*vec2(vn(p*.9+t*.3),vn(p*.9-t*.26+8.))+.36*vec2(vn(p*2.3-t*.4),vn(p*2.3+t*.36+4.))+.11*vec2(vn(p*5.7+t*.5),vn(p*5.7-t*.5+2.)); vec2 i=floor(p),f=fract(p),mg,mr; float md=8.;
  for(int y=-1;y<=1;y++)for(int x=-1;x<=1;x++){ vec2 g=vec2(x,y),o=h22(i+g); o=.5+.42*sin(t*1.1+6.2831*o); vec2 r=g+o-f; float d=dot(r,r); if(d<md){md=d;mr=r;mg=g;} }
  md=8.; for(int y=-2;y<=2;y++)for(int x=-2;x<=2;x++){ vec2 g=mg+vec2(x,y),o=h22(i+g); o=.5+.42*sin(t*1.1+6.2831*o); vec2 r=g+o-f; if(dot(mr-r,mr-r)>1e-4) md=min(md,dot(.5*(mr+r),normalize(r-mr))); } return md; }
float caustic(vec2 p,float t){ float wide=.05+.13*vn(p*.8+t*.2); float a=1.-smoothstep(0.,wide,net(p,t)), b=1.-smoothstep(0.,wide*1.6,net(p*.62+11.3,-t*.8)); float glow=exp(-7.*net(p,t)); return clamp(a*a*.75+a*b*.9+glow*.16,0.,1.6)*smoothstep(.12,.62,vn(p*.7-t*.15)+.25*vn(p*2.1+t*.1)); }

// Light gathered by moving water, computed instead of drawn: every wave bends the rays by its slope, and where neighbouring
// rays meet the same floor area gets more light. Brightness = 1 / |det J| of that map, J = I + depth * Hessian of the height.
float gather(vec2 p,float t,float depth){ float xx=0.,yy=0.,xy=0.,k=1.35,a=.34; vec2 dir=vec2(.8,.6);
  for(int i=0;i<9;i++){ float ph=dot(dir,p)*k+t*sqrt(k)*1.15+float(i)*2.13; ph+=.55*sin(dot(vec2(-dir.y,dir.x),p)*k*.47+t*.31+float(i)); float s=-a*k*k*sin(ph)*.36; xx+=s*dir.x*dir.x; yy+=s*dir.y*dir.y; xy+=s*dir.x*dir.y;
    dir=mat2(-.7374,.6755,-.6755,-.7374)*dir; k*=1.27; a*=.70; }
  float det=(1.+depth*xx)*(1.+depth*yy)-depth*depth*xy*xy; return min(1./(abs(det)+.10),9.); }
// three depths for red, green and blue: the coloured edge of real caustics. Mean brought to 0, so it adds light only where light gathers.
vec3 caustic3(vec2 p,float t){ vec3 g=vec3(gather(p,t,0.499),gather(p,t,0.520),gather(p,t,0.543)); return pow(clamp((g-1.)*.30,0.,1.6),vec3(1.5)); }

vec3 dreamWater(vec2 uv){
  vec3 src=texture(tImage,uv).rgb; float asp=uRes.x/uRes.y; vec2 p=vec2(uv.x*asp,uv.y); float t=uTime;
  // 1 refraction: slow and long, never a ripple filter
  vec2 w=vec2(vn(p*3.+vec2(0,t*.25))-.5,vn(p*3.+vec2(5.2,-t*.22))-.5)*.022*uRefract*uAmount; vec2 u=clamp(uv+w,0.,1.);
  vec3 c=texture(tImage,u).rgb; float d=texture(tDepth,u).r, m=texture(tMask,u).r;
  // 2 halation: only the brightest parts, blurred wide, added in orange (golden-angle disc, 40 taps)
  vec3 hal=vec3(0); float sw=0.;
  for(int i=0;i<40;i++){ float r=sqrt((float(i)+.5)/40.), a=float(i)*2.39996; vec2 o=vec2(cos(a)/asp,sin(a))*r*.045; vec3 s=texture(tImage,u+o).rgb; float k=exp(-3.*r*r); hal+=s*smoothstep(.62,.95,luma(s))*k; sw+=k; }
  hal/=sw;
  // 3 grade: cool shadows, warm lights, less of every other colour
  float l=luma(c); vec3 cool=mix(vec3(.10,.30,.40),vec3(.62,.80,.82),l*l), warm=mix(vec3(.80,.34,.16),vec3(1.,.80,.62),l);
  vec3 duo=mix(cool*(.55+.62*l),warm*(.35+.72*l),smoothstep(.18,.92,l*.62+1.1*(c.r-c.b)+.12));
  vec3 g=mix(c,mix(duo,c*mix(vec3(.86,1.,1.05),vec3(1.08,.98,.88),l),.42+.46*smoothstep(.12,.45,c.r-c.b)),uGrade);
  // 4 clouds or haze: behind the subject, thicker with distance
  float cl=fbm(p*vec2(1.5,2.6)+vec2(t*.03,-t*.015)+1.1*fbm(p*2.7+t*.04)); cl=smoothstep(.45,.74,cl)*(.30+.70*smoothstep(.25,.70,fbm(p*vec2(6.,9.)+cl*3.)));
  g=mix(g,vec3(.93,.80,.72),uCloud*.80*cl*(1.-.96*m)*mix(1.,.5,d)*(1.-.45*l));
  // 5 caustics: the pattern is shifted and stretched by depth, so it bends over the body; strongest on lit, near parts
  vec2 cp=p*mix(4.,16.,uCausticScale)*1.0*(1.15-.35*d)+vec2(d*1.8,-d*1.2); vec3 ca=caustic3(cp,t)*1.15+vec3(.42*caustic(cp*.42,t));
  float lit=smoothstep(.06,.55,l)*(1.-.88*smoothstep(.62,.92,l))*mix(.0,1.25,m*m)*mix(.6,1.15,d);
  g+=uCaustic*(vec3(1.,.66,.30)+g*.5)*ca*lit*.95;
  g+=uHalation*vec3(1.,.42,.16)*hal*.95*(1.-smoothstep(.45,.95,l));
  // 6 lifted blacks with a soft shoulder
  g=mix(g,vec3(.045,.085,.10)+g*.90,uLift); g=mix(g,1.-exp(-g*1.55),.35*uLift);
  // 7 grain, last, in pixels, less in the lights
  float n=h21(floor(uv*uRes)+fract(t)*61.7)-.5; g+=n*.075*uGrain*(1.-.55*luma(g));
  return mix(src,clamp(g,0.,1.),uAmount);
}

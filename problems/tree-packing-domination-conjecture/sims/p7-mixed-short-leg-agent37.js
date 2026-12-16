// Agent37: exact rooted-profile regression for radius-seven mixed-leg sparse cores.
// Run: node p7-mixed-short-leg-agent37.js
function exactDP(d,branches){
 const Q=d-2, adj=[[]];
 function path(v,l){for(let j=0;j<l;j++){const w=adj.length;adj.push([v]);adj[v].push(w);v=w;}return v;}
 for(const br of branches){const u=path(0,2);for(const [s,t] of br){const h=path(u,1);for(let i=0;i<s;i++)path(h,Q);for(let i=0;i<t;i++)path(h,Q-1);}}
 const B=d+2;
 function dfs(v,p){let st=new Map([[0,1],[(d+1)*B+1,0]]);
  for(const w of adj[v])if(w!==p){const next=new Map();for(const [kc,cc] of dfs(w,v)){const c=Math.min(d+1,Math.floor(kc/B)+1),e=kc%B-1,e1=e<0?-1:e+1;for(const [ka,ca] of st){const a=Math.floor(ka/B),b=ka%B-1;if(a+c<8)continue;const r=Math.max(b>=0&&b+c>d?b:-1,e1>=0&&e1+a>d?e1:-1);if(r>=d)continue;const key=Math.min(a,c)*B+r+1;next.set(key,Math.min(next.get(key)??Infinity,cc+ca));}}st=next;}
  return st;}
 return {g:Math.min(...[...dfs(0,-1)].filter(([k])=>k%B===0).map(([k,v])=>v)),n:adj.length};
}
function formula(br){const a=br.map(b=>({S:b.reduce((z,[s])=>z+s,0),T:b.reduce((z,[s,t])=>z+t,0),m:Math.max(...b.map(([s,t])=>s-1)),u:Math.max(...b.map(([s,t])=>s+t-1))}));const L=a.reduce((s,x)=>s+x.S,0),T=a.reduce((s,x)=>s+x.T,0),U=a.reduce((s,x)=>s+Math.max(x.T,x.u),0),H=br.reduce((s,x)=>s+x.length,0);const M=Math.max(...a.map(x=>x.S+T-1),...a.map(x=>x.S+x.T-1+U-Math.max(x.T,x.u)),T+a.reduce((s,x)=>s+x.m,0));return {g:L+T-M,L,T,H,M,b:br.length};}
let seed=0x516f5cab;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}let tests=0,maxN=0;for(let d=7;d<=12;d++){for(let j=0;j<100;j++){const br=Array.from({length:1+rnd(5)},()=>Array.from({length:1+rnd(5)},()=>[1+rnd(5),rnd(6)]));const f=formula(br),g=exactDP(d,br);if(g.g!==f.g)throw Error(JSON.stringify({d,br,f,g}));const Q=d-2,delta=g.n-Q*g.g;const X=f.L-f.H,B=br.reduce((z,b)=>z+Math.max(...b.map(([s])=>s-1)),0);if((2*Q-1)**2*Math.max(0,X-B)**2>f.H*(delta-f.H)**2)throw Error("deficit");tests++;maxN=Math.max(maxN,g.n);}for(let k=1;k<=6;k++)for(let t=0;t<=3;t++){const s=Math.max(1,(k-1)*t);const br=Array.from({length:k},()=>Array.from({length:k},()=>[s,t]));const f=formula(br),g=exactDP(d,br);if(g.g!==f.g)throw Error(JSON.stringify({d,k,t,f,g}));tests++;maxN=Math.max(maxN,g.n);}}
console.log({tests,maxN,seed});

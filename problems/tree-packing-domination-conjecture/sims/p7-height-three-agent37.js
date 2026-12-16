function exactDP(d,branches){
 const Q=d-2,adj=[[]];function path(v,l){for(let j=0;j<l;j++){const w=adj.length;adj.push([v]);adj[v].push(w);v=w;}return v;}
 for(const br of branches){const a=path(0,1);for(const gr of br){const u=path(a,1);for(const [s,t] of gr){const h=path(u,1);for(let i=0;i<s;i++)path(h,Q);for(let i=0;i<t;i++)path(h,Q-1);}}}
 const B=d+2;
 function dfs(v,p){let st=new Map([[0,1],[(d+1)*B+1,0]]);
  for(const w of adj[v])if(w!==p){const next=new Map();for(const [kc,cc] of dfs(w,v)){const c=Math.min(d+1,Math.floor(kc/B)+1),e=kc%B-1,e1=e<0?-1:e+1;for(const [ka,ca] of st){const a=Math.floor(ka/B),b=ka%B-1;if(a+c<8)continue;const r=Math.max(b>=0&&b+c>d?b:-1,e1>=0&&e1+a>d?e1:-1);if(r>=d)continue;const key=Math.min(a,c)*B+r+1;next.set(key,Math.min(next.get(key)??Infinity,cc+ca));}}st=next;}
  return st;}
 return {g:Math.min(...[...dfs(0,-1)].filter(([k])=>k%B===0).map(([k,v])=>v)),n:adj.length};
}
function formula(br){const a=br.map(b=>{const groups=b.map(g=>({S:g.reduce((z,[s])=>z+s,0),T:g.reduce((z,[s,t])=>z+t,0),m:Math.max(...g.map(([s,t])=>s-1)),u:Math.max(...g.map(([s,t])=>s+t-1)),H:g.length}));return {groups,S:groups.reduce((z,g)=>z+g.S,0),T:groups.reduce((z,g)=>z+g.T,0),m:Math.max(...groups.map(g=>g.m)),B:groups.reduce((z,g)=>z+g.m,0),V:groups.reduce((z,g)=>z+Math.max(g.T,g.u),0),H:groups.reduce((z,g)=>z+g.H,0)};});const L=a.reduce((s,x)=>s+x.S,0),T=a.reduce((s,x)=>s+x.T,0),V=a.reduce((s,x)=>s+x.V,0),H=a.reduce((s,x)=>s+x.H,0),M=Math.max(...a.map(x=>x.S+x.T-1),...a.flatMap(x=>x.groups.map(g=>g.S+T-1)),...a.flatMap(x=>x.groups.map(g=>g.S+g.T-1+V-x.V)),a.reduce((s,x)=>s+Math.max(x.T+x.m,x.V),0));return {g:L+T-M,L,T,H,M,a};}
let seed=0x9be1237a;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}let tests=0,maxN=0;for(let d=7;d<=12;d++){for(let j=0;j<120;j++){const br=Array.from({length:1+rnd(4)},()=>Array.from({length:1+rnd(3)},()=>Array.from({length:1+rnd(4)},()=>[1+rnd(5),rnd(6)])));const f=formula(br),g=exactDP(d,br);if(g.g!==f.g)throw Error(JSON.stringify({d,br,f,g}));tests++;maxN=Math.max(maxN,g.n);}
for(let k=1;k<=7;k++){const Q=d-2,h=Math.max(1,Math.round((2-2/Q)*k)),s=k;const br=Array.from({length:k},()=>Array.from({length:2},()=>Array.from({length:h},(_,j)=>[s,Math.floor(s/h)+(j<s%h?1:0)])));const f=formula(br),g=exactDP(d,br);if(g.g!==f.g)throw Error(JSON.stringify({d,k,h,f,g}));tests++;maxN=Math.max(maxN,g.n);}}
console.log({tests,maxN,seed});

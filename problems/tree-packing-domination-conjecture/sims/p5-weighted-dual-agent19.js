// Node.js, no dependencies. Exact weighted radius-five tree-ball dual and overlap replay.
function run(){
 let seed=0x9d18c5a3;const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
 const check=(v,m)=>{if(!v)throw Error(m)};
 let tests=0,brute=0,mixed=0,positive=0,maxH=0;
 function solve(corePar,hubs,weights,small=false,expected=null){
  const n=corePar.length,par=[-1],dep=[0],adj=[[]],orig=[0],edge=[-1],w=[0],projection=[0],corePoints=[0];
  function add(p,h){const v=par.length;par.push(p);dep.push(dep[p]+1);adj.push([p]);adj[p].push(v);w.push(0);projection.push(h);return v}
  for(let i=1;i<n;i++){let e=add(orig[corePar[i]],-1);let v=add(e,-1);edge[i]=e;orig[i]=v;projection[e]=e;projection[v]=v;corePoints.push(e,v)}
  const tips=[];
  for(let i=0;i<hubs.length;i++){const h=hubs[i],v=orig[h];w[v]=weights[i];tips.push(add(add(v,v),v))}
  function ball(x,r){let out=[],st=[[x,-1,0]];while(st.length){const [v,p,d]=st.pop();out.push(v);if(d<r)for(const y of adj[v])if(y!==p)st.push([y,v,d+1])}return out}
  const objects=[];
  for(const x of [...orig,...tips]){let c=ball(x,2).reduce((s,v)=>s+w[v],0);if(!c)continue;let top=x;for(let i=0;i<5&&par[top]>=0;i++)top=par[top];objects.push({x,c,b:ball(x,5),top})}
  objects.sort((a,b)=>dep[b.top]-dep[a.top]||a.x-b.x);
  const z=Array(par.length).fill(0);
  for(const o of objects){o.r=Math.max(0,o.c-o.b.reduce((s,v)=>s+z[v],0));z[o.top]+=o.r}
  let W=z.reduce((s,v)=>s+v,0),score=0;let occ=new Set();
  for(let i=objects.length-1;i>=0;i--){let o=objects[i];if(o.r&&!o.b.some(v=>occ.has(v))){for(const v of o.b)occ.add(v);score+=o.c;check(o.b.reduce((s,v)=>s+z[v],0)===o.c,"tight")}}
  check(score===W,"duality");for(const o of objects)check(o.b.reduce((s,v)=>s+z[v],0)>=o.c,"feasible");
  if(expected!==null){check(W===expected,"mixed formula");mixed++}
  if(small&&objects.length<=23){
   const masks=objects.map(o=>o.b.reduce((m,v)=>m|(1n<<BigInt(v)),0n));let best=0;
   function rec(i,m,s){if(i===objects.length){best=Math.max(best,s);return}rec(i+1,m,s);if(!(m&masks[i]))rec(i+1,m|masks[i],s+objects[i].c)}
   rec(0,0n,0);check(best===W,"brute");brute++;
  }
  for(let v=2*n-1;v<z.length;v++){z[projection[v]]+=z[v];z[v]=0}
  for(const o of objects)check(o.b.reduce((s,v)=>s+z[v],0)>=o.c,"projection");
  let S=weights.reduce((a,b)=>a+b,0),H=hubs.length;
  tests++;if(!S){check(W===0,"zero");return}positive++;maxH=Math.max(maxH,H);
  let mu=orig.map(v=>z[v]/W),lam=edge.map(v=>v<0?0:z[v]/W),b=[...mu];
  for(let v=1;v<n;v++){b[v]+=lam[v];b[corePar[v]]+=lam[v]}
  let U=Array(n).fill(0),ks=Array(n).fill(0),Utot=0;
  for(let i=0;i<H;i++){let h=hubs[i];check(ball(tips[i],5).reduce((a,v)=>a+z[v],0)>=weights[i],"tip");if(corePar[h]>=0){let a=corePar[h],u=Math.min(weights[i]/W,b[a]);U[a]+=u;ks[a]++;Utot+=u}}
  check(S/W-Utot<=2+1e-8,"discard");
  let eta=H**(-1/4),A=new Set(),heavy=0;
  for(let v=0;v<n;v++){check(U[v]<=1+1e-9&&U[v]<=ks[v]*b[v]+1e-9,"group cap");if(ks[v]&&b[v]<=eta)A.add(v);else if(b[v]>eta)heavy+=U[v]}
  check(heavy<=2/eta+1e-8,"heavy");
  let E=new Set(),D=0;
  for(let v=1;v<n;v++)if(A.has(v)&&A.has(corePar[v])){E.add(edge[v]);D+=lam[v]}
  let error=0,good=0,square=0;
  for(const v of A){good+=U[v];square+=b[v]*U[v];if(v&&E.has(edge[v])){let local=ball(orig[v],5).filter(q=>E.has(q)).reduce((a,q)=>a+z[q]/W,0);error+=lam[v]*local;check(U[v]<=1-D+local+1e-8,"complement cap")}}
  check(error<=7*eta*D+1e-7,"overlap error");
  check(square<=1+D*(1-D)+error+1e-7,"budget identity");
  check(good<=Math.sqrt(H*(1.25+7*eta))+1e-7,"group sum");
  check(S/W<=Math.sqrt(5*H)/2+8*H**0.25+1e-7,"weighted bound");
 }
 for(let it=0;it<800;it++){let n=1+rnd(it<120?10:120),p=[-1];for(let j=1;j<n;j++)p.push(it%4===0?j-1:rnd(j));let h=[],w=[];for(let j=0;j<n;j++)if(j===0||rnd(3)===0){h.push(j);w.push(rnd(12))}solve(p,h,w,it<120)}
 for(let k=1;k<=30;k++){let p=[-1],h=[],w=[];function add(a){p.push(a);return p.length-1}function hubs(a,m){for(let j=0;j<m;j++){h.push(add(a));w.push(1)}}for(let i=0;i<k;i++){let u=add(0),v=add(u);hubs(u,2*k);hubs(v,k)}for(let i=0;i<k;i++)hubs(add(0),2*k);solve(p,h,w,false,2*k)}
 return{tests,brute,mixed,positive,maxH,seed:seed>>>0}
}
console.log(JSON.stringify(run()));

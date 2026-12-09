// Node.js, no dependencies. Exact weighted tree-ball primal/dual and threshold regression.
function run(){
 let seed=0x5ca19d31;function rnd(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n}
 function check(x,m){if(!x)throw Error(m)}
 let cases=0,bruteCases=0,balanced=0,thresholdCases=0,largestH=0,largestRatio=0;
 function solve(corePar,hubs,weights,brute=false,expected=null){
  let N0=corePar.length,H=hubs.length;
  const par=[...corePar],dep=Array(N0).fill(0),adj=Array.from({length:N0},()=>[]);
  for(let i=1;i<N0;i++){dep[i]=dep[par[i]]+1;adj[i].push(par[i]);adj[par[i]].push(i)}
  const w=Array(N0).fill(0),hubOf=Array(N0).fill(-1);
  function add(p,h){let v=par.length;par.push(p);dep.push(dep[p]+1);adj.push([p]);adj[p].push(v);w.push(0);hubOf.push(h);return v}
  let tips=[];for(let i=0;i<H;i++){let h=hubs[i];w[h]=weights[i];tips.push(add(add(h,h),h))}
  let N=par.length;function ball(x,r){let out=[],st=[[x,-1,0]];while(st.length){let [v,p,d]=st.pop();out.push(v);if(d<r)for(const y of adj[v])if(y!==p)st.push([y,v,d+1])}return out}
  const objects=[];
  for(let x=0;x<N;x++){let b2=ball(x,2),c=b2.reduce((s,v)=>s+w[v],0);if(!c)continue;let b3=ball(x,3);let top=x;for(let i=0;i<3&&par[top]>=0;i++)top=par[top];objects.push({x,c,b:b3,top})}
  objects.sort((a,b)=>dep[b.top]-dep[a.top]||a.x-b.x);
  const z=Array(N).fill(0);
  for(const o of objects){o.r=Math.max(0,o.c-o.b.reduce((s,v)=>s+z[v],0));z[o.top]+=o.r}
  let W=z.reduce((s,v)=>s+v,0);const occupied=new Set();let score=0;
  for(let i=objects.length-1;i>=0;i--){let o=objects[i];if(o.r&&!o.b.some(v=>occupied.has(v))){for(const v of o.b)occupied.add(v);score+=o.c;check(o.b.reduce((s,v)=>s+z[v],0)===o.c,"selected tightness")}}
  check(score===W,"primal dual equality");for(const o of objects)check(o.b.reduce((s,v)=>s+z[v],0)>=o.c,"dual feasibility");
  if(expected!==null){check(W===expected,"balanced exact formula");balanced++}
  if(brute&&objects.length<=23){
   const masks=objects.map(o=>o.b.reduce((m,v)=>m|(1n<<BigInt(v)),0n));
   let best=0;
   function rec(i,mask,val){if(i===objects.length){best=Math.max(best,val);return}rec(i+1,mask,val);if(!(mask&masks[i]))rec(i+1,mask|masks[i],val+objects[i].c)}
   rec(0,0n,0);check(best===W,"brute disagreement");bruteCases++
  }
  for(let v=N0;v<N;v++){z[hubOf[v]]+=z[v];z[v]=0}
  for(const o of objects)check(o.b.reduce((s,v)=>s+z[v],0)>=o.c,"projected dual");
  const S=weights.reduce((a,b)=>a+b,0);if(!S){check(W===0,"zero weight");cases++;return}
  check(W>0,"positive weight");let zz=z.map(t=>t/W);
  let U=Array(N0).fill(0),kids=Array.from({length:N0},()=>[]),uTotal=0;
  for(let i=0;i<H;i++){let h=hubs[i],ww=w[h]/W;check(ball(tips[i],3).reduce((s,v)=>s+zz[v],0)+1e-10>=ww,"tip bound");if(par[h]>=0){let a=par[h];kids[a].push(h);let u=Math.min(ww,zz[a]);U[a]+=u;uTotal+=u}}
  check(S/W-uTotal<=2+1e-8,"discarded hub mass");
  const ep=H**(-1/4),eta=H**(-3/8),theta=H**(-1/8),L=[];
  let small=0,heavy=0;
  for(let v=0;v<N0;v++){check(U[v]<=1+1e-9&&U[v]<=kids[v].length*zz[v]+1e-9,"group cap");if(U[v]<ep)small+=U[v];else if(zz[v]>eta)heavy+=U[v];else L.push(v)}
  check(small<=Math.sqrt(H*ep)+1e-8,"small groups");check(heavy<=1/eta+1e-8,"heavy groups");
  let set=new Set(L),Z=L.reduce((s,v)=>s+zz[v],0);
  for(let v=0;v<N0;v++){let s=ball(v,1).filter(x=>x<N0&&set.has(x)).reduce((a,x)=>a+U[x],0);check(s<=1+1e-8,"local group mass")}
  let order=[...L].sort((a,b)=>dep[a]-dep[b]||a-b),rank=new Map(order.map((v,i)=>[v,i]));let bad=0,good=0,laterSum=0;
  let subtree=zz.slice(0,N0);for(let v=N0-1;v>0;v--)subtree[par[v]]+=subtree[v];
  for(let v of order){let nb=ball(v,2).filter(x=>x!==v&&set.has(x)),earlier=nb.filter(x=>rank.get(x)<rank.get(v)),later=nb.filter(x=>rank.get(x)>rank.get(v));
   let a=earlier.reduce((s,x)=>s+zz[x],0),b=later.reduce((s,x)=>s+zz[x],0);check(a<=eta/ep+1e-8,"earlier mass");laterSum+=b;
   if(b>theta){bad+=U[v];continue}
   let h=kids[v].reduce((a,x)=>subtree[x]<subtree[a]?x:a,kids[v][0]);
   check(subtree[h]<=eta/ep+1e-8,"small child subtree");
   let err=eta+2*eta/ep+theta;
   check(U[v]<=1-Z+err+1e-8,"good cap");
   good+=U[v];
  }
  check(laterSum<=1/ep+1e-8,"total later mass");
  check(bad<=1/(ep*theta)+1e-8,"bad count");
  check(good<=Math.sqrt(H*Z*(1-Z+eta+2*eta/ep+theta))+1e-7,"good aggregate");
  check(S/W<=0.5*Math.sqrt(H)+9*H**(3/8)+1e-7,"final quantitative bound");
  thresholdCases++;largestH=Math.max(largestH,H);largestRatio=Math.max(largestRatio,S/W/Math.sqrt(H));cases++;
 }
 for(let i=0;i<800;i++){
   let n=1+rnd(i<120?10:100),p=[-1];for(let j=1;j<n;j++)p.push(i%4===0?j-1:rnd(j));
   let h=[],w=[];for(let v=0;v<n;v++)if(v===0||rnd(3)===0){h.push(v);w.push(rnd(12))}
   solve(p,h,w,i<120);
 }
 for(let k=2;k<=60;k++){
  let p=[-1],h=[],w=[];
  for(let i=0;i<k;i++){let a=p.length;p.push(0);let b=p.length;p.push(a);for(let j=0;j<k;j++){h.push(p.length);w.push(1);p.push(b)}}
  solve(p,h,w,false,2*k-1)
 }
 return {cases,bruteCases,balanced,thresholdCases,largestH,largestRatio,seed:(seed>>>0)}
}
console.log(JSON.stringify(run()));

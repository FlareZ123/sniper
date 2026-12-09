// Agent 11, exact canonical realization and weighted List-k counting. Run: node canonical_defect_count_agent11.js
function assert(x,msg="assertion"){if(!x)throw Error(msg)}

function graph(h,e){return h.map((x,i)=>h.map((y,j)=>i<j?j<=e[i]&&x<y:j<i?i<=e[j]&&y<x:false))}

function components(e){
 const n=e.length,p=Array.from({length:n},(_,i)=>i);
 function root(i){while(p[i]!==i)i=p[i];return i}
 for(let i=0;i<n;i++)for(let j=i+1;j<=e[i];j++)if(e[i]<e[j])p[root(j)]=root(i);
 const groups=new Map();for(let i=0;i<n;i++){const a=root(i);if(!groups.has(a))groups.set(a,[]);groups.get(a).push(i)}
 return [...groups.values()].sort((a,b)=>a[0]-b[0])
}

function canonical(L,U){
 const n=L.length,e=Array(n);let C=[];
 for(let i=n-1;i>=0;i--){
  assert(i<=L[i]&&L[i]<=U[i]&&U[i]<n,"infeasible bounds");
  e[i]=L[i];for(const c of C)if(c.a<=L[i]&&c.E<=U[i])e[i]=Math.max(e[i],c.E);
  const hits=C.filter(c=>c.a<=L[i]&&c.E>U[i]);
  C=C.filter(c=>!(c.a<=L[i]&&c.E>U[i]));
  C.push({a:i,E:Math.max(e[i],...hits.map(c=>c.E)),v:[i,...hits.flatMap(c=>c.v)].sort((a,b)=>a-b)});
 }
 return {e,C:C.sort((a,b)=>a.a-b.a).map(c=>c.v)}
}

function bounds(g,h){
 const n=g.length,L=Array.from({length:n},(_,i)=>i),U=Array(n).fill(n-1);
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
  if(g[i][j]){if(h[i]>=h[j])return null;L[i]=j}
  else if(h[i]<h[j])U[i]=Math.min(U[i],j-1);
 }
 return L.every((x,i)=>x<=U[i])?{L,U}:null
}

function representation(g){
 const n=g.length,L=Array.from({length:n},(_,i)=>i),D=Array.from({length:n},()=>[]),deg=Array(n).fill(0);
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(g[i][j])L[i]=j;
 for(let i=0;i<n;i++)for(let j=i+1;j<=L[i];j++){
  const [a,b]=g[i][j]?[i,j]:[j,i];D[a].push(b);deg[b]++;
 }
 const h=Array(n).fill(-1);
 for(let t=0;t<n;t++){
  let a=n-1;while(a>=0&&(h[a]>=0||deg[a]!==0))a--;
  if(a<0)return null;h[a]=t;for(const b of D[a])deg[b]--;
 }
 const b=bounds(g,h);assert(b,"topological reconstruction");
 const {e,C}=canonical(b.L,b.U);
 assert(JSON.stringify(graph(h,e))===JSON.stringify(g),"graph reconstruction");
 assert(JSON.stringify(C)===JSON.stringify(components(e)),"component reconstruction");
 return {h,e,C,L:b.L,U:b.U}
}

function ranks(g,C,lists,k){
 const n=g.length,rr=Array.from({length:k},()=>Array(n).fill(0)),q=Array(k).fill(0);
 for(let c=0;c<k;c++)for(const v of C)if(lists[v].includes(c)){
  let a=1;for(const u of C){if(u>=v)break;if(!rr[c][u]||g[u][v])continue;
   if(g[u].some((x,z)=>z>v&&x&&!g[v][z]&&lists[z].includes(c)))a=Math.max(a,rr[c][u]+1)}
  rr[c][v]=a;q[c]=Math.max(q[c],a)
 }
 return {rr,q}
}

function count(g,lists,k=3,weights=null){
 const n=g.length,R=representation(g);if(!R)throw Error("not representable");
 const {h,e,C}=R,r=e.map((x,i)=>x*(n+1)+n-i),x=i=>i*(n+1);
 const A=C.map(v=>({v,lo:x(v[0]),hi:Math.max(...v.map(i=>r[i])),children:[],memo:new Map(),...ranks(g,v,lists,k)}));
 const roots=[];
 for(const a of A){let p=null;for(const b of A)if(b.lo<a.lo&&a.hi<b.hi&&(!p||b.hi-b.lo<p.hi-p.lo))p=b;
  if(p)p.children.push(a);else roots.push(a)}
 function rec(a,alpha){
  const key=alpha.join(",");if(a.memo.has(key))return a.memo.get(key);
  const slot=[];for(let c=0;c<k;c++)for(let t=1;t<=a.q[c];t++)slot.push([c,t]);
  const slotIndex=Array.from({length:k},()=>[]);slot.forEach(([c,t],j)=>slotIndex[c][t]=j);
  let states=new Map([[Array(slot.length).fill(-1).join(","),{m:Array(slot.length).fill(-1),w:1n}]]);
  const events=[...a.v.map(v=>({p:x(v),v})),...a.children.map(child=>({p:child.lo,child}))].sort((a,b)=>a.p-b.p);
  function threshold(m,p){const t=alpha.slice();m.forEach((v,j)=>{if(v>=0&&p<r[v])t[slot[j][0]]=Math.min(t[slot[j][0]],h[v])});return t}
  for(const z of events){
   const next=new Map();
   function add(m,w){if(w===0n)return;const s=m.join(","),old=next.get(s);if(old)old.w+=w;else next.set(s,{m,w})}
   for(const {m,w} of states.values()){
    const beta=threshold(m,z.p);
    if(z.child)add(m,w*rec(z.child,beta));
    else for(const c of lists[z.v])if(h[z.v]<beta[c]){
     const mm=m.slice();mm[slotIndex[c][a.rr[c][z.v]]]=z.v;add(mm,w*(weights?BigInt(weights[z.v][c]):1n));
    }
   }
   states=next;
  }
  let ans=0n;for(const z of states.values())ans+=z.w;a.memo.set(key,ans);return ans
 }
 return roots.reduce((w,a)=>w*rec(a,Array(k).fill(n)),1n)
}

function brute(g,lists,weights=null){
 const c=Array(g.length).fill(-1);
 function rec(i){if(i===g.length)return 1n;let w=0n;for(const z of lists[i])if(c.slice(0,i).every((a,j)=>a!==z||!g[i][j])){c[i]=z;w+=rec(i+1)*(weights?BigInt(weights[i][z]):1n)}return w}
 return rec(0)
}

function test(){
 let seed=110006;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
 function perm(n){const p=Array.from({length:n},(_,i)=>i);for(let i=n-1;i>0;i--){const j=rand(i+1);[p[i],p[j]]=[p[j],p[i]]}return p}
 function refines(a,b){return a.every(c=>b.some(d=>c.every(i=>d.includes(i))))}
 function eachperm(a,fn,i=0){if(i===a.length)return fn(a);for(let j=i;j<a.length;j++){[a[i],a[j]]=[a[j],a[i]];eachperm(a,fn,i+1);[a[i],a[j]]=[a[j],a[i]]}}
 let systems=0,assignments=0,ordered=0,feasible=0,heightOrders=0,weighted=0;
 for(let n=1;n<=7;n++)for(let t=0;t<200;t++){
  const L=Array.from({length:n},(_,i)=>i+rand(n-i)),U=L.map(x=>x+rand(n-x)),out=canonical(L,U),e=L.slice();
  assert(JSON.stringify(out.C)===JSON.stringify(components(out.e)));
  function rec(i){if(i===n){assignments++;assert(refines(out.C,components(e)),"nonminimal canonical partition");return}
   for(e[i]=L[i];e[i]<=U[i];e[i]++)rec(i+1)}
  rec(0);systems++
 }
 for(let n=1;n<=5;n++){
  const edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
  for(let m=0;m<2**edges.length;m++){
   const g=Array.from({length:n},()=>Array(n).fill(false));edges.forEach(([i,j],b)=>{g[i][j]=g[j][i]=Boolean(m&(1<<b))});
   const R=representation(g);let yes=false;ordered++;
   eachperm(Array.from({length:n},(_,i)=>i),h=>{
    const b=bounds(g,h);if(!b)return;yes=true;heightOrders++;assert(R&&R.U.every((x,i)=>x>=b.U[i]),"nonmaximal U");
    assert(refines(R.C,canonical(b.L,b.U).C),"nonminimal height-optimized partition")
   });
   assert(Boolean(R)===yes,"recognition mismatch");if(yes)feasible++
  }
 }
 for(let n=1;n<=11;n++)for(let t=0;t<90;t++){
  const h=perm(n),e=Array.from({length:n},(_,i)=>i+rand(n-i)),g=graph(h,e);
  const lists=Array.from({length:n},()=>[0,1,2].filter(()=>rand(7)>1)),w=Array.from({length:n},()=>[rand(4),rand(4),rand(4)]);
  assert(count(g,lists,3,w)===brute(g,lists,w),"weighted counting mismatch");weighted++
 }
 return {seed:110006,systems,assignments,ordered,feasible,heightOrders,weighted}
}

if (typeof module !== 'undefined') { module.exports={graph,components,canonical,bounds,representation,ranks,count,brute,test}; if (require.main===module) console.log(test()); }

'use strict';
// Reproduce with node subcubic_gated_corridors_agent38.js
function diagnostic() {
const assert=(p,s)=>{if(!p)throw Error(s)};
let stats={digraphs:0,schedules:0,forts:0,deletions:0,maxVertices:0};
function build(n,arcs,g) {
 const h=Math.ceil(g/2),p=1+7*h,ell=g%2?g:g+1;
 const adj=[],side=[],owner=[],matching=[],core=[],corr=[];
 const vertex=(b,v)=>{const i=adj.length;adj.push([]);side.push(b);owner.push(v);return i};
 const edge=(u,v)=>{assert(side[u]!==side[v]&&!adj[u].includes(v),"edge");adj[u].push(v);adj[v].push(u)};
 for(let v=0;v<n;v++){
  const r=[],l=[],t=[],s=[],path=[];
  for(let i=0;i<p;i++){r.push(vertex(1,v));l.push(vertex(0,v));path.push(r[i],l[i]);matching.push([r[i],l[i]])}
  for(let i=0;i<p;i++){t.push(vertex(1,v));s.push(vertex(0,v));path.push(t[i],s[i]);matching.push([t[i],s[i]])}
  for(let i=1;i<path.length;i++)edge(path[i-1],path[i]);
  core.push({r,l,t,s,path,in:[],out:[],nr:0,ns:0});
 }
 for(const [u,v] of arcs){
  const U=core[u],V=core[v],bs=U.ns,br=V.nr;
  U.ns+=3;V.nr+=3;assert(U.ns<=6&&V.nr<=6,"degree assumption");
  for(let j=0;j<2;j++){
   const a=Array.from({length:ell+1},(_,i)=>vertex(i%2,u));
   const receiver=j===0?[0,(br+1)*h]:[(br+2)*h,(br+3)*h];
   const sender=j===0?[p-1,p-1-(bs+1)*h]:[p-1-(bs+2)*h,p-1-(bs+3)*h];
   receiver.forEach(i=>edge(a[0],V.r[i]));sender.forEach(i=>edge(a[ell],U.s[i]));
   for(let i=0;i<ell;i++)edge(a[i],a[i+1]);
   for(let i=0;i<=ell;i+=2)matching.push([a[i],a[i+1]]);
   U.out.push(a);V.in.push(a);corr.push({u,v,a});
  }
 }
 return {adj,side,owner,matching,core,corr,p,ell,n};
}
function topo(n,arcs,mask) {
 let left=Array.from({length:n},(_,i)=>i).filter(i=>!(mask>>i&1)),order=[];
 while(left.length){let v=left.find(v=>!arcs.some(([u,w])=>w===v&&left.includes(u)));if(v===undefined)return null;order.push(v);left=left.filter(x=>x!==v)}
 return order;
}
function schedule(H,mask,order,td) {
 const {adj,side,core,p,ell,n}=H;
 let blue=new Uint8Array(adj.length);
 for(let v=0;v<n;v++)if(mask>>v&1){blue[core[v].r[p-1]]=1;if(!td)blue[core[v].l[p-1]]=1}
 const force=(u,v)=>{
  assert(!blue[v]&&adj[u].includes(v)&&adj[u].filter(w=>!blue[w]).length===1,"illegal force");
  if(td)assert(!blue[u],"T actor blue");
  blue[v]=1;
 };
 const d=u=>{assert(!blue[u]&&adj[u].every(w=>blue[w]),"illegal D");blue[u]=1};
 const rightReceiver=v=>{
  const {r,l,in:incoming}=core[v];
  for(let i=p-2;i>=0;i--){force(l[i],r[i]);if(td)d(l[i])}
  for(const a of incoming)for(let i=0;i<ell;i+=2){force(a[i],a[i+1]);if(td)d(a[i])}
 };
 const rightSender=v=>{
  const {s,t,l,r}=core[v];
  for(let j=p-1;j>=0;j--){force(s[j],t[j]);if(td)d(s[j])}
  if(!(mask>>v&1))force(l[p-1],r[p-1]);
  if(td)d(l[p-1]);
 };
 for(let v=0;v<n;v++)if(mask>>v&1)rightReceiver(v);
 for(const v of [...order].reverse()){rightSender(v);rightReceiver(v)}
 for(let v=0;v<n;v++)if(mask>>v&1)rightSender(v);
 if(!td){
  const leftSender=v=>{
   const {t,s,out}=core[v];
   for(let j=0;j<p;j++)force(t[j],s[j]);
   for(const a of out)for(let i=ell;i>0;i-=2)force(a[i],a[i-1]);
  };
  const leftReceiver=v=>{
   const {r,l}=core[v],end=(mask>>v&1)?p-1:p;
   for(let i=0;i<end;i++)force(r[i],l[i]);
  };
  for(let v=0;v<n;v++)if(mask>>v&1)leftSender(v);
  for(const v of order){leftReceiver(v);leftSender(v)}
  for(let v=0;v<n;v++)if(mask>>v&1)leftReceiver(v);
 }
 assert(blue.every(x=>x===1),"incomplete schedule");
 stats.schedules++;
}
function cycles(n,arcs){
 const out=Array.from({length:n},()=>[]);for(const [u,v] of arcs)out[u].push(v);
 const sets=new Set();
 function dfs(start,path,mask){for(const v of out[path.at(-1)]){if(v===start&&path.length>1)sets.add(mask);else if(!(mask>>v&1))dfs(start,[...path,v],mask|(1<<v))}}
 for(let v=0;v<n;v++)dfs(v,[v],1<<v);
 return [...sets];
}
function connected(adj,removed=-1){
 const root=removed===0?1:0,seen=new Uint8Array(adj.length),q=[root];seen[root]=1;
 for(let i=0;i<q.length;i++)for(const v of adj[q[i]])if(v!==removed&&!seen[v]){seen[v]=1;q.push(v)}
 return q.length===adj.length-(removed>=0?1:0);
}
function examine(n,arcs,g) {
 const H=build(n,arcs,g),{adj,side,matching,core,corr}=H,N=adj.length;
 stats.digraphs++;stats.maxVertices=Math.max(stats.maxVertices,N);
 assert(adj.every(a=>a.length<=3),"maximum degree");
 let matched=new Uint8Array(N);
 for(const [u,v] of matching){assert(adj[u].includes(v)&&!matched[u]&&!matched[v],"matching");matched[u]=matched[v]=1}
 assert(matched.every(Boolean),"perfect matching");
 for(let u=0;u<N;u++)for(const v of adj[u])if(v>u){
  const seen=new Set([u]),q=[[u,0]];
  for(let i=0;i<q.length;i++){const [w,d]=q[i];if(d>=g-2)continue;
   for(const z of adj[w])if(!(w===u&&z===v)&&!seen.has(z)){assert(z!==v,"short cycle");seen.add(z);q.push([z,d+1])}
  }
 }
 const cyc=cycles(n,arcs);
 let covered=0;
 for(const mask of cyc){
  covered|=mask;
  const W=new Uint8Array(N);
  for(let v=0;v<n;v++)if(mask>>v&1)for(const x of core[v].path)W[x]=1;
  for(const {u,v,a} of corr)if((mask>>u&1)&&(mask>>v&1))for(const x of a)W[x]=1;
  for(let x=0;x<N;x++){const k=adj[x].filter(y=>W[y]).length;assert(W[x]?k>=2:k===0||k>=2,"fort");}
  const x=W.findIndex(Boolean),q=[x],seen=new Set(q);
  for(let i=0;i<q.length;i++)for(const y of adj[q[i]])if(W[y]&&!seen.has(y)){seen.add(y);q.push(y)}
  assert(q.length===W.reduce((a,b)=>a+b,0),"fort connectivity");stats.forts++;
 }
 if(covered===(1<<n)-1&&connected(adj)){
  for(let i=0;i<N;i++){assert(connected(adj,i),"cut vertex");stats.deletions++}
 }
 for(let mask=0;mask<1<<n;mask++){const order=topo(n,arcs,mask);if(order){schedule(H,mask,order,true);schedule(H,mask,order,false)}}
}
const potential=[];for(let u=0;u<3;u++)for(let v=0;v<3;v++)if(u!==v)potential.push([u,v]);
for(let mask=0;mask<64;mask++)examine(3,potential.filter((_,i)=>mask>>i&1),3);
for(const g of [4,5,7,10])examine(2,[[0,1],[1,0]],g);
for(const g of [3,6,9])examine(4,[[0,1],[1,0],[1,2],[2,3],[3,2]],g);
return stats;
}
console.log(JSON.stringify(diagnostic(),null,2));

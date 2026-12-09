'use strict';
// Reproduce with node cubic_regularization_agent38.js
function cubicDiagnostic(){
 const check=(v,m)=>{if(!v)throw Error(m)};
 const rows=[50,50,194,140,289,260,280,137,69];
 const transpose=r=>Array.from({length:9},(_,j)=>r.reduce((m,x,i)=>m|(((x>>j)&1)<<i),0));
 const pop=m=>{let k=0;while(m){m&=m-1;k++}return k};
 function close1(r,s,disabled=-1){for(;;){let old=s;for(let i=0;i<r.length;i++)if(i!==disabled){let w=r[i]&~s;if(w&&!(w&(w-1)))s|=w}if(s===old)return s}}
 const table=[];
 for(const [r,a,b,seed] of [[rows,6,5,9],[transpose(rows),5,6,3]]){
  check(pop(seed)===2&&(close1(r,seed,b)>>a&1)&&close1(r,seed)===511,"ZT upper signature");
  const rec=[];
  for(const dis of [-1,b])for(let k=0;k<=3;k++){
   let max=0,ok=0,count=0;
   for(let s=0;s<512;s++)if(!(s>>a&1)&&pop(s)===k){const c=close1(r,s|1<<a,dis);max=Math.max(max,pop(c));ok+=c===511;count++}
   rec.push({disabled:dis>=0,k,count,max,ok});
   if(k<(dis>=0?3:2))check(ok===0,"ZT lower signature");
   if(k===(dis>=0?3:2))check(ok>0,"ZT tight signature");
  }
  table.push(rec);
 }
 class Graph{
  constructor(){this.adj=[];this.side=[]}
  v(side){const i=this.adj.length;this.adj.push([]);this.side.push(side);return i}
  e(x,y){check(this.side[x]!==this.side[y]&&!this.adj[x].includes(y),"simple bipartite edge");this.adj[x].push(y);this.adj[y].push(x)}
 }
 function attachZT(G,x,y){
  const A=Array.from({length:9},()=>G.v(0)),B=Array.from({length:9},()=>G.v(1));
  for(let i=0;i<9;i++)for(let j=0;j<9;j++)if(rows[i]>>j&1)G.e(B[i],A[j]);
  G.e(B[5],x);G.e(A[6],y);
  return {verts:[...A,...B],ports:[A[6],B[5]],seeds:[A[0],A[3],B[0],B[1]],fort:[...A.filter((_,i)=>i!==6),...B.filter((_,i)=>i!==5)]};
 }
 function attachZTD(G,x,y){
  function lock(target){
   const b=G.side[target],A=G.v(1-b),B=G.v(1-b),w=G.v(b),u=G.v(b),m=G.v(1-b),v=G.v(b),f=G.v(b),n=G.v(1-b),j=G.v(b);
   for(const path of [[A,w,B],[A,u,m,v,B],[A,f,n,j,B]])for(let k=1;k<path.length;k++)G.e(path[k-1],path[k]);
   const port=G.v(1-b),c1=G.v(1-b),c2=G.v(1-b),d=G.v(b);
   for(const [a,z] of [[port,u],[port,target],[c1,w],[c1,v],[c2,f],[c2,j],[d,m],[d,n]])G.e(a,z);
   return {W:[A,B,w,u,m,v,f,n,j],gates:[port,c1,c2,d],port,target,A,B,w,u,m,v,f,n,j};
  }
  const start=G.adj.length,locks=[lock(x),lock(y)],outputs=locks.flatMap(l=>l.gates);
  const P=Array.from({length:16},(_,i)=>G.v(i%2)),blocks=[];
  for(let i=0;i<16;i++){
   const L=[G.v(0),G.v(0)],R=[G.v(1),G.v(1)],p=G.v(1),q=G.v(0);
   for(const a of L)for(const b of R)G.e(a,b);
   for(const a of L)G.e(a,p);for(const b of R)G.e(b,q);
   const near=i%2?q:p,far=i%2?p:q,nearCore=i%2?R:L,farCore=i%2?L:R;
   G.e(P[i],near);G.e(P[(i+1)%16],far);
   blocks.push({L,R,p,q,near,far,nearCore,farCore,next:P[(i+1)%16]});
  }
  const second=[];
  for(let b=0;b<2;b++){
   const pp=P.filter(v=>G.side[v]===b),gg=outputs.filter(v=>G.side[v]===b);
   for(let i=0;i<4;i++){const s=G.v(1-b);G.e(s,pp[2*i]);G.e(s,pp[2*i+1]);G.e(s,gg[i]);second.push({s,p:pp[2*i],g:gg[i]})}
  }
  const controller=[...P,...blocks.flatMap(b=>[...b.L,...b.R,b.p,b.q]),...second.map(q=>q.s)];
  const verts=Array.from({length:G.adj.length-start},(_,i)=>start+i);
  check(verts.length===146&&controller.length===120,"gadget order");
  return {verts,ports:locks.map(l=>l.port),locks,outputs,P,blocks,second,controller,seeds:[P[0],...blocks.map(b=>b.nearCore[0])]};
 }
 function isFort(G,vs){const W=new Set(vs);return G.adj.every((a,v)=>{const k=a.filter(w=>W.has(w)).length;return W.has(v)?k>=2:k===0||k>=2})}
 function relativeFort(G,F,l){
  const W=new Set([...l.W,l.target]);
  for(const v of F.verts){const k=G.adj[v].filter(w=>W.has(w)).length;check(W.has(v)?k>=2:k===0||k>=2,"relative lock fort")}
 }
 function verifyController(G,F){
  const group=new Map();for(let i=0;i<F.blocks.length;i++)for(const v of [...F.blocks[i].L,...F.blocks[i].R])group.set(v,i);
  const fixed=new Set([...F.outputs,...F.second.map(q=>q.s)]);
  for(const b of F.blocks)check(isFort(G,[...b.L,...b.R]),"mandatory K22");
  for(const v of F.controller){
   const groups=new Set(G.adj[v].filter(x=>group.has(x)).map(x=>group.get(x)));
   const max=groups.size+G.adj[v].filter(x=>fixed.has(x)).length;
   check(max<=1,"baseline controller blocked");
  }
  for(const l of F.locks)relativeFort(G,F,l);
 }
 function closure(G,blue,rule,actors=null,targets=null){
  for(;;){let changed=false;for(let u=0;u<G.adj.length;u++){
   if(actors&&!actors.has(u))continue;
   const w=G.adj[u].filter(v=>!blue[v]);
   if(w.length===1&&(!targets||targets.has(w[0]))){blue[w[0]]=1;changed=true}
   else if(rule==="ZTD"&&w.length===0&&!blue[u]&&(!targets||targets.has(u))){blue[u]=1;changed=true}
  }if(!changed)return}
 }
 function force(G,blue,u,v,whiteActor=false){
  check(!blue[v]&&G.adj[u].includes(v)&&G.adj[u].filter(w=>!blue[w]).length===1,"literal force");
  if(whiteActor)check(!blue[u],"white actor");blue[v]=1;
 }
 function d(G,blue,u){check(!blue[u]&&G.adj[u].every(v=>blue[v]),"literal D");blue[u]=1}
 function preclear(G,F,blue){
  for(const b of F.blocks){
   force(G,blue,b.near,b.nearCore[1],true);
   force(G,blue,b.farCore[0],b.far,true);
   d(G,blue,b.farCore[0]);d(G,blue,b.farCore[1]);d(G,blue,b.near);
   if(!blue[b.next])force(G,blue,b.far,b.next);
  }
  for(const {s,p,g} of F.second){force(G,blue,p,s);force(G,blue,s,g)}
  check(F.controller.every(v=>blue[v])&&F.outputs.every(v=>blue[v])&&F.locks.every(l=>l.W.every(v=>!blue[v])),"controller complete");
 }
 function finishLock(G,l,blue){
  force(G,blue,l.port,l.u);
  force(G,blue,l.m,l.v,true);d(G,blue,l.m);
  force(G,blue,l.u,l.A);force(G,blue,l.v,l.B);
  d(G,blue,l.w);force(G,blue,l.f,l.n,true);d(G,blue,l.f);d(G,blue,l.j);
  check(l.W.every(v=>blue[v]),"lock clear");
 }
 function connected(G,verts,removed=-1){
  const V=new Set(verts.filter(x=>x!==removed)),root=V.values().next().value,seen=new Set([root]),q=[root];
  for(let i=0;i<q.length;i++)for(const v of G.adj[q[i]])if(V.has(v)&&!seen.has(v)){seen.add(v);q.push(v)}
  return q.length===V.size;
 }
 function makeBase(m,mask){
  const G=new Graph(),L=Array.from({length:m},()=>G.v(0)),R=Array.from({length:m},()=>G.v(1));
  for(let i=0;i<m;i++)for(let j=0;j<m;j++)if(mask>>(i*m+j)&1)G.e(L[i],R[j]);
  return G;
 }
 function optimal(G,rule){
  const n=G.adj.length;for(let k=0;k<=n;k++)for(let s=0;s<1<<n;s++)if(pop(s)===k){
   const blue=Uint8Array.from({length:n},(_,i)=>s>>i&1);closure(G,blue,rule);if(blue.every(Boolean))return {k,seeds:Array.from({length:n},(_,i)=>i).filter(i=>s>>i&1)};
  }throw Error("optimum");
 }
 let stats={baseGraphs:0,lifts:0,fillers:0,forts:0,relativeForts:0,controllerActorChecks:0,connectivityChecks:0,largest:0};
 for(let m=2;m<=3;m++)for(let mask=0;mask<1<<(m*m);mask++){
  const base=makeBase(m,mask);if(!base.adj.every(a=>a.length>=2&&a.length<=3))continue;
  stats.baseGraphs++;
  for(const rule of ["ZT","ZTD"]){
   const {k,seeds}=optimal(base,rule),G=makeBase(m,mask),core=Array.from({length:2*m},(_,i)=>i),cs=new Set(core);
   const left=core.filter(v=>G.side[v]===0&&G.adj[v].length===2),right=core.filter(v=>G.side[v]===1&&G.adj[v].length===2),fs=[];
   check(left.length===right.length,"balance");
   for(let i=0;i<left.length;i++)fs.push(rule==="ZT"?attachZT(G,left[i],right[i]):attachZTD(G,left[i],right[i]));
   check(G.adj.every(a=>a.length===3),"cubic");
   const blue=new Uint8Array(G.adj.length);for(const v of seeds)blue[v]=1;
   for(const F of fs)for(const v of F.seeds)blue[v]=1;
   check(blue.reduce((a,b)=>a+b,0)===k+left.length*(rule==="ZT"?4:17),"seed cost");
   for(const F of fs){
    if(rule==="ZT"){check(isFort(G,F.fort),"ZT filler fort");stats.forts++;const ss=new Set(F.verts);closure(G,blue,rule,ss,ss)}
    else {verifyController(G,F);stats.forts+=16;stats.relativeForts+=2;stats.controllerActorChecks+=F.controller.length;preclear(G,F,blue)}
    check(F.ports.every(v=>blue[v]),"ports blue");
    if(stats.fillers<12){for(const v of F.verts){check(connected(G,F.verts,v),"filler cut vertex");stats.connectivityChecks++}}
    stats.fillers++;
   }
   closure(G,blue,rule,cs,cs);check(core.every(v=>blue[v]),"core replay");
   for(const F of fs)if(rule==="ZTD")for(const l of F.locks)finishLock(G,l,blue);
   closure(G,blue,rule);check(blue.every(Boolean),"full lift clear");
   stats.lifts++;stats.largest=Math.max(stats.largest,G.adj.length);
  }
 }
 return {stats,table};
}
console.log(JSON.stringify(cubicDiagnostic(),null,2));

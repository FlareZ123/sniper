// Agent 23: explicit unit-graph checker for arbitrary positive-integer weighted DRS hardness. Independent BFS/profile refinement, no use of symbolic optimizer.
function createWeightedDRSHardness(){
"use strict";
const check=(b,m)=>{if(!b)throw Error(m)};
const range=n=>Array.from({length:n},(_,i)=>i);
function constants(W0){
 const a=1,wg=1,Q0=a+W0+1,P0=Q0+wg,q=4*W0+10,W=q+2*W0+1,L=2*W,K=L+2,M=10*K,A=M-K;
 return {W0,a,wg,Q0,P0,q,W,L,K,M,A};
}
function pairCodes(N){
 const C=2*N*N+1,values=range(N).map(i=>C*(i+1)+(i+1)**2);check(Number.isSafeInteger(values.at(-1)),"code range");
 const seen=new Set();for(let i=0;i<N;i++)for(let j=i;j<N;j++){const v=values[i]+values[j];check(!seen.has(v),"Sidon sum collision");seen.add(v)}
 return {values,W0:values.at(-1)+1};
}
function build(k,W0){
 const p=constants(W0),{a,wg,Q0,P0,q,W,L,K,M,A}=p;
 const pairs=[];for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)pairs.push({i,j,z:k+pairs.length});
 const s=k+pairs.length,g=s,total=s+1;
 const H=[],U=[],V=[],anchors=[],terminal=[],selectors=[],gadgets=[];
 function node(h){const id=H.length;H.push(h);return id}
 function edge(u,v){check(u!==v,"loop");U.push(u);V.push(v)}
 const O=node(0);anchors.push(O);
 function path(u,v,length,height,save=null){
  check(Number.isInteger(length)&&length>=1,"bad path length");
  let prev=u;if(save)save[0]=u;
  for(let i=1;i<length;i++){const w=node(height(i));edge(prev,w);prev=w;if(save)save[i]=w}
  edge(prev,v);if(save)save[length]=v;
 }
 function radial(u,v,save=null){check(H[u]<H[v],"bad radial direction");path(u,v,H[v]-H[u],i=>H[u]+i,save)}
 for(let i=0;i<total;i++){
  const A_i=node(M),B_i=node(M);terminal.push([A_i,B_i]);
  for(const t of [A_i,B_i])for(let copy=0;copy<2;copy++){
   const ar=[];radial(O,t,ar);anchors.push(ar[A]);
  }
  const copies=[];
  for(let copy=0;copy<2;copy++){const z=[];path(A_i,B_i,L,d=>M+Math.min(d,L-d),z);copies.push(z)}
  selectors.push(copies);
 }
 anchors.push(selectors[g][0][W-wg]);
 for(const pair of pairs){
  const r=node(a);edge(O,r);anchors.push(r);
  const P0v=node(P0),PK=node(K),Q0v=node(Q0),qv=node(q),QK=node(K);
  const pp=[],qq=[],r1=[],r2=[],r3=[],r4=[];
  radial(r,P0v,r1);radial(P0v,PK,r2);
  radial(r,Q0v,r3);radial(Q0v,qv,r4);const r5=[];radial(qv,QK,r5);
  for(const seq of [r1,r2])for(const v of seq)pp[H[v]]=v;
  for(const seq of [r3,r4,r5])for(const v of seq)qq[H[v]]=v;
  const [Ax,Bx]=terminal[pair.i],[Ay,By]=terminal[pair.j],[Az,Bz]=terminal[pair.z],[Ag,Bg]=terminal[g];
  // P main terminals A_y, B_x; Q main B_y, B_z; four side arms.
  radial(PK,Ay);radial(PK,Bx);radial(QK,By);radial(QK,Bz);
  radial(P0v,Bg);radial(Q0v,Ag);radial(qv,Ax);radial(r,Az);
  gadgets.push({...pair,r,P:pp,Q:qq});
 }
 const coreN=H.length,coreM=U.length,leaves=[];
 for(const a of anchors){const v=node(H[a]+1);edge(a,v);leaves.push(v)}
 const n=H.length,m=U.length,c=m-n+1;
 const wantC=4*(s+1)+8*pairs.length;check(c===wantC&&coreM-coreN+1===c,"cycle rank mismatch");
 const degree=new Int32Array(n);for(let i=0;i<m;i++){degree[U[i]]++;degree[V[i]]++;check(Math.abs(H[U[i]]-H[V[i]])===1,"nonbipartite height edge")}
 check(leaves.every(v=>degree[v]===1)&&range(coreN).every(v=>degree[v]>=2),"core/leaf degree mismatch");
 const off=new Int32Array(n+1);for(let v=0;v<n;v++)off[v+1]=off[v]+degree[v];
 const next=off.slice(),adj=new Int32Array(2*m);
 for(let i=0;i<m;i++){adj[next[U[i]]++]=V[i];adj[next[V[i]]++]=U[i]}
 // All edges are fresh path interiors; verify no parallel edges independently.
 for(let v=0;v<n;v++){const seen=new Set();for(let i=off[v];i<off[v+1];i++){check(!seen.has(adj[i]),"parallel edge");seen.add(adj[i])}}
 function bfs(r){
  const D=new Int32Array(n);D.fill(-1);const Q=new Int32Array(n);Q[0]=r;D[r]=0;let tail=1;
  for(let head=0;head<tail;head++){const v=Q[head],d=D[v]+1;for(let i=off[v];i<off[v+1];i++){const w=adj[i];if(D[w]<0){D[w]=d;Q[tail++]=w}}}
  check(tail===n,"not connected");return D;
 }
 const height=bfs(O);check(H.every((h,i)=>h===height[i]),"incorrect radial heights");
 const coreAnchors=anchors.slice(),refOriginal=leaves[0];
 function basePartition(marks,ref,limit){
  const refD=bfs(ref);let labels=new Int32Array(limit),classes=1;
  function refine(s,old){
   const D=bfs(s),tab=new Map(),lab=new Int32Array(limit),mul=2*n+1;check(limit*mul<Number.MAX_SAFE_INTEGER,"profile key too large");
   let classes=0;
   for(let v=0;v<limit;v++){
    const key=old[v]*mul+D[v]-refD[v]+n;
    let x=tab.get(key);if(x===undefined){x=classes++;tab.set(key,x)}lab[v]=x;
   }
   return {labels:lab,classes};
  }
  for(const s of marks)if(s!==ref){const z=refine(s,labels);labels=z.labels;classes=z.classes}
  return {labels,classes,refine};
 }
 const cp=basePartition(coreAnchors,O,coreN),gp=basePartition(leaves,refOriginal,n);
 function selected(x,e,copies=[]){
  check(x.length===k&&e.length===pairs.length,"bad variable counts");
  check(x.every(v=>v>0&&v<W0)&&e.every(v=>v>=2&&v<=2*(W0-1)),"code bound");
  const w=x.concat(e.map(v=>q-a-1+v));
  return w.map((v,i)=>selectors[i][copies[i]||0][W-v]);
 }
 function evaluate(x,e,copies=[],auditOriginal=true){
  const marks=selected(x,e,copies);
  let labels=cp.labels,classes=cp.classes;
  for(const v of marks){const z=cp.refine(v,labels);labels=z.labels;classes=z.classes}
  const bad=[];for(let i=0;i<gadgets.length;i++){const g=gadgets[i];if(e[i]>x[g.i]+x[g.j])bad.push([g.P[q+x[g.i]],g.Q[q+x[g.i]+x[g.j]]].sort((a,b)=>a-b))}
  const representative=new Int32Array(classes);representative.fill(-1);const actual=[];
  for(let v=0;v<coreN;v++){const i=labels[v];if(representative[i]===-1)representative[i]=v;else actual.push([representative[i],v])}
  const key=a=>a.map(z=>z.join(",")).sort().join(";");
  check(key(actual)===key(bad),"core collision mismatch "+JSON.stringify({k,W0,x,e,copies,actual,bad}));
  if(auditOriginal){
   let L=gp.labels,C=gp.classes;for(const v of marks){const z=gp.refine(v,L);L=z.labels;C=z.classes}
   check((C===n)===(!bad.length),"literal original graph DRS mismatch");
  }
  const slack=pairs.reduce((sum,z,i)=>sum+x[z.i]+x[z.j]-e[i],0),base=4*(s+1)*W0+1,budget=leaves.length+s*base;
  const actualCost=leaves.length+x.reduce((z,w)=>z+base+(k-1)*w,0)+e.reduce((z,w)=>z+base-w,0);
  check(actualCost===budget+slack,"cost identity");
  check((!bad.length&&actualCost<=budget)===pairs.every((z,i)=>e[i]===x[z.i]+x[z.j]),"budget/clique consistency mismatch");
  check((s+1)*(base-2*W0)+leaves.length>budget,"extra mark exclusion");
  return {feasible:!bad.length,bad:bad.length,slack,cost:actualCost,budget};
 }
 // An explicit instance exporter: all forbidden marks cost budget+1;
 // legal edge/vertex slots are generated directly from a multicolored graph.
 function weightedInstance(classes,inputEdges){
  const N=classes.reduce((z,a)=>z+a.length,0);check(classes.length===k&&classes.every(a=>a.length),"bad color classes");
  const codes=pairCodes(N);check(codes.W0===W0,"production code mismatch");
  const all=classes.flat();check(new Set(all).size===N,"duplicate vertex name");
  const map=new Map(all.map((v,i)=>[v,codes.values[i]])),col=new Map(classes.flatMap((a,i)=>a.map(v=>[v,i])));
  const base=4*(s+1)*W0+1,budget=leaves.length+s*base,cost=new Int32Array(n);cost.fill(budget+1);
  check(budget+1<2**31,"instance cost too large for exporter");
  for(const v of leaves)cost[v]=1;
  for(let i=0;i<k;i++)for(const v of classes[i]){const w=map.get(v);cost[selectors[i][0][W-w]]=base+(k-1)*w}
  for(const [u,v] of inputEdges){
   check(col.has(u)&&col.has(v),"unknown input edge endpoint");const i=Math.min(col.get(u),col.get(v)),j=Math.max(col.get(u),col.get(v));if(i===j)continue;
   const pair=pairs.find(z=>z.i===i&&z.j===j),e=map.get(u)+map.get(v),w=q-a-1+e;
   cost[selectors[pair.z][0][W-w]]=base-e;
  }
  return {n,edges:U.map((u,i)=>[u,V[i]]),costs:Array.from(cost),budget,c};
 }
 return {p,k,W0,n,m,c,coreN,anchors,leaves,selectors,pairs,selected,evaluate,weightedInstance,bfs,cp,gp};
}
function scalar(W0,x,y,e){
 const p=constants(W0),{a,wg,Q0,P0,q,K}=p,z=q-a-1+e,sites=[];
 const add=(name,lo,f)=>{for(let h=lo;h<=K;h++)sites.push({name,h,F:f(h)})};
 sites.push({name:"root",h:a,F:[a,a,a,a]});
 add("P",a+1,h=>[h,Math.max(a,h-x),a,Math.max(a,Math.min(h,P0)-wg)]);
 add("Q",a+1,h=>[Math.max(a,h-y),Math.min(h,q),Math.max(a,h-z),Math.min(h,Q0)]);
 add("PG",P0+1,h=>[P0,Math.max(a,P0-x),a,Math.max(a,h-wg)]);
 add("QG",Q0+1,h=>[Math.max(a,Q0-y),Q0,Math.max(a,Q0-z),h]);
 add("QX",q+1,h=>[Math.max(a,q-y),h,Math.max(a,q-z),Q0]);
 add("R",a+1,h=>[a,a,h,a]);
 const seen=new Map(),bad=[];
 for(const u of sites){const key=u.F.join(",");if(seen.has(key))bad.push([seen.get(key),u]);else seen.set(key,u)}
 const want=e>x+y;
 check(bad.length===(want?1:0),"scalar collision count");
 if(want){const [u,v]=bad[0];check(u.name==="P"&&u.h===q+x&&v.name==="Q"&&v.h===q+x+y,"wrong scalar collision")}
 return sites.length;
}
function regression(full=false){
 const stats={scalarCases:0,scalarSites:0,graphs:0,choices:0,feasible:0,budgetFeasible:0,violations:0,aggregateCoreVertices:0,aggregateOriginalVertices:0,productionCases:0,maxN:0};
 for(let W0=3;W0<=(full?18:12);W0++)for(let x=1;x<W0;x++)for(let y=1;y<W0;y++)for(let e=2;e<=2*(W0-1);e++){stats.scalarCases++;stats.scalarSites+=scalar(W0,x,y,e)}
 function test(M,x,e,copies=[]){
  const z=M.evaluate(x,e,copies,true);stats.choices++;stats.feasible+=z.feasible?1:0;stats.budgetFeasible+=z.feasible&&z.cost<=z.budget?1:0;stats.violations+=z.bad;stats.aggregateCoreVertices+=M.coreN;stats.aggregateOriginalVertices+=M.n;stats.maxN=Math.max(stats.maxN,M.n)
 }
 const T=build(2,5);stats.graphs++;
 for(let x=1;x<5;x++)for(let y=1;y<5;y++)for(let e=2;e<=8;e++)test(T,[x,y],[e],[x%2,y%2,e%2]);
 let seed=0x5ca91e;const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
 const M=build(3,6);stats.graphs++;
 for(let t=0;t<(full?80:30);t++){const x=range(3).map(()=>1+rand(5)),e=range(3).map(()=>2+rand(9));if(t%3===0)for(let i=0;i<3;i++){const z=M.pairs[i];e[i]=x[z.i]+x[z.j]}test(M,x,e,range(6).map(()=>rand(2)))}
 const codes=pairCodes(3),P=build(2,codes.W0);stats.graphs++;
 // Production Sidon-code domains, all pairs of one color-1 choice and two
 // color-2/edge choices. Budget equality identifies the matching edge only.
 for(const y of codes.values.slice(1))for(const z of codes.values.slice(1)){
  test(P,[codes.values[0],y],[codes.values[0]+z]);stats.productionCases++;
 }
 if(full){
  const C=pairCodes(4),B=build(2,C.W0);stats.graphs++;
  for(const x of C.values.slice(0,2))for(const y of C.values.slice(2))for(const u of C.values.slice(0,2))for(const v of C.values.slice(2)){
   test(B,[x,y],[u+v]);stats.productionCases++;
  }
 }
 check(stats.violations>0&&stats.budgetFeasible>0&&stats.feasible>stats.budgetFeasible,"insufficient coverage");
 return stats;
}
return {constants,pairCodes,build,scalar,regression};
}
module.exports=createWeightedDRSHardness();
if(require.main===module)console.log(JSON.stringify(module.exports.regression(process.argv.includes('--full')),null,2));

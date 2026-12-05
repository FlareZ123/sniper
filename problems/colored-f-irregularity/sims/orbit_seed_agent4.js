"use strict";
// Deterministic literal-copy and arbitrary-weight diagnostics; node orbit_seed_agent4.js
function orbitSeedDiagnostic(){
 const assert=(x,m)=>{if(!x)throw Error(m)};
 let state=403304; const rand=n=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n};
 const partition=(weights,M)=>{
  const T=weights.reduce((a,b)=>a+b,0); assert(T>=64*M,"ratio");
  const l=Math.floor(Math.sqrt(T/(4*M))); const A=Math.floor(T/l)-2*M;
  const positive=weights.map((w,i)=>({w,i})).filter(x=>x.w>0); let k=0;
  const out=[];
  for(let i=1;i<l;i++){const target=A+(2*i-l)*M;let sum=0;const indices=[];while(sum<target){assert(k<positive.length,"greedy exhaustion");const x=positive[k++];indices.push(x.i);sum+=x.w}out.push({indices,sum})}
  const indices=positive.slice(k).map(x=>x.i);const sum=positive.slice(k).reduce((a,x)=>a+x.w,0);out.push({indices,sum});
  weights.forEach((w,i)=>{if(w===0)out[0].indices.push(i)});
  assert(out.flatMap(x=>x.indices).sort((a,b)=>a-b).every((x,i)=>x===i)&&out.flatMap(x=>x.indices).length===weights.length,"partition");
  assert(out.reduce((a,x)=>a+x.sum,0)===T,"mass");
  for(let i=0;i<out.length;i++){assert(out[i].sum===out[i].indices.reduce((a,j)=>a+weights[j],0),"literal sum");assert(out[i].sum>(i?out[i-1].sum:M),"strict");assert(out[i].sum*out[i].sum<=36*T*M,"max bound")}
  return out;
 };
 let partitions=0,steps=0;
 for(let n=64;n<=600;n++){const M=1+rand(100);partition(Array(n).fill(M),M);partitions++}
 for(let trial=0;trial<3000;trial++){const M=1+rand(100),n=128+rand(700),w=Array.from({length:n},()=>rand(M+1));if(w.reduce((a,b)=>a+b,0)<64*M)continue;partition(w,M);partitions++}
 for(let trial=0;trial<40;trial++){let M=1+rand(20),w=Array.from({length:20000+rand(10000)},()=>rand(M+1));for(let j=0;j<4&&w.reduce((a,b)=>a+b,0)>=64*M;j++){w=partition(w,M).map(x=>x.sum);M=Math.max(...w);steps++}}
 const edgeKey=(d,u,v,c)=>`${d||u<v?u:v},${d||u<v?v:u},${c}`;
 const graph=(colors,edges,d)=>{const underlying=new Set();for(const [u,v] of edges){const k=[Math.min(u,v),Math.max(u,v)].join(",");assert(u!==v&&!underlying.has(k),"not simple/oriented");underlying.add(k)}return {colors,edges,d,set:new Set(edges.map(([u,v,c])=>edgeKey(d,u,v,c)))}};
 const has=(g,u,v,c)=>g.set.has(edgeKey(g.d,u,v,c));
 const imageKey=(g,map)=>map.slice().sort((a,b)=>a-b).join(",")+"|"+g.edges.map(([u,v,c])=>edgeKey(g.d,map[u],map[v],c)).sort().join(";");
 const embeddings=(p,g,visit)=>{
  assert(p.d===g.d,"direction");const map=Array(p.colors.length).fill(-1),used=new Set();
  const candidates=p.colors.map(c=>g.colors.flatMap((x,i)=>x===c?[i]:[]));
  const order=p.colors.map((_,i)=>i).sort((a,b)=>candidates[a].length-candidates[b].length);
  function go(k){if(k===order.length){visit(map.slice());return}const v=order[k];for(const u of candidates[v])if(!used.has(u)){map[v]=u;let ok=true;for(const [a,b,c] of p.edges)if(map[a]>=0&&map[b]>=0&&!has(g,map[a],map[b],c)){ok=false;break}if(ok){used.add(u);go(k+1);used.delete(u)}map[v]=-1}}
  go(0);
 };
 let cases=0,seedCopies=0,fullCopies=0,correlated=0,zeroRoles=0,orbitSizes={};
 for(let typ=0;typ<3;typ++)for(const d of [false,true])for(let t=0;t<24;t++){
  let sc,se,q,anchors,qe;
  if(typ===0){sc=["R","X","X","Y","Y"];se=[[0,1,"a"],[0,2,"a"],[0,3,"b"],[0,4,"b"]];q=[0,1,1,2,2];anchors=[1,3];qe=[[0,1,"a"],[0,2,"b"]]}
  else if(typ===1){sc=["R","X","X","Y","Y"];se=[[0,1,"a"],[0,2,"a"],[1,3,"b"],[2,4,"b"]];q=[0,1,1,2,2];anchors=[1,3];qe=[[0,1,"a"],[1,2,"b"]]}
  else{sc=["R","X","Y","X"];se=[[0,1,"a"],[1,2,"b"],[3,2,"b"]];q=[0,1,2,1];anchors=[1];qe=[[0,1,"a"],[1,2,"b"]]}
  const S=graph(sc,se,d),n=sc.length;
  const fc=sc.concat(["U","V","V"]),fe=se.concat([[anchors[0],n,"p"],[n,n+1,"s"],[n,n+2,"s"]]);if(anchors.length>1)fe.push([anchors[1],n,"q"],[anchors[1],n+1,"r"],[anchors[1],n+2,"r"]);
  const F=graph(fc,fe,d);
  // Build arbitrary projected seed hosts with a guaranteed embedded seed.
  const fibers=[[0,1],[2,3,4,5],[6,7,8,9]],gc=["R","R","X","X","X","X","Y","Y","Y","Y"],ge=[];
  for(const [a,b,c] of qe)for(const u of fibers[a])for(const v of fibers[b]){
   if(typ===2&&a===0&&v===5)continue;
   if(rand(5)<3)ge.push([u,v,c])
  }
  const base=typ===2?[0,2,6,5]:[0,2,3,6,7];
  for(const [a,b,c] of se)if(!ge.some(([u,v,z])=>edgeKey(d,u,v,z)===edgeKey(d,base[a],base[b],c)))ge.push([base[a],base[b],c]);
  const G=graph(gc.slice(),ge.slice(),d);
  const orbit=new Set();embeddings(S,S,m=>orbit.add(anchors.map(a=>m[a]).join(",")));const h=orbit.size;
  if(typ===0)assert(h===4,"product orbit");if(typ===1){assert(h===2,"diagonal orbit");correlated++}if(typ===2)assert(h===1,"asymmetric orbit");
  orbitSizes[h]=(orbitSizes[h]||0)+1;
  const cl=[[],[],[]];const parent=new Map([[n,anchors[0]],[n+1,n],[n+2,n]]),func=new Map();
  for(let v=n;v<n+3;v++){
   const C=cl[v-n];for(let j=0;j<2+rand(2);j++){C.push(gc.length);gc.push(fc[v])}
   const p=parent.get(v),P=p<n?fibers[q[p]]:cl[p-n],f=new Map();for(const u of P)f.set(u,C[rand(C.length)]);func.set(v,f);
   for(const [a,b,c] of fe)if(Math.max(a,b)===v){
    const u=a===v?b:a;const U=u<n?fibers[q[u]]:cl[u-n];
    for(const x of U)for(const y of C)if(u!==p||f.get(x)===y)ge.push(a===v?[y,x,c]:[x,y,c])
   }
  }
  const H=graph(gc,ge,d),seed=new Map(),expected=new Map(),byPair=new Map();
  const rooted=new Map();
  embeddings(S,G,m=>{
   const sk=imageKey(S,m),tuple=anchors.map(a=>m[a]);seed.set(sk,m);
   const pair=sk+"#"+tuple.join(",");
   const ext=m.slice();for(let v=n;v<n+3;v++)ext[v]=func.get(v).get(ext[parent.get(v)]);
   const fk=imageKey(F,ext);
   if(byPair.has(pair))assert(byPair.get(pair)===fk,"well-defined pair");
   else {byPair.set(pair,fk);for(let i=0;i<tuple.length;i++){const k=i+":"+tuple[i];rooted.set(k,(rooted.get(k)||0)+1)}}
   if(expected.has(fk))assert(expected.get(fk).pair===pair,"inverse uniqueness");else expected.set(fk,{pair,map:ext});
  });
  const actual=new Map();embeddings(F,H,m=>actual.set(imageKey(F,m),m));
  assert(actual.size===expected.size&&[...actual.keys()].every(k=>expected.has(k)),"literal census equality");
  assert(expected.size===h*seed.size&&expected.size===byPair.size,"constant orbit");
  const degree=(copies,N)=>{const a=Array(N).fill(0);for(const m of copies)for(const v of m)a[v]++;return a};
  const ds=degree(seed.values(),G.colors.length),df=degree(actual.values(),H.colors.length);
  for(let i=0;i<ds.length;i++)assert(df[i]===h*ds[i],"old degree multiplier");
  for(let i=0;i<anchors.length;i++)assert(fibers[q[anchors[i]]].reduce((a,x)=>a+(rooted.get(i+":"+x)||0),0)===expected.size,"root incidence mass");
  for(const v of cl[0])assert(df[v]===fibers[q[anchors[0]]].filter(x=>func.get(n).get(x)===v).reduce((a,x)=>a+(rooted.get("0:"+x)||0),0),"first block weights");
  if(typ===2){assert(ds[5]>0&&(rooted.get("0:5")||0)===0,"zero rooted but positive ordinary degree");zeroRoles++}
  seedCopies+=seed.size;fullCopies+=actual.size;cases++;
 }
 return {partitions,iteratedPartitionSteps:steps,literalCases:cases,seedCopies,fullCopies,correlatedOrbitCases:correlated,positiveOrdinaryZeroRootedCases:zeroRoles,orbitSizes};
}
console.log(JSON.stringify(orbitSeedDiagnostic()));

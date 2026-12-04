"use strict";
// Exact constructive diagnostic; no numerical premise.
function subdivisionCertificate(n, edges) {
  function ok(x,m){if(!x)throw Error(m)}
  const keys=new Set(), adj=Array.from({length:n},()=>[]);
  for(const [a,b,l] of edges){ok(Number.isInteger(a)&&Number.isInteger(b)&&a>=0&&b>=0&&a<n&&b<n&&a!==b&&Number.isInteger(l)&&l>=1,"bad input");const k=[Math.min(a,b),Math.max(a,b)].join(",");ok(!keys.has(k),"original graph not simple");keys.add(k);adj[a].push([b,l%2]);adj[b].push([a,l%2]);}
  const colors=Array(n).fill(-1);
  for(let i=0;i<n;i++)if(colors[i]<0){colors[i]=0;const queue=[i];for(let q=0;q<queue.length;q++){const u=queue[q];for(const [v,p] of adj[u]){const c=colors[u]^p;if(colors[v]<0){colors[v]=c;queue.push(v)}else ok(colors[v]===c,"not bipartite");}}}
  const norm=[];
  for(const [a,b,l] of edges){if(l<=3){norm.push([a,b,l]);continue}let segs=l%2?[3,...Array((l-3)/2).fill(2)]:Array(l/2).fill(2);let u=a;for(let j=0;j<segs.length;j++){const v=j===segs.length-1?b:colors.length;if(v===colors.length)colors.push(colors[u]^(segs[j]%2));ok((colors[u]^colors[v])===segs[j]%2,"normalization parity");norm.push([u,v,segs[j]]);u=v;}}
  const N=n+edges.reduce((s,e)=>s+e[2]-1,0),m=colors.length,mate=Array(m).fill(-1);
  for(const [a,b,l] of norm)if(l===1){ok(mate[a]<0&&mate[b]<0,"length-one edges not matching");mate[a]=b;mate[b]=a}
  const groups=Array(m).fill(-1);let g=0;
  for(let i=0;i<m;i++)if(groups[i]<0){groups[i]=g;if(mate[i]>=0)groups[mate[i]]=g;g++}
  const bit=i=>1n<<BigInt(i+1), branch=i=>bit(groups[i])|BigInt(colors[i]);
  const V=new Set(),E=new Map(),addV=x=>{ok(!V.has(x),"occupied internal mask");V.add(x)},ek=(a,b)=>a<b?`${a},${b}`:`${b},${a}`;
  function edgeInto(map,a,b){if(a===b)return;const d=a^b;ok((d&(d-1n))===0n,"noncube edge");map.set(ek(a,b),[a,b]);}
  for(let i=0;i<m;i++)addV(branch(i));
  for(const [a,b,l] of norm){let seq=[branch(a)];if(l>1){ok(groups[a]!==groups[b],"nonmatching edge inside group");const x=bit(groups[a])|bit(groups[b])|BigInt(colors[a]);addV(x);seq.push(x);if(l===3){addV(x^1n);seq.push(x^1n)}}seq.push(branch(b));for(let i=1;i<seq.length;i++)edgeInto(E,seq[i-1],seq[i]);}
  ok(V.size===N,"wrong target order");ok(E.size===edges.reduce((s,e)=>s+e[2],0),"wrong target edges");
  const stages=[];let v=V,e=E;
  for(let i=0;i<g;i++){const b=bit(i),side=new Set([...v].filter(x=>(x&b)!==0n)),forest=[...e.values()].filter(([x,y])=>side.has(x)&&side.has(y));const dsu=new Map([...side].map(x=>[x,x]));const root=x=>{while(dsu.get(x)!==x)x=dsu.get(x);return x};for(const [x,y] of forest){const r=root(x),s=root(y);ok(r!==s,"cyclic projection side");dsu.set(r,s)}
    const pv=new Set([...v].map(x=>x&~b)),pe=new Map();for(const [x,y] of e.values())edgeInto(pe,x&~b,y&~b);stages.push({bit:b,side,forest,targetV:v,targetE:e,parentV:pv,parentE:pe});v=pv;e=pe;
  }
  let sv=new Set([0n,1n]),se=new Map();edgeInto(se,0n,1n);
  for(const s of stages.reverse()){for(const x of s.parentV)ok(sv.has(x),"missing parent");for(const k of s.parentE.keys())ok(se.has(k),"missing parent edge");for(const x of s.side){ok(!sv.has(x)&&sv.has(x&~s.bit),"bad copied vertex");sv.add(x);edgeInto(se,x,x&~s.bit)}for(const [x,y] of s.forest){ok(se.has(ek(x&~s.bit,y&~s.bit)),"missing forest parent edge");edgeInto(se,x,y)}for(const x of s.targetV)ok(sv.has(x),"lost target vertex");for(const k of s.targetE.keys())ok(se.has(k),"lost target edge");}
  ok(sv.size<=N-m+2*g+2,"supergraph size bound");
  return {targetVertices:N,targetEdges:E.size,groups:g,supergraphVertices:sv.size,forestLayers:g+1};
}

function cycleBarrier(k){
  function ok(x,m){if(!x)throw Error(m)}
  const A=0,B=i=>1+i,P=i=>1+k+i,T=i=>1+2*k+i,C=i=>1+3*k+i,N=4*k+1;
  const E=[],em=new Map(),adj=Array.from({length:N},()=>new Set());
  const key=(a,b)=>a<b?`${a},${b}`:`${b},${a}`;
  function add(a,b,z){const id=E.length;E.push([a,b,z]);em.set(key(a,b),id);adj[a].add(b);adj[b].add(a)}
  for(let i=0;i<k;i++){add(A,B(i),i);add(B(i),P(i),k)}
  for(let i=0;i<k;i++){const j=(i+1)%k;add(B(i),T(i),j);add(B(j),T(i),i);add(P(i),C(i),j);add(P(j),C(i),i);add(T(i),C(i),k)}
  const parent=E.map((_,i)=>i),root=i=>{while(parent[i]!==i)i=parent[i];return i},join=(i,j)=>{parent[root(i)]=root(j)};
  for(let a=0;a<N;a++)for(let c=a+1;c<N;c++){const nn=[...adj[a]].filter(b=>adj[c].has(b));for(let i=0;i<nn.length;i++)for(let j=i+1;j<nn.length;j++){const b=nn[i],d=nn[j];join(em.get(key(a,b)),em.get(key(c,d)));join(em.get(key(b,c)),em.get(key(d,a)))}}
  const cls=new Map();for(let i=0;i<E.length;i++){const r=root(i),z=E[i][2];if(cls.has(r))ok(cls.get(r)===z,"mixed classes");cls.set(r,z)}ok(cls.size===k+1,"wrong class count");
  for(let z=0;z<=k;z++){const cut=E.filter(e=>e[2]===z),used=new Set();for(const [a,b] of cut){ok(!used.has(a)&&!used.has(b),"not matching");used.add(a);used.add(b)}const side=new Set([0]),queue=[0];for(let q=0;q<queue.length;q++){const a=queue[q];for(const b of adj[a])if(E[em.get(key(a,b))][2]!==z&&!side.has(b)){side.add(b);queue.push(b)}}
    ok(side.size>0&&side.size<N,"not proper cut");for(const [a,b,t] of E)ok((side.has(a)!==side.has(b))===(t===z),"cut not exact");
    function cyclic(s){const par=new Map([...s].map(x=>[x,x])),r=x=>{while(par.get(x)!==x)x=par.get(x);return x};for(const [a,b] of E)if(s.has(a)&&s.has(b)){const x=r(a),y=r(b);if(x===y)return true;par.set(x,y)}return false}
    ok(cyclic(side)&&cyclic(new Set(Array.from({length:N},(_,i)=>i).filter(i=>!side.has(i)))),"acyclic cut side");
  }
  return {k,classes:cls.size};
}

function diagnostic(){
  let count=0,matched=0,random=0,skipped=0;
  for(let n=0;n<=4;n++){const pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);for(let m=0;m<2**pairs.length;m++)for(let c=0;c<2**n;c++){const es=pairs.filter((_,i)=>(m>>i)&1).map(([a,b])=>[a,b,2+(((c>>a)^(c>>b))&1)]);subdivisionCertificate(n,es);count++;for(let j=0;j<es.length;j++)if(es[j][2]===3){const copy=es.map((e,i)=>i===j?[e[0],e[1],1]:e);try{subdivisionCertificate(n,copy);matched++}catch(e){if(!String(e).includes("occupied internal mask"))throw e;skipped++}}}}
  let s=76471;function rand(k){s=(Math.imul(s,1664525)+1013904223)>>>0;return s%k}
  for(let t=0;t<500;t++){const n=2+rand(13),cs=Array.from({length:n},()=>rand(2)),es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand(5)<2)es.push([i,j,2+(cs[i]^cs[j])+2*rand(4)]);subdivisionCertificate(n,es);random++}
  const barriers=[];for(let k=3;k<=15;k++)barriers.push(cycleBarrier(k));
  return {exhaustiveSimple:count,matchingExtensions:matched,outsideOccupancy:skipped,randomLongSubdivisions:random,barriers};
}

if (require.main === module) console.log(JSON.stringify(diagnostic()));
module.exports={subdivisionCertificate,cycleBarrier,diagnostic};

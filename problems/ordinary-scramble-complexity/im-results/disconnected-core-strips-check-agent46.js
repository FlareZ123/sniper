"use strict";
// Agent46: exact targeted check of the disconnected-core strip lemma.
// These are post-absorption models: each end bundle meets one connected core part.
// Run with Node.js. Uses no external dependencies and performs no MSO model checking.
let seed=461133;
function rnd(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n;}
function assert(ok,msg){if(!ok)throw new Error(msg);}
function conn(mask,adj){if(!mask)return false;let seen=0,todo=mask&-mask;while(todo){const b=todo&-todo;todo^=b;if(seen&b)continue;seen|=b;const i=31-Math.clz32(b);todo|=adj[i]&mask&~seen;}return seen===mask;}
function adjacency(n,edges){const a=Array(n).fill(0);for(const [u,v] of edges){a[u]|=1<<v;a[v]|=1<<u;}return a;}
function blocks(n,edges){
 const inc=Array.from({length:n},()=>[]);edges.forEach(([u,v],i)=>{inc[u].push(i);inc[v].push(i);});
 let time=0;const d=Array(n).fill(0),lo=Array(n).fill(0),stack=[],out=[];
 function dfs(u,pe){d[u]=lo[u]=++time;for(const e of inc[u]){if(e===pe)continue;const [x,y]=edges[e],v=x===u?y:x;
  if(!d[v]){stack.push(e);dfs(v,e);lo[u]=Math.min(lo[u],lo[v]);if(lo[v]>=d[u]){const b=[];let z;do{z=stack.pop();b.push(z);}while(z!==e);out.push(b);}}
  else if(d[v]<d[u]){stack.push(e);lo[u]=Math.min(lo[u],d[v]);}
 }}for(let u=0;u<n;u++)if(!d[u])dfs(u,-1);return out;
}
function make(r,C,lengths,ends,extra){
 let n=0;const edges=[],units=[],strips=[],redges=[];function add(u,v,w){edges.push([u,v,w]);}
 for(let c=0;c<C;c++){const a=[];for(let i=0;i<r+extra[c];i++)a.push(n++);units.push(a);
  for(let i=1;i<a.length;i++)add(a[i-1],a[i],1+rnd(3));
  for(let i=0;i<a.length;i++)for(let j=i+2;j<a.length;j++)if(rnd(2))add(a[i],a[j],1+rnd(3));
 }
 const coreN=n;
 for(let z=0;z<lengths.length;z++){
  const layers=[],nodes=[];
  for(let j=0;j<lengths[z];j++){const a=[];for(let i=0;i<r;i++)a.push(n++);layers.push(a);nodes.push(units.length);units.push(a);
   for(let i=1;i<r;i++)add(a[i-1],a[i],1+rnd(3));for(let i=0;i<r;i++)for(let h=i+2;h<r;h++)if(rnd(2))add(a[i],a[h],1+rnd(3));
  }
  const [left,right]=ends[z],path=[left,...nodes,right],bundles=[];
  for(let j=0;j+1<path.length;j++){const u=path[j],v=path[j+1];bundles.push(redges.length);redges.push([u,v,z]);for(let i=0;i<r;i++)add(units[u][i],units[v][i],1);}
  strips.push({layers,nodes,bundles});
 }
 assert(n<=18,"model exceeds bit-mask limit");return {n,r,C,coreN,edges,units,redges,strips};
}
const stats={seed:461133,graphs:0,originalCuts:0,cheapCuts:0,relevantCheapBonds:0,nonpureCheapBonds:0,twoTransitionCheapCuts:0,pureBondProjections:0,skeletonCheapCuts:0,cactusBlocks:0,cycleStripChecks:0,disconnectedCoreFibers:0,maxVertices:0,status:"PASS"};
function check(g){
 const {n,r,C,coreN,edges,units,redges,strips}=g,k=2*r+1,N=1<<n,all=N-1,core=(1<<coreN)-1,adj=adjacency(n,edges),rn=units.length;
 assert(conn(all,adj),"input disconnected");stats.graphs++;stats.maxVertices=Math.max(stats.maxVertices,n);
 const sig=Array(rn).fill("");for(let s=1;s<(1<<rn)-1;s+=2){let cap=0;for(const [u,v] of redges)if(((s>>>u)^(s>>>v))&1)cap++;
  if(cap<=2){stats.skeletonCheapCuts++;for(let v=0;v<rn;v++)sig[v]+=(s>>>v)&1;}
 }
 const dict=new Map(),cls=[],members=[];for(let v=0;v<rn;v++){if(!dict.has(sig[v])){dict.set(sig[v],dict.size);members.push([]);}const q=dict.get(sig[v]);cls[v]=q;members[q].push(v);}
 for(const a of members){if(a.length>1){assert(a.every(v=>v<C),"layer in nonsingleton 3-edge class");stats.disconnectedCoreFibers++;}}
 const qedges=[],origin=[];for(let i=0;i<redges.length;i++){const [u,v,z]=redges[i];if(cls[u]!==cls[v]){qedges.push([cls[u],cls[v],z]);origin.push(i);}}
 const qn=members.length,qadj=adjacency(qn,qedges),qall=(1<<qn)-1,bl=blocks(qn,qedges);
 for(const b of bl){stats.cactusBlocks++;if(b.length===1)continue;const deg=new Map();for(const e of b)for(const v of qedges[e].slice(0,2))deg.set(v,(deg.get(v)||0)+1);
  assert(deg.size===b.length&&[...deg.values()].every(x=>x===2),"quotient is not cactus");
  for(let z=0;z<strips.length;z++){const count=b.filter(e=>qedges[e][2]===z).length;assert(count===0||count===strips[z].bundles.length,"cycle uses partial strip");stats.cycleStripChecks++;}
 }
 for(let s=1;s<all;s+=2){stats.originalCuts++;let cap=0;for(const [u,v,w] of edges){if(((s>>>u)^(s>>>v))&1)cap+=w;if(cap>=k)break;}if(cap>=k)continue;stats.cheapCuts++;
  const colors=units.map(a=>{let b=0;for(const v of a)b+=(s>>>v)&1;return b===0?0:b===a.length?1:-1;});
  const pure=colors.every(x=>x>=0);let transitions=0,mixed=0;const words=[];
  for(const z of strips){const word=z.nodes.map(v=>colors[v]);words.push(word);mixed+=word.filter(x=>x<0).length;if(word.includes(0)&&word.includes(1))transitions++;}
  assert(mixed<k,"too many mixed layers");if(transitions>=2){stats.twoTransitionCheapCuts++;assert(pure,"nonpure cut with two transitioning strips");}
  if((s&core)===0||(s&core)===core||!conn(s,adj)||!conn(all^s,adj))continue;stats.relevantCheapBonds++;
  for(const word of words){const pureword=word.filter(x=>x>=0);let changes=0;for(let i=1;i<pureword.length;i++)if(pureword[i]!==pureword[i-1])changes++;
   assert(changes<=1,"multiple pure color changes");if(!pureword.length)assert(word.length<k,"long all-mixed strip");
   let prev=-1;for(let i=0;i<word.length;i++)if(word[i]>=0){if(prev>=0&&i>prev+1)assert(word[prev]!==word[i],"mixed run between equal pure colors");prev=i;}
  }
  if(!pure){stats.nonpureCheapBonds++;assert(transitions<=1,"nonpure bond has two free coordinates");continue;}
  stats.pureBondProjections++;let qs=0;for(let q=0;q<qn;q++){const c=colors[members[q][0]];assert(members[q].every(v=>colors[v]===c),"pure cheap cut splits class");if(c)qs|=1<<q;}
  assert(conn(qs,qadj)&&conn(qall^qs,qadj),"pure bond does not project to quotient bond");
  let qc=0;for(const [u,v] of qedges)if(((qs>>>u)^(qs>>>v))&1)qc++;
  assert(qc<=2&&cap===r*qc,"pure bond capacity mismatch");
 }
}
check(make(2,2,[2,2],[[0,1],[0,1]],[0,0]));
check(make(2,2,[2,2,2],[[0,1],[0,1],[0,1]],[0,0]));
check(make(3,2,[2,2],[[0,1],[0,1]],[0,0]));
check(make(1,2,[3,3,3],[[0,1],[0,1],[0,1]],[0,0]));
for(let z=0;z<180;z++){let model;for(;;){const r=1+rnd(3),C=1+rnd(3),M=Math.max(1,C-1)+rnd(2),lens=Array.from({length:M},()=>1+rnd(3)),extra=Array.from({length:C},()=>rnd(2));const size=C*r+extra.reduce((a,b)=>a+b,0)+r*lens.reduce((a,b)=>a+b,0);if(size>17)continue;
 const ends=lens.map((_,j)=>j<C-1?[j,j+1]:[rnd(C),rnd(C)]);model=make(r,C,lens,ends,extra);break;}check(model);}
assert(stats.twoTransitionCheapCuts>0,"two-transition case not exercised");assert(stats.nonpureCheapBonds>0,"nonpure case not exercised");assert(stats.disconnectedCoreFibers>0,"disconnected class case not exercised");
console.log(JSON.stringify(stats,null,2));

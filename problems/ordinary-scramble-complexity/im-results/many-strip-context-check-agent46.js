"use strict";
/* Exact enumeration of cheap core-splitting bonds in multi-strip examples.
 * This verifies the structural one-transition conclusion, not an MSO solver.
 */
function connected(mask,adj) {
  if(!mask) return false;
  let todo=mask&-mask,seen=0;
  while(todo) {
    const bit=todo&-todo;todo^=bit;
    if(bit&seen) continue;
    seen|=bit;
    todo|=adj[31-Math.clz32(bit)]&mask&~seen;
  }
  return seen===mask;
}
function capacity(mask,edges,stop=Infinity) {
  let n=0;
  for(const [u,v,w] of edges) {
    if(((mask>>>u)^(mask>>>v))&1) n+=w;
    if(n>=stop) return n;
  }
  return n;
}
function build(a,coreEdges,r,specs) {
  const edges=coreEdges.map(e=>e.slice()),strips=[];
  let n=a;
  for(const spec of specs) {
    const layers=[];
    for(let i=0;i<spec.m;i++) {
      const row=Array.from({length:r},()=>n++);
      layers.push(row);
      for(let j=0;j<r-1;j++) edges.push([row[j],row[j+1],spec.rungWeight||1]);
    }
    for(let i=0;i<spec.m-1;i++) for(let j=0;j<r;j++)
      edges.push([layers[i][j],layers[i+1][j],1]);
    for(let j=0;j<r;j++) {
      edges.push([spec.left[j],layers[0][j],1]);
      edges.push([spec.right[j],layers[spec.m-1][j],1]);
    }
    strips.push(layers);
  }
  if(n>=30) throw Error("bit-mask bound");
  const adj=Array(n).fill(0);
  for(const [u,v] of edges) {adj[u]|=1<<v;adj[v]|=1<<u;}
  return {a,r,n,edges,adj,strips,coreEdges};
}
function transitionCount(mask,strips) {
  let total=0;
  for(const strip of strips) {
    let zero=false,one=false;
    for(const layer of strip) {
      let count=0;for(const v of layer) count+=(mask>>>v)&1;
      if(count===0) zero=true;
      if(count===layer.length) one=true;
    }
    if(zero&&one) total++;
  }
  return total;
}
function check(name,g,k,expectHypothesis) {
  const coreFull=(1<<g.a)-1,full=(1<<g.n)-1,half=1<<(g.n-1);
  let lambda=Infinity;
  for(let s=1;s<coreFull;s++) lambda=Math.min(lambda,capacity(s,g.coreEdges));
  const sufficientCoreConnectivity=k>2*g.r&&lambda>=k-2*g.r;
  let hypothesis=k>2*g.r;
  let examined=0,cheap=0,bonds=0,maxTransitions=0,witness=null;
  for(let x=0;x<half;x++) {
    const mask=(x<<1)|1;
    if(mask===full) continue;
    examined++;
    const core=mask&coreFull;
    if(core===0||core===coreFull) continue;
    const cut=capacity(mask,g.edges,k);
    if(cut>=k) continue;
    cheap++;
    if(capacity(core,g.coreEdges)<k-2*g.r) hypothesis=false;
    if(!connected(mask,g.adj)||!connected(full^mask,g.adj)) continue;
    bonds++;
    const t=transitionCount(mask,g.strips);
    if(t>maxTransitions) {maxTransitions=t;witness={mask,capacity:cut};}
    if(hypothesis&&t>1) throw Error(JSON.stringify({name,mask,k,t,cut}));
  }
  if(hypothesis!==expectHypothesis) throw Error("wrong extension-cut premise");
  if(!hypothesis&&maxTransitions<2) throw Error("missing outside-premise witness");
  return {name,k,r:g.r,coreOrder:g.a,coreConnectivity:lambda,vertices:g.n,
    strips:g.strips.length,cutsExamined:examined,cheapCoreSplitCuts:cheap,
    cheapCoreSplitBonds:bonds,maxTransitioningStrips:maxTransitions,witness,
    sufficientCoreConnectivity,theoremHypothesis:hypothesis,result:"PASS"};
}
function run() {
  const pair=(m,r)=>[{m,left:Array(r).fill(0),right:Array(r).fill(1)},
                     {m,left:Array(r).fill(0),right:Array(r).fill(1),rungWeight:2}];
  const core6=[[0,1,2],[0,2,2],[1,2,2],[3,4,2],[3,5,2],[4,5,2],[2,5,2]];
  const cases=[
    check("two long ladders",build(3,[[0,1,1],[1,2,1]],2,[{m:4,left:[0,0],right:[1,1]},{m:4,left:[1,1],right:[2,2],rungWeight:2}]),5,true),
    check("three ladder strips",build(3,[[0,1,1],[1,2,1]],2,[
      {m:2,left:[0,0],right:[1,1]},{m:2,left:[1,1],right:[2,2]},
      {m:2,left:[0,1],right:[1,2]}]),5,true),
    check("two width-three strips",build(3,[[0,1,1],[1,2,1]],3,[{m:3,left:[0,0,0],right:[1,1,1]},{m:3,left:[1,1,1],right:[2,2,2],rungWeight:2}]),7,true),
    check("six-vertex doubled core",build(6,core6,2,[
      {m:3,left:[0,0],right:[3,3]},{m:3,left:[0,1],right:[1,2],rungWeight:2}]),6,true),
    check("disconnected core certified by extension cuts",build(6,core6.filter(([u,v])=>!(u===2&&v===5)),2,[{m:2,left:[0,1],right:[3,4]},{m:2,left:[1,2],right:[4,5]},{m:2,left:[0,2],right:[3,5]}]),5,true),
    check("disconnected core outside hypothesis",build(2,[],2,pair(3,2)),5,false)
  ];
  return {claim:"core cut budget allows at most one transitioning strip",
    cases,totalCutsExamined:cases.reduce((s,x)=>s+x.cutsExamined,0),
    totalCheapCoreSplitBonds:cases.reduce((s,x)=>s+x.cheapCoreSplitBonds,0),result:"PASS"};
}
if(typeof module!=="undefined"&&require.main===module) console.log(JSON.stringify(run(),null,2));

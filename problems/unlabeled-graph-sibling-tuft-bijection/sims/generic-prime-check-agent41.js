// Agent 41: targeted checks for arbitrary, non-vertex-transitive prime labels.
const lib=require('./bounded-branch-codec-agent41.js');
const reg=require('./prime-label-registry-agent41.js');
const eng=require('./split-tree-engine-agent41.js');
const bip=require('../../unlabeled-graph-bipoint-determining-bijection/sims/bipoint-unrooted-agent41.js');
const {X,K,H,E,P,code,eq}=lib;
function matrix(n,edges) {
  const a=Array.from({length:n},()=>Array(n).fill(false));
  for(const [i,j]of edges)a[i][j]=a[j][i]=true;
  return a;
}
function verify() {
  const examples=[
    ['house',matrix(5,[[0,1],[1,2],[2,3],[3,0],[1,4],[2,4]])],
    ['gem',matrix(5,[[0,1],[1,2],[2,3],[0,4],[1,4],[2,4],[3,4]])]
  ];
  const registrations=examples.map(([name,a])=>({name,...reg.registerPrimeAdjacency(a)}));
  const info=registrations.map(x=>{
    const q=reg.primeLabel(x.label);
    return {name:x.name,label:x.label,automorphisms:q.automorphisms.length,
      vertexOrbits:new Set(q.rootedByPort.map(r=>r.label)).size};
  });
  const delta=E(X,[X]),decorations=[X,K([X,X]),H([X,X]),delta,E(X,[delta])];
  let sibling=0,bipoint=0,reroot=0;
  function check(g) {
    const h=eng.exact(g),back=eng.exact(h),a=eng.graphStats(g),b=eng.graphStats(h);
    if(!eq(back,g)||a[0]!==b[1]||a[1]!==b[0])throw Error('generic sibling map failed');
    sibling++;
    const t=eng.treeFromN(g[1]);
    for(let v=0;v<t.ns.length;v++)if(t.ns[v].type!=='X') {
      const c=eng.graphCanon(eng.treeFromN(eng.nodeAt(t,v)));
      if(!eq(c,g))throw Error('generic re-rooting failed');
      reroot++;
    }
    const p=bip.graphProperties(g);
    if(p.B) {
      const l=bip.transform(g,true),r=bip.transform(l,false),z=bip.graphProperties(l);
      if(!eq(r,g)||!z.L||p.n!==z.n)throw Error('generic B/L failed');
      bipoint++;
    }
  }
  for(const r of registrations) {
    for(let port=0;port<5;port++)for(const d of decorations) {
      const xs=Array.from({length:5},()=>X);xs[port]=d;
      check(eng.graphCanon(eng.treeFromN(eng.NP(r.label,xs))));
    }
    for(let a=0;a<5;a++)for(let b=a+1;b<5;b++) {
      const xs=Array.from({length:5},()=>X);xs[a]=delta;xs[b]=delta;
      check(eng.graphCanon(eng.treeFromN(eng.NP(r.label,xs))));
    }
    for(const s of registrations)for(const root of new Set(reg.primeLabel(s.label).rootedByPort.map(x=>x.label))) {
      const ri=reg.rootedPrimeLabel(root),p=P(root,ri.order.map(()=>X));
      const xs=Array.from({length:5},()=>X);xs[0]=p;
      check(eng.graphCanon(eng.treeFromN(eng.NP(r.label,xs))));
    }
  }
  for(const [,a]of examples) {
    const p=[4,2,0,3,1],renamed=p.map(i=>p.map(j=>a[i][j]));
    if(reg.registerPrimeAdjacency(a).label!==reg.registerPrimeAdjacency(renamed).label)
      throw Error('prime label changed under vertex renaming');
  }
  for(const n of [1,2])if(!eq(eng.exact(['G',n]),['G',n]))throw Error('small graph not fixed');
  return {status:'targeted generic-prime checks',primeLabels:info,
    siblingCases:sibling,bipointCases:bipoint,rerootChecks:reroot,
    primeRenamingChecks:2,smallGraphsFixed:[1,2],
    siblingMetrics:eng.metrics,bipointMetrics:bip.metrics};
}
module.exports={matrix,verify};
if(require.main===module)console.log(JSON.stringify(verify(),null,2));

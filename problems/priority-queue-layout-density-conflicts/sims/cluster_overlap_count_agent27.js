"use strict";
// Agent27, component-local cluster deletion for grounded-L exact coloring.
function countGroundedL(vertices, k, b = vertices.length, externalProbes = []) {
  const n = vertices.length, ids = Array.from({length:n}, (_,i)=>i);
  if (!Number.isInteger(k)||k<1||!Number.isInteger(b)||b<0) throw Error("bad parameters");
  const endpoints = new Set();
  for (const v of vertices) {
    if (!(Number.isFinite(v.l)&&Number.isFinite(v.r)&&v.l<v.r&&Number.isInteger(v.h)&&0<=v.h&&v.h<n)) throw Error("bad normalized vertex");
    if (endpoints.has(v.l)||endpoints.has(v.r)) throw Error("endpoints must be distinct");
    endpoints.add(v.l); endpoints.add(v.r);
    if (!Array.isArray(v.list)||new Set(v.list).size!==v.list.length||v.list.some(c=>!Number.isInteger(c)||c<0||c>=k)) throw Error("bad list");
  }
  for(const p of externalProbes) if(!Number.isFinite(p.p)||endpoints.has(p.p)||typeof p.weight!=="function") throw Error("probe must lie in an open endpoint gap");
  const h=i=>vertices[i].h, w=(i,c)=>BigInt(vertices[i].weights?.[c]??1);
  const O=ids.map(i=>ids.map(j=>{
    const a=vertices[i],d=vertices[j];
    return (a.l<d.l&&d.l<a.r&&a.r<d.r)||(d.l<a.l&&a.l<d.r&&d.r<a.r);
  }));
  const G=ids.map(i=>ids.map(j=>{
    const a=vertices[i],d=vertices[j];
    return (a.l<d.l&&d.l<a.r&&a.h<=d.h)||(d.l<a.l&&a.l<d.r&&d.h<=a.h);
  }));
  const stats={modulator:0,assignments:0,cliqueTables:0,originalTables:0,transitions:0,merges:0};
  const key=a=>a.join(",");
  const minvec=(a,d)=>a.map((v,i)=>Math.min(v,d[i]));
  const initial=Array(k).fill(n);
  function components(I) {
    const seen=new Set(), out=[];
    for(const i of I) if(!seen.has(i)) {
      const q=[i]; seen.add(i);
      for(let j=0;j<q.length;j++) for(const u of I) if(!seen.has(u)&&O[q[j]][u]) {seen.add(u);q.push(u);}
      out.push(q);
    }
    return out;
  }
  function forest(groups) {
    const nodes=groups.map(I=>{
      const ends=I.flatMap(i=>[vertices[i].l,vertices[i].r]).sort((a,d)=>a-d);
      return {I,ends,lo:ends[0],hi:ends.at(-1),children:[],own:[],parent:null};
    });
    function contains(a,d){return a.lo<d.lo&&d.hi<a.hi;}
    for(const a of nodes) for(const d of nodes) if(a!==d) {
      if(!(a.hi<d.lo||d.hi<a.lo||contains(a,d)||contains(d,a))) throw Error("nonlaminar overlap component spans");
      if(contains(d,a)&&(!a.parent||contains(a.parent,d))) a.parent=d;
    }
    for(const a of nodes) if(a.parent){
      if(a.parent.ends.some(e=>a.lo<e&&e<a.hi)) throw Error("child straddles parent gap");
      a.parent.children.push(a);
    }
    return {nodes,roots:nodes.filter(a=>!a.parent)};
  }
  function distribute(F, probes) {
    const out=[];
    for(const p of probes){
      let a=null;
      for(const d of F.nodes) if(d.lo<p.p&&p.p<d.hi&&(!a||a.lo<d.lo&&d.hi<a.hi)) a=d;
      if(a)a.own.push(p);else out.push(p);
    }
    return out;
  }
  function gap(a,p){
    if(!(a.lo<p&&p<a.hi)||a.ends.includes(p))throw Error("bad gap");
    return a.ends.filter(e=>e<p).length;
  }
  function modulator(I, cap) {
    let bad=null;
    for(const v of I) {
      const N=I.filter(u=>O[v][u]);
      for(let i=0;i<N.length&&!bad;i++)for(let j=i+1;j<N.length;j++)if(!O[N[i]][N[j]]){bad=[v,N[i],N[j]];break;}
      if(bad)break;
    }
    if(!bad)return [];
    if(cap===0)return null;
    for(const v of bad){const t=modulator(I.filter(u=>u!==v),cap-1);if(t!==null)return [v,...t];}
    return null;
  }
  function weightedCliqueForest(I, lists, probes) {
    const F=forest(components(I)), outside=distribute(F,probes);
    function build(a){
      for(const d of a.children)build(d);
      const V=a.I.slice().sort((i,j)=>vertices[i].l-vertices[j].l), m=V.length;
      for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)if(!O[V[i]][V[j]])throw Error("not a clique");
      const fac=Array.from({length:2*m},()=>[]), caches=fac.map(()=>new Map()), memo=new Map();
      for(const p of a.own)fac[gap(a,p.p)].push(p.weight);
      for(const d of a.children)fac[gap(a,d.lo)].push(d.solve);
      function factor(g,A){
        if(!fac[g].length)return 1n;
        const s=key(A);if(caches[g].has(s))return caches[g].get(s);
        let z=1n;for(const f of fac[g]){z*=BigInt(f(A));if(!z)break;}
        caches[g].set(s,z);return z;
      }
      function threshold(A,M,cut){return A.map((v,c)=>M[c]>cut?Math.min(v,h(V[M[c]-1])):v);}
      a.solve=A=>{
        const s=key(A);if(memo.has(s))return memo.get(s);
        stats.cliqueTables++;
        let states=new Map([[key(Array(k).fill(0)),{M:Array(k).fill(0),z:1n}]]);
        for(let i=1;i<=m&&states.size;i++){
          const v=V[i-1],next=new Map();
          for(const {M,z} of states.values())for(const c of lists[v]){
            if(h(v)>=A[c]||(M[c]&&h(V[M[c]-1])<=h(v)))continue;
            stats.transitions++;
            const T=M.slice();T[c]=i;
            const y=z*w(v,c)*factor(i,threshold(A,T,0));
            if(!y)continue;
            const t=key(T),old=next.get(t);
            if(old){old.z+=y;stats.merges++;}else next.set(t,{M:T,z:y});
          }
          states=next;
        }
        let total=0n;
        for(const {M,z} of states.values()){
          let y=z;
          for(let i=1;i<m&&y;i++)y*=factor(m+i,threshold(A,M,i));
          total+=y;
        }
        memo.set(s,total);return total;
      };
    }
    for(const a of F.roots)build(a);
    const memo=new Map();
    return A=>{
      const s=key(A);if(memo.has(s))return memo.get(s);
      let z=1n;
      for(const a of F.roots){z*=a.solve(A);if(!z)break;}
      if(z)for(const p of outside){z*=BigInt(p.weight(A));if(!z)break;}
      memo.set(s,z);return z;
    };
  }
  const F=forest(components(ids)), outside=distribute(F,externalProbes);
  function buildOriginal(a){
    for(const d of a.children)buildOriginal(d);
    let X=null;
    for(let cap=0;cap<=Math.min(b,a.I.length);cap++){X=modulator(a.I,cap);if(X!==null)break;}
    if(X===null)throw Error("component cluster-deletion number exceeds budget");
    stats.modulator=Math.max(stats.modulator,X.length);
    const S=a.I.filter(i=>!X.includes(i)), choices=[], color=Array(n).fill(-1);
    const probes=a.own.concat(a.children.map(d=>({p:d.lo,weight:d.solve})));
    function enumerate(j,z){
      if(j<X.length){
        const v=X[j];
        for(const c of vertices[v].list)if(X.slice(0,j).every(u=>color[u]!==c||!G[u][v])){
          color[v]=c;enumerate(j+1,z*w(v,c));color[v]=-1;
        }
        return;
      }
      if(!z)return;
      stats.assignments++;
      const assigned=X.map(i=>[i,color[i]]),lists=[];
      for(const i of S)lists[i]=vertices[i].list.filter(c=>assigned.every(([u,d])=>c!==d||!G[u][i]));
      if(S.some(i=>lists[i].length===0))return;
      const wrapped=probes.map(p=>{
        const mu=initial.slice();
        for(const [u,c] of assigned)if(vertices[u].l<p.p&&p.p<vertices[u].r)mu[c]=Math.min(mu[c],h(u));
        return {p:p.p,weight:A=>p.weight(minvec(A,mu))};
      });
      choices.push({assigned,z,solve:weightedCliqueForest(S,lists,wrapped)});
    }
    enumerate(0,1n);
    const memo=new Map();
    a.solve=A=>{
      const s=key(A);if(memo.has(s))return memo.get(s);
      stats.originalTables++;
      let total=0n;
      for(const t of choices)if(t.assigned.every(([u,c])=>h(u)<A[c]))total+=t.z*t.solve(A);
      memo.set(s,total);return total;
    };
  }
  for(const a of F.roots)buildOriginal(a);
  let total=1n;
  for(const a of F.roots){total*=a.solve(initial);if(!total)break;}
  if(total)for(const p of outside){total*=BigInt(p.weight(initial));if(!total)break;}
  return {count:total,stats};
}

function bruteGroundedL(V,k,probes=[]){
  const n=V.length,c=Array(n).fill(-1);
  function edge(a,b){if(a.l>b.l)[a,b]=[b,a];return a.l<b.l&&b.l<a.r&&a.h<=b.h;}
  function rec(i,z){
    if(i===n){for(const p of probes){const A=Array(k).fill(n);for(let j=0;j<n;j++)if(V[j].l<p.p&&p.p<V[j].r)A[c[j]]=Math.min(A[c[j]],V[j].h);z*=BigInt(p.weight(A));}return z;}
    let total=0n;
    for(const a of V[i].list)if(V.slice(0,i).every((v,j)=>a!==c[j]||!edge(v,V[i]))){c[i]=a;total+=rec(i+1,z*BigInt(V[i].weights?.[a]??1));}
    return total;
  }
  return rec(0,1n);
}

function diagnostics(){
  let state=2704042>>>0;
  const rand=()=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state/4294967296;};
  const pick=n=>Math.floor(rand()*n);
  function shuffle(a){for(let i=a.length-1;i>0;i--){const j=pick(i+1);[a[i],a[j]]=[a[j],a[i]];}return a;}
  let runs=0,weighted=0,probed=0,allStats={modulator:0,assignments:0,cliqueTables:0,originalTables:0,transitions:0,merges:0};
  function compare(V,k,probes=[],b=V.length){
    const a=countGroundedL(V,k,b,probes),d=bruteGroundedL(V,k,probes);
    if(a.count!==d)throw Error("count mismatch "+JSON.stringify({V,k,b,actual:String(a.count),expected:String(d)}));
    runs++;for(const s of Object.keys(allStats))allStats[s]=s==="modulator"?Math.max(allStats[s],a.stats[s]):allStats[s]+a.stats[s];
  }
  for(let t=0;t<900;t++){
    const n=pick(10),k=1+pick(4),p=shuffle(Array.from({length:2*n},(_,i)=>2*i+2));
    const V=Array.from({length:n},(_,i)=>({l:Math.min(p[2*i],p[2*i+1]),r:Math.max(p[2*i],p[2*i+1]),h:pick(n),list:Array.from({length:k},(_,c)=>c).filter(()=>rand()<.8)}));
    if(t%3===0){for(const v of V)v.weights=Array.from({length:k},()=>pick(4));weighted++;}
    const probes=t%2===0?Array.from({length:pick(5)},()=>{const p=2*pick(2*n+2)+1,a=1+pick(7),d=1+pick(5);return {p,weight:A=>(A.reduce((s,v,i)=>s+(i+a)*v,d)%4)};}):[];
    if(probes.length)probed++;
    compare(V,k,probes);
  }
  // Random cluster forests with arbitrary crossing-clique sizes and nested children.
  function diagram(depth,max,ends,cliques) {
    if(!max)return;
    const m=1+pick(Math.min(max,4)),C=Array.from({length:m},()=>({}));cliques.push(C);
    for(let i=0;i<2*m;i++){
      const v=C[i%m];ends.push([v,i<m?"l":"r"]);
      if(i<2*m-1&&depth>0&&rand()<.3&&max>m)diagram(depth-1,Math.min(max-m,3),ends,cliques);
    }
  }
  for(let t=0;t<200;t++){
    const e=[],cs=[];diagram(2,6,e,cs);if(rand()<.4)diagram(1,3,e,cs);
    const V=cs.flat(),k=3;if(V.length>12)continue;
    e.forEach(([v,s],i)=>v[s]=2*i+2);
    for(const v of V){v.h=pick(V.length);v.list=[0,1,2].filter(()=>rand()<.9);}
    const p={p:2*pick(e.length+1)+1,weight:A=>(A[0]+2*A[1]+A[2])%5};
    compare(V,k,[p],0);
  }
  // A connected, unbounded-width and unbounded-piercing family: q independent hubs,
  // q disjoint K_{s,s} crossing cliques and an induced matching on nested intervals.
  function stress(q,s,m){
    const V=[],add=(l,r,h)=>V.push({l,r,h,list:[0,1,2]});
    let off=10*q+10,H=2*q+10;
    for(let i=0;i<q;i++){
      for(let j=0;j<2*s;j++)add(off+2*j,off+4*s+2*j+1,H+(j<s?s-1-j:3*s-1-j));
      off+=10*s+10;H+=4*s+10;
    }
    for(let i=1;i<=m;i++){add(off+m-i,off+m+4*i+3,H+2*i);add(off+m+4*i,off+m+4*i+1,H+2*i+1);}
    off+=m+4*m+10;
    for(let i=0;i<q;i++)add(2*i,off+2*(q-i),q-i);
    const ranks=[...new Set(V.map(v=>v.h))].sort((a,b)=>a-b);
    V.forEach(v=>v.h=ranks.indexOf(v.h));
    const a=countGroundedL(V,3,0);
    // All hubs must share a color (the internal graph has an edge);
    // each bipartite connected module has two colorings with remaining two colors.
    const expected=3n*2n**BigInt(q+m);
    if(a.count!==expected)throw Error("stress count "+String(a.count)+" "+String(expected));
    return {n:V.length,q,s,m,count:String(a.count),stats:a.stats};
  }
  const dense=[stress(4,4,5),stress(7,7,9),stress(10,10,12)];
  return {runs,weighted,probed,allStats,dense};
}

if (typeof module !== 'undefined') { module.exports={countGroundedL,bruteGroundedL,diagnostics}; if(require.main===module) console.log(JSON.stringify(diagnostics(),null,2)); }

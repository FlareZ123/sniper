"use strict";
// Agent27, component-local height-aware nesting tracks for grounded-L exact coloring.
function countGroundedLTracks(vertices, k, deleted = [], externalProbes = [], qcap = vertices.length) {
  const n = vertices.length, ids = Array.from({length:n}, (_,i)=>i);
  if (!Number.isInteger(k)||k<1||!Number.isInteger(qcap)||qcap<0||!Array.isArray(deleted)||new Set(deleted).size!==deleted.length||deleted.some(i=>!Number.isInteger(i)||i<0||i>=n)) throw Error("bad parameters");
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
  const stats={modulator:0,assignments:0,trackTables:0,originalTables:0,transitions:0,merges:0,q:0,maxSlots:0,probes:0};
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
  // Compute an antichain partition of the bad-nesting poset separately for each color.
  function weightedTrackForest(I, lists, probes) {
    const F=forest(components(I)), outside=distribute(F,probes);
    function build(a){
      for(const d of a.children)build(d);
      const V=a.I.slice().sort((i,j)=>vertices[i].l-vertices[j].l), m=V.length;
      const tracks=Array.from({length:k},()=>new Map()), sizes=Array(k).fill(0);
      // Bad nesting is strict containment with strictly decreasing height.
      const bad=(u,v)=>vertices[u].l<vertices[v].l&&vertices[v].r<vertices[u].r&&h(u)>h(v);
      // qcap applies to the geometric poset, not just permitted-color subposets.
      const ranks=new Map();let q=0;
      for(let j=0;j<m;j++){let t=1;for(let i=0;i<j;i++)if(bad(V[i],V[j]))t=Math.max(t,ranks.get(V[i])+1);ranks.set(V[j],t);q=Math.max(q,t);}
      if(q>qcap)throw Error("residual component exceeds q cap");
      stats.q=Math.max(stats.q,q);
      for(let c=0;c<k;c++)for(let j=0;j<m;j++){
        const v=V[j];if(!lists[v].includes(c))continue;
        let t=1;for(let i=0;i<j;i++){const u=V[i];if(tracks[c].has(u)&&bad(u,v))t=Math.max(t,tracks[c].get(u)+1);}
        tracks[c].set(v,t);sizes[c]=Math.max(sizes[c],t);
      }
      const offsets=Array(k).fill(0);
      for(let c=1;c<k;c++)offsets[c]=offsets[c-1]+sizes[c-1];
      const slots=sizes.reduce((a,b)=>a+b,0);stats.maxSlots=Math.max(stats.maxSlots,slots);
      const events=V.map(v=>({p:vertices[v].l,v}));
      for(const p of a.own)events.push({p:p.p,weight:p.weight});
      for(const d of a.children)events.push({p:d.lo,weight:d.solve});
      // Probes never coincide with anchors within this component.
      events.sort((a,b)=>a.p-b.p);
      const memo=new Map();
      function activeMin(A,M,p){
        const B=A.slice();
        for(let c=0;c<k;c++)for(let t=0;t<sizes[c];t++){
          const u=M[offsets[c]+t];if(u>=0&&p<vertices[u].r)B[c]=Math.min(B[c],h(u));
        }
        return B;
      }
      a.solve=A=>{
        const s=key(A);if(memo.has(s))return memo.get(s);
        stats.trackTables++;
        const init=Array(slots).fill(-1);
        let states=new Map([[key(init),{M:init,z:1n}]]);
        for(const e of events){
          if(!states.size)break;
          if(e.weight){
            const cache=new Map();
            for(const [keyM,obj] of states){
              const B=activeMin(A,obj.M,e.p), t=key(B);
              if(!cache.has(t))cache.set(t,BigInt(e.weight(B)));
              obj.z*=cache.get(t);stats.probes++;
              if(!obj.z)states.delete(keyM);
            }
            continue;
          }
          const v=e.v,next=new Map();
          for(const {M,z} of states.values()){
            const B=activeMin(A,M,e.p);
            for(const c of lists[v]){
              if(h(v)>=B[c])continue;
              const T=M.slice();T[offsets[c]+tracks[c].get(v)-1]=v;
              const y=z*w(v,c);if(!y)continue;
              stats.transitions++;
              const t=key(T),old=next.get(t);
              if(old){old.z+=y;stats.merges++;}else next.set(t,{M:T,z:y});
            }
          }
          states=next;
        }
        let total=0n;for(const {z} of states.values())total+=z;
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
    const X=a.I.filter(i=>deleted.includes(i));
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
      choices.push({assigned,z,solve:weightedTrackForest(S,lists,wrapped)});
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
  let state=2704043>>>0;
  const rand=()=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state/4294967296;};
  const pick=n=>Math.floor(rand()*n);
  function shuffle(a){for(let i=a.length-1;i>0;i--){const j=pick(i+1);[a[i],a[j]]=[a[j],a[i]];}return a;}
  let runs=0,modulated=0,weighted=0,probed=0,allStats={modulator:0,assignments:0,trackTables:0,originalTables:0,transitions:0,merges:0,q:0,maxSlots:0,probes:0};
  function compare(V,k,probes=[],X=[]){
    const a=countGroundedLTracks(V,k,X,probes),d=bruteGroundedL(V,k,probes);
    if(a.count!==d)throw Error("count mismatch "+JSON.stringify({V,k,X,actual:String(a.count),expected:String(d)}));
    runs++;if(X.length)modulated++;if(V.some(v=>v.weights))weighted++;if(probes.length)probed++;
    for(const s of Object.keys(allStats))allStats[s]=["modulator","q","maxSlots"].includes(s)?Math.max(allStats[s],a.stats[s]):allStats[s]+a.stats[s];
  }
  for(let t=0;t<1400;t++){
    const n=pick(11),k=1+pick(4),p=shuffle(Array.from({length:2*n},(_,i)=>2*i+2));
    const V=Array.from({length:n},(_,i)=>({l:Math.min(p[2*i],p[2*i+1]),r:Math.max(p[2*i],p[2*i+1]),h:pick(n),list:Array.from({length:k},(_,c)=>c).filter(()=>rand()<.83)}));
    if(t%3===0)for(const v of V)v.weights=Array.from({length:k},()=>pick(4));
    const probes=t%2===0?Array.from({length:pick(5)},()=>{const p=2*pick(2*n+2)+1,a=1+pick(7),d=1+pick(5);return {p,weight:A=>(A.reduce((s,v,i)=>s+(i+a)*v,d)%4)};}):[];
    compare(V,k,probes,t%2?[]:V.map((_,i)=>i).filter(()=>rand()<.25));
  }
  // Direct nested-independent chains inside an overlap-connected component.
  for(let t=1;t<=5;t++){
    const V=[];
    for(let i=0;i<t;i++)V.push({l:2*i,r:4*t-2*i,h:t-i,list:[0,1,2]});
    V.push({l:-1,r:2*t-1,h:0,list:[0,1,2]});
    compare(V,3,[{p:2*t+.5,weight:A=>1+A[0]+A[2]}]);
    compare(V,3,[],[t]);
  }
  // One connected proper-overlap component, O a path of m cliques of size s.
  // Choose heights decreasing within blocks and increasing across blocks, so G
  // is the complete bipartite blow-up of each path edge, with independent blocks.
  function pathBlowup(m,s){
    const V=[];
    const step=4*s+4, width=step+2*s+1;
    for(let i=0;i<m;i++)for(let j=0;j<s;j++)V.push({l:i*step+2*j,r:i*step+2*j+width,h:i*s+s-1-j,list:[0,1,2]});
    const a=countGroundedLTracks(V,3,[],[],1);
    // Each block's used-color set is nonempty, and consecutive sets disjoint.
    let dp=Array(8).fill(0n);
    function weight(mask){
      const size=[0,1,2].filter(c=>mask&(1<<c)).length;
      return size===1?1n:size===2?2n**BigInt(s)-2n:3n**BigInt(s)-3n*2n**BigInt(s)+3n;
    }
    for(let x=1;x<8;x++)dp[x]=weight(x);
    for(let i=1;i<m;i++){
      const d=Array(8).fill(0n);
      for(let x=1;x<8;x++)for(let y=1;y<8;y++)if(!(x&y))d[y]+=dp[x]*weight(y);
      dp=d;
    }
    const expected=dp.reduce((a,b)=>a+b,0n);
    if(a.count!==expected)throw Error("path blowup mismatch");
    return {m,s,n:V.length,clusterDeletionLowerBound:Math.floor(m/3)*s,count:String(a.count),stats:a.stats};
  }
  const large=[pathBlowup(9,3),pathBlowup(18,5),pathBlowup(25,6)];
  return {runs,modulated,weighted,probed,allStats,large};
}
if (typeof module !== 'undefined') { module.exports={countGroundedLTracks,bruteGroundedL,diagnostics}; if(require.main===module) console.log(JSON.stringify(diagnostics(),null,2)); }

// Independent Agent31 check for the new C4 construction. No author code.
"use strict";
function verify() {
  const R=[1,2,3], P=[1,2,3,4], E=[0,...P], pairs=[[1,2],[1,3],[2,3]];
  const assert=(p,msg)=>{if(!p)throw new Error(msg)};
  const equal=(a,b)=>a.length===b.length && a.every((x,i)=>x===b[i]);
  const apart=(a,b)=>a!==b;
  const hit=(A,x,h)=>A.includes(x)||A.includes(h);
  const local=(g,x,hs,targets)=>{
    return R.includes(x)&&hs.every(h=>P.includes(h))&&new Set([x,...hs]).size===1+hs.length&&
      (!g.b||![x,...hs].includes(g.b))&&
      hs.every((h,i)=>h!==targets[i]&&hit(g.A[i],x,h));
  };
  function choose(g,d,t) {
    for(const x of R) if(x!==d) {
      if(g.A.length===1) {for(const h of P) if(local(g,x,[h],t)) return [x,[h]]}
      else {for(const h of P) for(const j of P) if(local(g,x,[h,j],t))return [x,[h,j]]}
    }
    return null;
  }
  let np=0, nt=0, forced=0, nz=0, nr=0;
  // Exact possible middle sets, not just sufficient incoming conditions.
  for(const b of R)for(const A of pairs)for(const t of E) {
    const g={b,A:[A]}, mid=R.filter(x=>P.some(h=>local(g,x,[h],[t])));
    const T=A.filter(c=>c!==b), exceptional=T.length===1&&T[0]===t;
    assert(equal(mid,exceptional?[t]:R.filter(c=>c!==b)),"pair middle set");
    if(exceptional)forced++;
    for(const d of E){
      const witness=choose(g,d,[t]);
      assert(!!witness===(mid.some(x=>x!==d)),"pair necessary and sufficient");
      if(!t||d!==t)assert(witness,"pair universal conservative message");
      np++;
    }
  }
  for(const A of pairs)for(const B of pairs)for(const t of E)for(const u of E) {
    const g={b:0,A:[A,B]};
    for(const d of E) {
      assert(choose(g,d,[t,u]),"triple empty message");
      nt++;
    }
  }
  // Uniform spacing: extremes give exact largest possible gaps.
  for(let n=4;n<=20000;n++){
    let a,b;
    for(const i of [2,3])for(const j of [n-3,n-2])
      if(i<=j&&(j-i)%3===0){a=i;b=j}
    assert(a!==undefined,"missing pair task");
    assert(a>=2&&a+1<=4&&b>=n-3&&b+1<=n-1,"end runs");
    for(let i=a;i+3<=b;i+=3)
      assert(i+3-(i+1)>=2&&i+4-i<=4,"internal gaps");
    nz++;
  }
  // Independent subsets: test exact degree bounds in C^2[B union H2].
  // Test all masks, including maximality-irrelevant ones, to stress the
  // geometric lemma rather than random whole-graph sampling.
  function geometry(n,cycle){
    let masks=0,k4cases=0;
    const dist=(i,j)=>{const a=Math.abs(i-j);return cycle?Math.min(a,n-a):a};
    for(let m=0;m<2**n;m++){
      if(m&(m<<1))continue;
      if(cycle&&(m&1)&&(m&(1<<(n-1))))continue;
      if(!cycle&&(m&1||m&(1<<(n-1))))continue;
      const S=[], B=[], K=[];
      for(let i=0;i<n;i++)if(m&(1<<i))S.push(i);
      for(let i=0;i<n;i++){
        if(S.includes(i))continue;
        if(S.some(j=>dist(i,j)===1))B.push(i);
        if(B.includes(i)||!cycle&&(i===0||i===n-1))K.push(i);
      }
      for(const i of K){
        const d=K.filter(j=>i!==j&&dist(i,j)<=2).length;
        assert(d<=(!cycle&&(i===0||i===n-1)?1:2),"auxiliary core degree");
      }
      // A K4 after adding a matching on the internal vertices must consist
      // of a core-distance 4-cycle and its two complementary diagonals.
      for(let a=0;a<B.length;a++)for(let b=a+1;b<B.length;b++)
        for(let c=b+1;c<B.length;c++)for(let d=c+1;d<B.length;d++){
          const V=[B[a],B[b],B[c],B[d]];
          if(!V.every(i=>V.filter(j=>i!==j&&dist(i,j)<=2).length===2))continue;
          assert(cycle,"core C4 within a path");
          assert(equal(V,B),"extra B vertices outside the core C4");
          assert(S.length<=4,"K4 repair too many initial zeros");
          const other=i=>V.find(j=>dist(i,j)>2);
          const z=S.find(i=>V.filter(j=>dist(i,j)===1).length===2);
          assert(z!==undefined,"no repair gap");
          const ab=V.filter(j=>dist(z,j)===1),seed=ab.slice();
          if(S.length===4){
            const opp=S.find(i=>dist(i,other(ab[0]))===1&&dist(i,other(ab[1]))===1);
            assert(opp!==undefined,"opposite repair gap missing");
            seed.push(opp);
          }
          assert(seed.every(i=>seed.every(j=>i===j||dist(i,j)>1)),"repair seed not independent");
          const M=[...S,...V];
          // Enumerate every maximal independent extension of the repair seed;
          // old clique cannot use a vertex whose matching mate is selected.
          for(let s=0;s<2**M.length;s++){
            const Z=M.filter((_,k)=>s&(1<<k));
            if(!seed.every(i=>Z.includes(i)))continue;
            if(!Z.every(i=>Z.every(j=>i===j||dist(i,j)>1)))continue;
            if(M.some(i=>!Z.includes(i)&&!Z.some(j=>dist(i,j)===1)))continue;
            assert(V.every(i=>Z.includes(i)||Z.includes(other(i))),"old diagonal survives repair");
            assert(S.filter(i=>!Z.includes(i)).length<=3,"four old zeros survive repair");
            nr++;
          }
          k4cases++;
        }
      masks++;
    }
    return [masks,k4cases];
  }
  let pathMasks=0,cycleMasks=0,k4cases=0;
  for(let n=2;n<=16;n++)pathMasks+=geometry(n,false)[0];
  for(let n=3;n<=16;n++){const [a,b]=geometry(n,true);cycleMasks+=a;k4cases+=b}
  // Construct independently generated arbitrary dependency components.
  // An output is either a fixed target color or a pointer to a child middle.
  // Abstract palettes deliberately ignore realizability restrictions: this
  // is a stronger stress model than random normal-form graph generation.
  let seed=0x9e3779b9;
  function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  const pick=a=>a[rand(a.length)];
  let graphCount=0,nodeCount=0,arcCount=0,cycleCount=0,maxCycle=0;
  function instance(n,k) {
    const G=Array.from({length:n},()=>{const q=rand(2)+1;return {b:q===1?pick(R):0,A:Array.from({length:q},()=>pick(pairs)),out:Array.from({length:q},()=>({fixed:pick(E)})),x:0,hs:[]};});
    // First k vertices form a directed cycle; all other arcs point forward.
    const used=Array(n).fill(false),cycleOut=Array(n).fill(-1);
    for(let i=0;i<k;i++){let p=rand(G[i].out.length);G[i].out[p]={to:(i+1)%k};cycleOut[i]=p;used[(i+1)%k]=true}
    // Forward links generate all shapes of trees and branches, but never
    // indegree>1. Keep no bounded depth in the construction.
    const available=[];
    for(let i=0;i<n;i++){
      for(let j=0;j<G[i].out.length;j++)if(G[i].out[j].to===undefined)available.push([i,j]);
      if(i>=k&&i>0&&available.length&&rand(4)!==0){
        let candidates=available.filter(([u])=>u<i);
        if(candidates.length){
          let [u,j]=pick(candidates),ix=available.findIndex(([a,b])=>a===u&&b===j);
          available.splice(ix,1);G[u].out[j]={to:i};used[i]=true;
        }
      }
    }
    const target=o=>o.to===undefined?o.fixed:msg[o.to];
    const msg=Array(n).fill(0);
    for(let i=n-1;i>=k;i--)if(G[i].A.length===1)msg[i]=target(G[i].out[0]);
    const incoming=Array(n).fill(0);
    for(let i=0;i<k;i++){
      const g=G[i],p=cycleOut[i],A=g.A[p];
      g.x=pick(A.filter(x=>x!==g.b));
    }
    for(let i=0;i<k;i++){
      const g=G[i],p=cycleOut[i],next=G[g.out[p].to].x;
      let t=g.out.map((o,j)=>j===p?next:target(o));
      let witness;
      for(const h of P)for(const j of P){
        const hs=g.A.length===1?[h]:[h,j];
        if(local(g,g.x,hs,t)){witness=hs;break}
      }
      assert(witness,"cycle completion");g.hs=witness;
      g.out.forEach((o,j)=>{if(o.to!==undefined&&o.to>=k)incoming[o.to]=g.hs[j]});
    }
    // Roots optionally have a hypothetical safe source constrained by an
    // independent second avoided color, as in the actual proof.
    for(let i=k;i<n;i++){
      const g=G[i];
      if(!used[i]){let forbidden=pick(E);incoming[i]=pick(R.filter(c=>c!==msg[i]&&c!==forbidden))}
      const t=g.out.map(target),w=choose(g,incoming[i],t);
      assert(w,"tree extension");
      [g.x,g.hs]=w;
      g.out.forEach((o,j)=>{if(o.to!==undefined)incoming[o.to]=g.hs[j]});
    }
    for(let i=0;i<n;i++){
      const g=G[i],t=g.out.map(o=>o.to===undefined?o.fixed:G[o.to].x);
      assert(local(g,g.x,g.hs,t),"global direct check");
      arcCount+=g.out.filter(o=>o.to!==undefined).length;
    }
    graphCount++;nodeCount+=n;if(k){cycleCount++;maxCycle=Math.max(maxCycle,k)}
  }
  // Many short components plus long genuine directed cycles; unlike the
  // author samples this deliberately includes cycles of length up to 10000.
  for(let i=0;i<2000;i++){const n=1+rand(100),k=rand(n+1);instance(n,k)}
  for(const k of [1,2,3,4,5,20,100,1000,10000])instance(k,k);
  return {pair_inputs:np,pair_exceptional_profiles:forced,triple_inputs:nt,spacing_lengths:nz,path_independent_masks:pathMasks,cycle_independent_masks:cycleMasks,k4_repair_cases:k4cases,maximal_repair_extensions:nr,dependency_instances:graphCount,dependency_nodes:nodeCount,dependency_arcs:arcCount,cycle_instances:cycleCount,longest_cycle:maxCycle};
}
if(typeof module!=="undefined"&&require.main===module)console.log(JSON.stringify(verify(),null,2));

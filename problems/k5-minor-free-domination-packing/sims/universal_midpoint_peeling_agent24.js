// Deterministic generated plane multigraphs, noncrossing face stars/chords, exact packing.
// Run with node universal_midpoint_peeling_agent24.js. No external dependencies.
function replay(){
  let seed=0x9e3779b9;
  const rand=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0};
  const pick=a=>a[rand()%a.length];
  const ri=n=>rand()%n;
  const assert=(x,msg)=>{if(!x)throw Error(msg)};
  const arr=n=>Array.from({length:n},(_,i)=>i);
  function plane(m,mode){
    let v=0,E=[],F=[[]];
    const edge=(u,w)=>{const i=E.length;E.push({u,v:w});return i};
    const newComp=f=>{const u=v++,w=v++,e=edge(u,w);F[f].push([[e,u,w],[e,w,u]])};
    newComp(0);
    for(let i=1;i<m;i++){
      const fi=ri(F.length),cs=F[fi];
      if(mode!==0 && (ri(100)<(mode===1?22:9))){
        newComp(fi);continue;
      }
      const bi=ri(cs.length),C=cs[bi],n=C.length;
      const j=ri(n),u=C[j][1];
      if(ri(100)<(mode===0?20:37)){
        const w=v++,e=edge(u,w);C.splice(j,0,[e,u,w],[e,w,u]);continue;
      }
      const js=arr(n).filter(k=>C[k][1]!==u);
      if(!js.length){const w=v++,e=edge(u,w);C.splice(j,0,[e,u,w],[e,w,u]);continue}
      const k=pick(js),lo=Math.min(j,k),hi=Math.max(j,k);
      const a=C[lo][1],b=C[hi][1],e=edge(a,b);
      const A=C.slice(lo,hi).concat([[e,b,a]]),B=C.slice(hi).concat(C.slice(0,lo),[[e,a,b]]);
      const old=cs.filter((_,k)=>k!==bi);const fc=[A],gc=[B];
      for(const q of old)(ri(2)?fc:gc).push(q);
      F[fi]=fc;F.push(gc);
    }
    assert(E.length===m,"edge count");
    return {v,E,F};
  }
  function components(E,active){
    const adj=new Map();
    for(const i of active){const {u,v}=E[i];if(!adj.has(u))adj.set(u,[]);if(!adj.has(v))adj.set(v,[]);
      adj.get(u).push([v,i]);adj.get(v).push([u,i])}
    const seen=new Set(),out=[];
    for(const root of adj.keys())if(!seen.has(root)){
      const Q=[root],ed=new Set(),tree=[];seen.add(root);
      for(let j=0;j<Q.length;j++)for(const [w,e] of adj.get(Q[j])){
        ed.add(e);if(!seen.has(w)){seen.add(w);Q.push(w);tree.push([e,w])}
      }
      out.push({V:Q,edges:[...ed],tree,isTree:ed.size===Q.length-1});
    }
    return out;
  }
  function build(H,g){
    const {v,E,F}=H,G=arr(v+3*E.length).map(()=>new Set());
    const add=(a,b)=>{G[a].add(b);G[b].add(a)};
    const dist=(a,b,cap=Infinity)=>{
      const Q=[a],D=new Map([[a,0]]);
      for(let i=0;i<Q.length;i++){
        const w=Q[i],d=D.get(w);if(w===b)return d;if(d===cap)continue;
        for(const z of G[w])if(!D.has(z)){D.set(z,d+1);Q.push(z)}
      }return Infinity;
    };
    for(let i=0;i<E.length;i++){
      const e=E[i],a=v+3*i,p=a+1,b=a+2;Object.assign(e,{a,p,b});
      add(e.u,a);add(a,p);add(p,b);add(b,e.v)
    }
    const position=C=>C.flatMap(([e,u])=>[u,E[e].p]);
    const comps=components(E,arr(E.length));const compV=new Map(),compP=new Map();
    comps.forEach((c,i)=>{for(const u of c.V)compV.set(u,i);for(const j of c.edges)compP.set(E[j].p,i)});
    const mixedCorners=new Map();let mixed=0,cross=0,stars=0,maxRank=0;
    function putMixed(a,b,corner){
      if(G[a].has(b)||dist(a,b,g-2)<g-1)return false;
      add(a,b);mixed++;if(compV.get(a)!==compP.get(b))cross++;
      if(!mixedCorners.has(a))mixedCorners.set(a,new Set());mixedCorners.get(a).add(corner);return true
    }
    function putStar(M){
      if(M.length<2||new Set(M).size!==M.length)return false;
      for(let i=0;i<M.length;i++)for(let j=i+1;j<M.length;j++)if(dist(M[i],M[j],g-3)<g-2)return false;
      const c=G.length;G.push(new Set());for(const p of M)add(c,p);
      stars++;maxRank=Math.max(maxRank,M.length);return true
    }
    const crosses=([a,b],[c,d])=>{
      if(a===c||a===d||b===c||b===d)return false;
      const l=Math.min(a,b),h=Math.max(a,b);return (l<c&&c<h)!==(l<d&&d<h)
    };
    for(let fi=0;fi<F.length;fi++){
      const ps=F[fi].map(position);
      if(ps.length>1){
        // One arbitrary cross-boundary embedded star or mixed chord in a holed face.
        if(ri(2)){
          const M=ps.map(P=>P[2*ri(P.length/2)+1]);putStar(M)
        }else{
          const i=ri(ps.length),j=(i+1+ri(ps.length-1))%ps.length;
          const P=ps[i],Q=ps[j],a=2*ri(P.length/2),b=2*ri(Q.length/2)+1;
          putMixed(P[a],Q[b],fi+":"+i+":"+a)
        }
        continue;
      }
      const P=ps[0],n=P.length,used=[];
      for(let trial=0;trial<Math.min(50,n*2);trial++){
        if(ri(2)){
          const a=2*ri(n/2),b=2*ri(n/2)+1,ch=[a,b];
          if(used.some(x=>crosses(x,ch)))continue;
          if(putMixed(P[a],P[b],fi+":0:"+a))used.push(ch)
        }else{
          const count=2+ri(Math.max(1,Math.min(9,n/2)-1));
          const I=[...new Set(arr(count).map(()=>2*ri(n/2)+1))];
          const chords=[];for(let i=0;i<I.length;i++)for(let j=i+1;j<I.length;j++)chords.push([I[i],I[j]]);
          if(chords.some(c=>used.some(x=>crosses(c,x))))continue;
          if(putStar(I.map(i=>P[i])))used.push(...chords)
        }
      }
    }
    // Compute exact distance<=2 conflicts in the full graph.
    const marks=arr(3*E.length).map(i=>v+i),conf=new Map();
    for(const p of marks){const S=new Set(G[p]);for(const x of G[p])for(const y of G[x])S.add(y);S.delete(p);conf.set(p,S)}
    return {H,G,conf,stats:{mixed,cross,stars,maxRank,multi:[...mixedCorners.values()].filter(s=>s.size>1).length,
      holes:F.filter(f=>f.length>1).length,trees:comps.filter(c=>c.isTree).length}};
  }
  function pack(A){
    const {H:{E},conf}=A,active=new Set(arr(E.length)),selected=[],W=new Set();let L=0,T=0,forced=0,steps=0;
    const compatible=(p,q)=>!conf.get(p).has(q);
    const add=p=>{assert(selected.every(q=>compatible(p,q)),"incompatible selected");selected.push(p)};
    const end=(i,u)=>E[i].u===u?E[i].a:E[i].b;
    function match(es){
      const owner=new Map();
      function aug(i,seen){
        const {u,v}=E[i];for(const z of [u,v])if(!seen.has(z)){seen.add(z);
          if(!owner.has(z)||aug(owner.get(z),seen)){owner.set(z,i);return true}}
        return false
      }
      for(const i of es)aug(i,new Set());return [...owner].map(([u,i])=>end(i,u))
    }
    while(active.size){
      steps++;const comps=components(E,active);
      for(const C of comps)if(C.isTree){
        for(const [i,u] of C.tree){add(end(i,u));W.add(u)}
        T+=C.edges.length;for(const i of C.edges)active.delete(i)
      }
      if(!active.size)break;
      const C=components(E,active),V=C.reduce((s,c)=>s+c.V.length,0);
      assert(C.every(c=>!c.isTree),"tree remained");
      assert(C.every(c=>c.V.every(u=>!W.has(u))),"used center remains");
      const candidates=[...active].filter(i=>{
        const p=E[i].p;if(!selected.every(q=>compatible(p,q)))return false;
        return [...active].every(j=>j===i||[E[j].a,E[j].p,E[j].b].every(q=>compatible(p,q)))
      });
      const predicted=Math.max(0,active.size-2*V+4-T);
      assert(candidates.length>=predicted,"safe midpoint count "+JSON.stringify({m:E.length,remaining:active.size,V,T,candidates:candidates.length,predicted}));
      if(!candidates.length){
        const P=match([...active]);assert(P.length===V,"cyclic endpoint matching");
        for(const p of P)add(p);
        assert(2*selected.length>=E.length+L+4,"terminal bound");forced++;break
      }
      const i=pick(candidates);add(E[i].p);active.delete(i);L++;
    }
    const m=E.length;assert(2*selected.length>=Math.min(2*m,m+4),"theorem bound");
    return {rho:selected.length,L,T,steps,forced};
  }
  function exact(A,lower){
    const {H:{E},conf}=A,chosen=[];let best=lower;
    function rec(i){
      if(chosen.length+E.length-i<=best)return;
      if(i===E.length){best=Math.max(best,chosen.length);return}
      for(const p of [E[i].a,E[i].p,E[i].b])if(chosen.every(q=>!conf.get(p).has(q))){
        chosen.push(p);rec(i+1);chosen.pop();if(best===E.length)return
      }
      rec(i+1)
    }rec(0);return best
  }
  let models=0,small=0,mixed=0,multi=0,cross=0,holes=0,stars=0,rank=0,peels=0,trees=0,terminatedCyclic=0,strict=0,withPeel=0,exactMinSlack=Infinity;
  for(let t=0;t<6000;t++){
    const m=1+ri(t<1800?12:35),g=7+ri(2),H=plane(m,t%3),A=build(H,g),P=pack(A),s=A.stats;
    models++;mixed+=s.mixed;multi+=s.multi;cross+=s.cross;holes+=s.holes;stars+=s.stars;rank=Math.max(rank,s.maxRank);
    peels+=P.L;trees+=s.trees;terminatedCyclic+=P.forced;withPeel+=P.L>0;
    if(m<=12){small++;const R=exact(A,P.rho);assert(R>=P.rho,"exact lower");exactMinSlack=Math.min(exactMinSlack,2*R-Math.min(2*m,m+4));strict+=R>P.rho}
  }
  return {models,small,mixed,multi,cross,holes,stars,rank,peels,withPeel,trees,terminatedCyclic,strict,exactMinSlack,status:"PASS"};
}
if(typeof module!=="undefined"&&module.exports){module.exports={replay};if(require.main===module)console.log(replay())}

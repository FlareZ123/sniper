// Agent90 full weighted rooted-tree normalization, literal subset and multiplicity regression.
// This enumerates small instances only as an independent oracle for the FPT proof.
function runFullWeightedNormalizationRegression(){
  "use strict";
  let seed=0x38f2c65d;
  const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
  const check=(b,m)=>{if(!b)throw Error(m)};
  const range=(n)=>Array.from({length:n},(_,i)=>i);
  const stats={graphs:0,treeCases:0,cyclicCases:0,positiveCountCases:0,zeroCostCases:0,bruteSubsets:0,normalizedConfigs:0,literalConfigs:0,isolatedRoots:0,isolatedNonmandatory:0,unsafeCaps:0,protectedChecks:0,compressionChecks:0,droppedProjections:0,rootModeWitnesses:0,legModeWitnesses:0,nonshortestCapWitnesses:0,multipleOptima:0,infeasible:0,zeroOptima:0};
  const empty=()=>({cost:0n,count:1n,marks:[]});
  function add(a,b){if(!a||!b)return null;return {cost:a.cost+b.cost,count:a.count*b.count,marks:a.marks.concat(b.marks)}}
  function choose(a,b){if(!a)return b;if(!b)return a;if(a.cost<b.cost)return a;if(b.cost<a.cost)return b;return {...a,count:a.count+b.count}}
  function addEdge(G,u,v){check(u!==v&&!G[u].includes(v),"not simple");G[u].push(v);G[v].push(u)}
  function fresh(G,u){const v=G.length;G.push([]);addEdge(G,u,v);return v}
  function appendPath(G,u,L){for(let i=0;i<L;i++)u=fresh(G,u);return u}
  function cycle(n){const G=range(n).map(()=>[]);for(let i=0;i<n;i++)addEdge(G,i,(i+1)%n);return G}
  function bfs(G,s){const d=G.map(()=>-1),Q=[s];d[s]=0;for(let i=0;i<Q.length;i++)for(const v of G[Q[i]])if(d[v]<0){d[v]=d[Q[i]]+1;Q.push(v)}check(Q.length===G.length,"disconnected");return d}
  function edges(G){return G.flatMap((N,u)=>N.filter(v=>u<v).map(v=>[u,v]))}
  function queryVectors(G,D,mode){return mode==="vertex"?range(G.length).map(v=>D.map(d=>d[v])):edges(G).map(([u,v])=>D.map(d=>Math.min(d[u],d[v])))}
  function literal(V,S){const seen=new Set();for(const q of V){const k=S.map(s=>q[s]).join(",");if(seen.has(k))return false;seen.add(k)}return true}
  function brute(G,V,W,allowed){
    const A=range(G.length).filter(i=>allowed[i]);check(A.length<=20,"brute instance too big");
    const masks=new Set();
    for(let i=0;i<V.length;i++)for(let j=i+1;j<V.length;j++){
      let m=0;for(let k=0;k<A.length;k++)if(V[i][A[k]]!==V[j][A[k]])m|=1<<k;
      if(!m)return null;masks.add(m);
    }
    const R=[...masks].sort((a,b)=>a.toString(2).replace(/0/g,"").length-b.toString(2).replace(/0/g,"").length);
    const N=1<<A.length,cs=new Uint32Array(N);let best=Infinity,count=0n,marks=[];
    for(let m=0;m<N;m++){
      if(m){const bit=m&-m,k=31-Math.clz32(bit);cs[m]=cs[m^bit]+W[A[k]]}
      if(cs[m]>best)continue;
      if(R.every(r=>(m&r)!==0)){
        if(cs[m]<best){best=cs[m];count=0n;marks=A.filter((_,k)=>m&(1<<k))}
        count++;
      }
    }
    stats.bruteSubsets+=N;
    return best===Infinity?null:{cost:BigInt(best),count,marks};
  }
  function cheapestLeg(vertices,W,allowed){
    let ans=null;for(const v of vertices)if(allowed[v])ans=choose(ans,{cost:BigInt(W[v]),count:1n,marks:[v]});
    return ans;
  }
  function family(legs,omit,W,allowed){
    let ans=empty();for(let i=0;i<legs.length;i++)if(i!==omit)ans=add(ans,cheapestLeg(legs[i],W,allowed));return ans;
  }
  function cheapestFamily(legs,W,allowed){
    if(legs.length<=1)return empty();
    let ans=null;for(let i=0;i<legs.length;i++)ans=choose(ans,family(legs,i,W,allowed));return ans;
  }
  function core(G){
    const live=G.map(()=>true),d=G.map(a=>a.length),Q=range(G.length).filter(v=>d[v]<2);
    for(let i=0;i<Q.length;i++){
      const v=Q[i];if(!live[v])continue;live[v]=false;
      for(const u of G[v])if(live[u]&&--d[u]===1)Q.push(u);
    }
    return range(G.length).filter(v=>live[v]);
  }
  function localModel(G,C,W,allowed){
    const S=new Set(C),M=new Map();
    for(const v of C){
      const ch=new Map(),vertices=[];
      function visit(u,p){vertices.push(u);const a=G[u].filter(w=>w!==p&&(!S.has(w)));ch.set(u,a);for(const w of a)visit(w,u)}
      visit(v,-1);
      function leg(u){
        const a=[u];while(ch.get(u).length===1){u=ch.get(u)[0];a.push(u)}
        return ch.get(u).length===0?a:null;
      }
      const F=new Map(vertices.map(w=>[w,ch.get(w).map(leg).filter(Boolean)]));
      const A=vertices.some(w=>F.get(w).length>=2);
      let base=empty();for(const w of vertices)if(w!==v)base=add(base,cheapestFamily(F.get(w),W,allowed));
      if(!base)return null;
      const rootLegs=F.get(v),opts=[];
      if(A){
        const by=new Map();
        for(let i=-1;i<rootLegs.length;i++){
          const cap=i<0?0:rootLegs[i].length,ans=family(rootLegs,i,W,allowed);
          if(ans)by.set(cap,choose(by.get(cap)||null,ans));
        }
        for(const [cap,x] of by)opts.push({...add(base,x),cap,project:true,mode:"mandatory"});
        if(!opts.length)return null;
        M.set(v,{A,opts,h:0,shortest:rootLegs.length?Math.min(...rootLegs.map(l=>l.length)):0,vertices});
      }else{
        check(rootLegs.length<=1&&vertices.length===(rootLegs[0]?.length||0)+1,"unbranched path structure");
        const h=rootLegs[0]?.length||0;
        opts.push({...empty(),cap:h,project:false,mode:"inactive"});
        if(allowed[v])opts.push({cost:BigInt(W[v]),count:1n,marks:[v],cap:h,project:true,mode:"root"});
        if(h>0){const x=cheapestLeg(rootLegs[0],W,allowed);if(x)opts.push({...x,cap:0,project:true,mode:"leg"});}
        M.set(v,{A,opts,h,shortest:h,vertices});
      }
    }
    return M;
  }
  function geometry(G,C,D,A){
    const S=new Set(C),E=edges(G).filter(([u,v])=>S.has(u)&&S.has(v));
    const Q=C.map(v=>({id:"v"+v,v,geo:s=>2*D[s][v],base:s=>D[s][v],kind:"v"}))
      .concat(E.map(([u,v])=>({id:"e"+u+":"+v,u,v,geo:s=>2*Math.min(D[s][u],D[s][v])+1,base:s=>Math.min(D[s][u],D[s][v]),kind:"e"})));
    const I=new Set();
    if(A.length){
      const m=new Map();for(const q of Q){
        const k=A.map(s=>q.geo(s)-q.geo(A[0])).join(",");
        if(!m.has(k))m.set(k,[]);m.get(k).push(q.id);
      }
      for(const a of m.values())if(a.length===1)I.add(a[0]);
    }
    const B=C.filter(v=>G[v].filter(w=>S.has(w)).length!==2);if(!B.length)B.push(C[0]);
    const bs=new Set(B),seen=new Set(),T=[];
    const ek=(u,v)=>u<v?u+":"+v:v+":"+u;
    for(const u of B)for(const v of G[u])if(S.has(v)&&!seen.has(ek(u,v))){
      const path=[u,v];seen.add(ek(u,v));let p=u,w=v;
      while(!bs.has(w)){
        const q=G[w].find(x=>S.has(x)&&x!==p);check(q!==undefined&&!seen.has(ek(w,q)),"bad core thread");
        path.push(q);seen.add(ek(w,q));p=w;w=q;
      }
      T.push(path);
    }
    check(seen.size===E.length,"kernel threads missed edges");
    const halves=T.flatMap(path=>[0,1].map(side=>({path,side,positions:range(path.length).filter(i=>i>0&&i<path.length-1&&(2*i<=path.length-1?0:1)===side)})));
    return {Q,I,B,T,halves,rank:E.length-C.length+1};
  }
  function compress(P,geo){
    const S=new Set(P),R=new Set(geo.B.filter(v=>S.has(v)));
    for(const H of geo.halves){
      const a=H.positions.filter(i=>S.has(H.path[i]));
      for(const i of a.length<=3?a:[a[0],a[1],a[a.length-1]])R.add(H.path[i]);
    }
    return R;
  }
  function exposure(geo,choices,P,mode,skip=false){
    if(P.length<2)return false;
    const seen=new Set();
    for(const q of geo.Q){
      if(mode==="vertex"&&q.kind==="e")continue;
      if(skip&&geo.I.has(q.id))continue;
      const cap=q.kind==="e"?0:choices.get(q.v).cap-(mode==="edge"?1:0);
      for(let d=0;d<=cap;d++){
        const key=P.map(s=>q.base(s)+d).join(",");
        if(seen.has(key))return false;seen.add(key);
      }
    }
    return true;
  }
  function cyclic(G,C,D,V,W,allowed,mode){
    const M=localModel(G,C,W,allowed);if(!M)return null;
    const A=C.filter(v=>M.get(v).A),geo=geometry(G,C,D,A),S=new Set(A);
    const unsafe=A.filter(v=>!geo.I.has("v"+v));
    check(unsafe.length<=14*geo.rank,"unsafe compulsory root bound");
    stats.unsafeCaps+=unsafe.length;stats.isolatedRoots+=geo.I.size;
    stats.isolatedNonmandatory+=C.filter(v=>!S.has(v)&&geo.I.has("v"+v)).length;
    for(const H of geo.halves){
      const a=H.positions.filter(i=>S.has(H.path[i]));
      if(a.length>=3){
        const l=a[0],h=a[a.length-1];
        for(let i=l+1;i<h;i++){check(geo.I.has("v"+H.path[i]),"protected interior vertex");stats.protectedChecks++}
        for(let i=l;i<h;i++){
          const u=H.path[i],v=H.path[i+1],id="e"+Math.min(u,v)+":"+Math.max(u,v);
          check(geo.I.has(id),"protected midpoint");stats.protectedChecks++;
        }
      }
    }
    const options=C.map(v=>M.get(v).opts),selected=new Map();let best=null,reduced=null;
    function rec(i,ans){
      if(i<C.length){const v=C[i];for(const o of options[i]){selected.set(v,o);rec(i+1,add(ans,o))}return}
      stats.normalizedConfigs++;
      const P=C.filter(v=>selected.get(v).project),want=exposure(geo,selected,P,mode,false),got=exposure(geo,selected,P,mode,true);
      check(want===got,"isolated-root deletion changed exposure");
      check(want===literal(V,ans.marks),"normalized exposure vs literal marks");stats.literalConfigs++;
      if(!want)return;
      best=choose(best,ans);
      const localMin=C.every(v=>!M.get(v).A||!geo.I.has("v"+v)||selected.get(v).cost===M.get(v).opts.reduce((m,o)=>m===null||o.cost<m?o.cost:m,null));
      if(localMin)reduced=choose(reduced,ans);
      const R=compress(P,geo),U=P.filter(v=>!S.has(v)),removed=U.filter(v=>!R.has(v));
      check(U.filter(v=>R.has(v)).length<=20*geo.rank,"compressed optional bound");
      if(removed.length){
        const C2=new Map(selected);for(const v of removed)C2.set(v,M.get(v).opts.find(o=>o.mode==="inactive"));
        const P2=C.filter(v=>C2.get(v).project),marks=C.flatMap(v=>C2.get(v).marks);
        check(exposure(geo,C2,P2,mode,false)&&literal(V,marks),"restored cap after compression");
        stats.droppedProjections+=removed.length;
      }
      stats.compressionChecks++;
    }
    rec(0,empty());
    check((best===null)===(reduced===null)&&(!best||best.cost===reduced.cost&&best.count===reduced.count),"independent isolated cap optimization changed optimum/count");
    if(best){
      const marks=new Set(best.marks);
      for(const v of C){
        const o=M.get(v).opts.find(x=>x.marks.length===x.marks.filter(w=>marks.has(w)).length&&M.get(v).vertices.filter(w=>marks.has(w)).length===x.marks.length);
        if(o?.mode==="root")stats.rootModeWitnesses++;
        if(o?.mode==="leg")stats.legModeWitnesses++;
        if(o?.mode==="mandatory"&&o.cap>M.get(v).shortest)stats.nonshortestCapWitnesses++;
      }
    }
    return best;
  }
  function tree(G,V,W,allowed,mode){
    const B=range(G.length).filter(v=>G[v].length>=3);
    if(!B.length){
      if(mode==="vertex"&&G.length<=1||mode==="edge"&&G.length<=2)return empty();
      let ans=null;
      for(const v of range(G.length))if(G[v].length===1&&allowed[v])ans=choose(ans,{cost:BigInt(W[v]),count:1n,marks:[v]});
      for(let i=0;i<G.length;i++)for(let j=i+1;j<G.length;j++)if(allowed[i]&&allowed[j])
        ans=choose(ans,{cost:BigInt(W[i]+W[j]),count:1n,marks:[i,j]});
      return ans;
    }
    let ans=empty();
    for(const v of B){
      const legs=[];
      for(let u of G[v]){
        const path=[u];let p=v;
        while(G[u].length===2){const w=G[u].find(x=>x!==p);path.push(w);p=u;u=w}
        if(G[u].length===1)legs.push(path);
      }
      ans=add(ans,cheapestFamily(legs,W,allowed));
    }
    if(ans)check(literal(V,ans.marks),"weighted tree witness");
    return ans;
  }
  function test(G,W,allowed,doBrute=true){
    stats.graphs++;const D=range(G.length).map(s=>bfs(G,s)),C=core(G),positive=W.every(x=>x>0);
    for(const mode of ["vertex","edge"]){
      const V=queryVectors(G,D,mode),want=doBrute?brute(G,V,W,allowed):null;
      const got=C.length?cyclic(G,C,D,V,W,allowed,mode):tree(G,V,W,allowed,mode);
      if(C.length)stats.cyclicCases++;else stats.treeCases++;
      if(doBrute){
        check((want===null)===(got===null)&&(!want||want.cost===got.cost),`weighted optimum mismatch ${mode} G=${JSON.stringify(G)} W=${W} allow=${allowed} want=${want?.cost} got=${got?.cost}`);
        if(positive){check(!want||want.count===got.count,`positive optimum count mismatch ${mode}: ${want?.count} vs ${got?.count}`);stats.positiveCountCases++}else stats.zeroCostCases++;
      }
      if(got){
        check(literal(V,got.marks)&&got.marks.every(v=>allowed[v])&&got.marks.reduce((z,v)=>z+BigInt(W[v]),0n)===got.cost,"actual weighted witness");
        if(got.count>1n)stats.multipleOptima++;if(got.cost===0n)stats.zeroOptima++;
      }else stats.infeasible++;
    }
  }
  // Weighted nonpath trees, paths, singleton, and arbitrary whitelists.
  for(let t=0;t<72;t++){
    const n=1+rand(11),G=[[]];
    for(let v=1;v<n;v++)fresh(G,t%4===0?v-1:rand(v));
    const W=range(n).map(()=>t%3===0?rand(6):1+rand(5)),A=range(n).map(()=>t%5!==0||rand(4)!==0);
    test(G,W,A);
  }
  // Cycles/chorded cores with genuinely arbitrary rooted attachments.
  for(let t=0;t<105;t++){
    const n=3+rand(5),G=cycle(n);
    if(n>=4&&t%4===0)addEdge(G,0,2);
    const roots=range(n);
    for(let j=0,m=1+rand(7);j<m;j++){
      const v=fresh(G,roots[rand(roots.length)]);roots.push(v);
    }
    const W=range(G.length).map(()=>t%4===0?rand(6):1+rand(7)),A=range(G.length).map(()=>t%6!==0||rand(5)!==0);
    test(G,W,A);
  }
  // Three equal-length terminal legs, nested branch, and a non-shortest cheap cap.
  for(let t=0;t<8;t++){
    const G=cycle(4+t%2);appendPath(G,0,1);appendPath(G,0,2);appendPath(G,0,3);
    if(t%2===0){const w=fresh(G,2);fresh(G,w);fresh(G,w)}
    const W=range(G.length).map(v=>t<3?1:1+rand(8));test(G,W,G.map(()=>true));
  }
  const G=cycle(12);test(G,G.map(()=>1),G.map(()=>true));
  // Three compulsory projections on one geodesic half protect an unbranched
  // long root between them, including all interior midpoint roots.
  const H=cycle(12);for(const v of [1,3,5]){fresh(H,v);fresh(H,v)}appendPath(H,2,5);
  test(H,H.map((_,v)=>1+v%5),H.map(()=>true),false);
  check(stats.positiveCountCases>0&&stats.zeroCostCases>0&&stats.infeasible>0&&stats.protectedChecks>0&&stats.droppedProjections>0&&stats.nonshortestCapWitnesses>0&&stats.rootModeWitnesses>0&&stats.legModeWitnesses>0,"insufficient weighted model coverage");
  return stats;
}
console.log(JSON.stringify(runFullWeightedNormalizationRegression(),null,2));

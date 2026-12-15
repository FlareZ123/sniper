// Exact end-to-end parameterized weighted metric dimension solver.
// The production search enumerates type/mode/parity guesses and realizable sign cells,
// not Cartesian products of landmark coordinates. The proof is shadow-cover-agent90.md.
// Integer/rational costs use BigInt scaling; positive allowed costs give exact counts.
"use strict";
const {solveMonotoneWeighted}=require('./monotone_weighted_multiplicity_agent90.js');
function solveMetricShadow(input){
  const check=(b,m)=>{if(!b)throw Error(m)};
  const range=(a,b)=>Array.from({length:Math.max(0,b-a+1)},(_,i)=>a+i);
  const ints=n=>range(0,n-1),uniq=a=>[...new Set(a)];
  const stats={rank:0,coreVertices:0,mandatoryRoots:0,capVariables:0,isolatedRoots:0,
    guesses:0,prunedGuesses:0,referenceCases:0,feasibleCells:0,signCells:0,prefixNodes:0,
    scenarios:0,localPoints:0,capScenarios:0,bothCapScenarios:0,capLocalPoints:0,
    rootModePoints:0,legModePoints:0,isolatedSkipped:0,bothExceptional:0,variableDeltaPoints:0,
    sparseScenarios:0,hyperedges:0,matchingTriples:0,rootTokens:0,midpointTokens:0,gapTokens:0,
    nonzeroOutsideGaps:0,zeroCoverCases:0,maxCoverSize:0,cspStates:0,cspMerges:0};
  function bfs(adj,s){
    const d=Array(adj.length).fill(-1),q=[s];d[s]=0;
    for(let i=0;i<q.length;i++)for(const v of adj[q[i]])if(d[v]<0){d[v]=d[q[i]]+1;q.push(v)}
    check(q.length===adj.length,"disconnected graph");return d;
  }
  function addEdge(adj,u,v){check(u!==v&&!adj[u].includes(v),"not a simple graph");adj[u].push(v);adj[v].push(u)}
  function makeCore(b,specs){
    const adj=Array.from({length:b},()=>[]),threads=[];
    for(const [a,d,k] of specs){
      const path=[a];for(let j=1;j<k;j++){path.push(adj.length);adj.push([])}path.push(d);
      for(let j=0;j<k;j++)addEdge(adj,path[j],path[j+1]);
      threads.push({a,b:d,k,path});
    }
    const n=adj.length,D=adj.map((_,s)=>bfs(adj,s)),types=[];
    for(let v=0;v<b;v++)types.push({id:types.length,kind:"v",thread:-1,branch:v,lo:0,hi:0});
    for(let t=0;t<threads.length;t++){
      const K=threads[t].k;
      if(K>=2)types.push({id:types.length,kind:"v",thread:t,lo:1,hi:K-1});
      types.push({id:types.length,kind:"e",thread:t,lo:0,hi:K-1});
    }
    return {b,threads,n,adj,D,types};
  }
  const vroot=(C,T,x)=>T.kind==="v"?(T.thread<0?T.branch:C.threads[T.thread].path[x]):-1;
  function rootId(C,T,x){return T.kind==="v"?"v"+vroot(C,T,x):"e"+T.thread+":"+x}
  function dist(C,T,x,s){
    if(T.kind==="v")return C.D[s][vroot(C,T,x)];
    const p=C.threads[T.thread].path;return Math.min(C.D[s][p[x]],C.D[s][p[x+1]]);
  }
  function markPos(C,M,w){return C.threads[M.thread].path[2*w+M.r]}
  function queryTypes(C,mode){return C.types.filter(T=>mode!=="vertex"||T.kind==="v")}
  function refIntervals(C,mode,s){
    const ans=[];
    for(const T of queryTypes(C,mode)){
      for(let l=T.lo;l<=T.hi;){
        let h=l,a=1;
        if(l<T.hi){
          const z=dist(C,T,l+1,s)-dist(C,T,l,s);
          if(Math.abs(z)===1){a=z;h=l+1;while(h<T.hi&&dist(C,T,h+1,s)-dist(C,T,h,s)===a)h++}
        }
        ans.push({T,l,h,a,b:dist(C,T,l,s)-a*l});l=h+1;
      }
    }
    return ans;
  }
  function needDepth(C,mode,L,T,x,need){
    if(mode==="mixed")return {ok:need===0,inactive:false,v:vroot(C,T,x)};
    if(T.kind==="e")return {ok:need===0,inactive:false,v:-1};
    const v=vroot(C,T,x),edge=mode==="edge";
    return {ok:L[v]>=need+(edge?1:0),inactive:edge||need>0,v};
  }
  // Affine constraints in (query x, variable w): [A,B,C] means A*x+B*w+C<=0.
  const plus=(p,q)=>p.map((a,i)=>a+q[i]);
  const neg=p=>p.map(a=>-a);
  const sub=(p,q)=>plus(p,neg(q));
  const con=k=>[0,0,k];
  const af=(v,b,c)=>({v:b===0?-1:v,b,c});
  const fk=f=>`${f.v}/${f.b}/${f.c}`;
  const ev=(f,W)=>f.c+(f.v<0?0:f.b*W[f.v]);
  const one=(f,w)=>f.c+f.b*w;
  function routes(C,T,eps,C0,M){
    const x=[eps,0,C0],z=[0,2,M.r],J=C.threads[M.thread];
    const cands=[];
    const zPlus=(a,d)=>plus(a,plus(z,con(d)));
    const zMinus=(a,d)=>plus(a,plus(neg(z),con(d+J.k)));
    if(T.thread<0){
      cands.push(zPlus(x,C.D[T.branch][J.a]),zMinus(x,C.D[T.branch][J.b]));
      return [{cond:[],cands}];
    }
    const Q=C.threads[T.thread],e=T.kind==="e"?1:0;
    cands.push(zPlus(x,C.D[Q.a][J.a]),zMinus(x,C.D[Q.a][J.b]));
    const bSide=plus(neg(x),con(Q.k-e));
    cands.push(zPlus(bSide,C.D[Q.b][J.a]),zMinus(bSide,C.D[Q.b][J.b]));
    if(T.thread!==M.thread)return [{cond:[],cands}];
    return [
      {cond:[plus(sub(x,z),con(1))],cands:cands.concat([plus(sub(z,x),con(-e))])},
      {cond:[sub(z,x)],cands:cands.concat([sub(x,z)])}
    ];
  }
  function inactiveOptions(T,eps,C0,M,required){
    if(!required||T.kind!=="v"||T.thread!==M.thread)return [[]];
    const d=sub([eps,0,C0],[0,2,M.r]);
    return [[plus(d,con(1))],[plus(neg(d),con(1))]];
  }
  function normalize(cons,v,l,h){
    const low=[af(-1,0,l)],high=[af(-1,0,h)],unary=[];
    for(const [a,b,c] of cons){
      check([-2,-1,0,1,2].includes(a)&&(a===0||b%a===0),"integer-affine endpoint coefficient");
      if(a===0){if(b===0){if(c>0)return null}else unary.push(af(v,b,c));}
      else if(a>0)high.push(af(v,-b/a,Math.floor(-c/a)));
      else low.push(af(v,b/(-a),Math.ceil(c/(-a))));
    }
    const dedup=a=>[...new Map(a.map(f=>[fk(f),f])).values()].sort((f,g)=>fk(f).localeCompare(fk(g)));
    return {low:dedup(low),high:dedup(high),unary:dedup(unary)};
  }
  function evalPiece(p,w){
    if(p.unary.some(f=>one(f,w)>0))return null;
    const l=Math.max(...p.low.map(f=>one(f,w))),h=Math.min(...p.high.map(f=>one(f,w)));
    return l<=h?[l,h]:null;
  }
  function localPieces(C,Q,M,v){
    const {I,J,pA,pB,qA,qB,dA,dB,inactiveP,inactiveQ}=Q;
    const p=routes(C,I.T,pA,pB,M),q=routes(C,J.T,qA,qB,M);
    const a=inactiveOptions(I.T,pA,pB,M,M.mode==='leg'&&inactiveP),b=inactiveOptions(J.T,qA,qB,M,M.mode==='leg'&&inactiveQ);
    const out=new Map();
    for(const P of p)for(const Q2 of q)for(const u of P.cands)for(const v2 of Q2.cands){
      const eq=sub(sub(v2,u),[dA,0,dB]);
      const cons=P.cond.concat(Q2.cond,P.cands.map(x=>sub(u,x)),Q2.cands.map(x=>sub(v2,x)),[eq,neg(eq)]);
      for(const A of a)for(const B of b){
        const piece=normalize(cons.concat(A,B),v,Q.lo,Q.hi);
        if(!piece||!M.domain.some(w=>evalPiece(piece,w)!==null))continue;
        const key=JSON.stringify(piece);
        out.set(key,piece);
      }
    }
    return [...out.values()];
  }
  function isolated(C,A){
    if(!A.length)return new Set();
    const groups=new Map();
    for(const T of C.types)for(let x=T.lo;x<=T.hi;x++){
      const id=rootId(C,T,x),sig=A.map(v=>dist(C,T,x,v)-dist(C,T,x,A[0])).join(",");
      if(!groups.has(sig))groups.set(sig,[]);groups.get(sig).push(id);
    }
    return new Set([...groups.values()].filter(z=>z.length===1).map(z=>z[0]));
  }
  // Static potential-pair hypergraph. An edge is covered by one endpoint root or its gap.
  // A greedy maximal disjoint family gives a deterministic cover of size <=3 OPT.
  function shadowCover(C,mode,L,fixed,capRoots,iso,record=true){
    const R=[];
    for(const T of queryTypes(C,mode))for(let x=T.lo;x<=T.hi;x++){
      const id=rootId(C,T,x),v=vroot(C,T,x);
      if(iso.has(id)||capRoots.has(v))continue;
      const B=T.kind==="e"?0:L[v]-(mode==="edge"?1:0);
      if(B<0)continue;
      R.push({T,x,id,B,base:fixed.map(s=>dist(C,T,x,s))});
    }
    const E=[];
    for(let i=0;i<R.length;i++)for(let j=i+1;j<R.length;j++){
      const p=R[i],q=R[j],d=q.base[0]-p.base[0];
      if(d===0||d>p.B||-d>q.B)continue;
      if(p.base.some((v,k)=>q.base[k]-v!==d))continue;
      E.push(["r/"+p.id,"r/"+q.id,"g/"+Math.abs(d)]);
    }
    const chosen=new Set(),matching=[];
    for(const e of E)if(e.every(t=>!chosen.has(t))){
      matching.push(e);for(const t of e)chosen.add(t);
    }
    check(E.every(e=>e.some(t=>chosen.has(t))),"uncovered potential pair");
    check(chosen.size===3*matching.length,"disjoint-triple bound");
    const H=new Set([...chosen].filter(t=>t.startsWith("r/")).map(t=>t.slice(2)));
    const D=new Set([...chosen].filter(t=>t.startsWith("g/")).map(t=>Number(t.slice(2))));
    if(record){
      stats.hyperedges+=E.length;stats.matchingTriples+=matching.length;
      stats.rootTokens+=H.size;stats.midpointTokens+=[...H].filter(t=>t.startsWith("e")).length;
      stats.gapTokens+=D.size;if(!E.length)stats.zeroCoverCases++;
      stats.nonzeroOutsideGaps+=E.filter(e=>!D.has(Number(e[2].slice(2)))).length;
    }
    return {H,D,E,matching};
  }
  function scenarios(C,mode,L,fixed,fixedLeg,Ms,Caps,depthBound,iso){
    const capRoots=new Set(Caps.map(z=>z.root)),fixedAct=new Set(fixedLeg),out=[];
    // Split each variable-cap vertex as its own singleton reference interval.
    const Ilist=[];
    for(const I of refIntervals(C,mode,fixed[0])){
      let l=I.l;
      if(I.T.kind==="v")for(let x=I.l;x<=I.h;x++)if(capRoots.has(vroot(C,I.T,x))){
        if(l<x)Ilist.push({...I,l,h:x-1});Ilist.push({...I,l:x,h:x});l=x+1;
      }
      if(l<=I.h)Ilist.push({...I,l,h:I.h});
    }
    const {H,D}=shadowCover(C,mode,L,fixed,capRoots,iso);
    stats.maxCoverSize=Math.max(stats.maxCoverSize,H.size+D.size);
    const exceptional=(T,x)=>capRoots.has(vroot(C,T,x))||H.has(rootId(C,T,x));
    const capOf=I=>I.T.kind==="v"&&I.l===I.h&&capRoots.has(vroot(C,I.T,I.l))?vroot(C,I.T,I.l):-1;
    function build(I,J,pA,pB,qA,qB,dA,dB,lo,hi,sign,isSparse){
      const X=[],pCap=capOf(I),qCap=capOf(J),e=mode==="edge"?1:0;
      const inactiveP=I.T.kind==="v"&&pCap<0&&(mode==="edge"||sign>0);
      const inactiveQ=J.T.kind==="v"&&qCap<0&&(mode==="edge"||sign<0);
      for(let x=lo;x<=hi;x++){
        const p=pA*x+pB,q=qA*x+qB,delta=dA*x+dB;
        if(p<I.l||p>I.h||q<J.l||q>J.h||Math.sign(delta)!==sign)continue;
        if(rootId(C,I.T,p)===rootId(C,J.T,q))continue;
        if(iso.has(rootId(C,I.T,p))||iso.has(rootId(C,J.T,q))){stats.isolatedSkipped++;continue}
        const pv=vroot(C,I.T,p),qv=vroot(C,J.T,q);
        if(!isSparse&&(exceptional(I.T,p)||exceptional(J.T,q)))continue;
        const a=pCap>=0?{ok:true,inactive:false,v:pv}:needDepth(C,mode,L,I.T,p,Math.max(delta,0));
        const b=qCap>=0?{ok:true,inactive:false,v:qv}:needDepth(C,mode,L,J.T,q,Math.max(-delta,0));
        if(!a.ok||!b.ok||(a.inactive&&fixedAct.has(a.v))||(b.inactive&&fixedAct.has(b.v)))continue;
        if(fixed.some(s=>dist(C,J.T,q,s)-dist(C,I.T,p,s)!==delta))continue;
        X.push(x);
        if(isSparse&&exceptional(I.T,p)&&exceptional(J.T,q))stats.bothExceptional++;
        if(isSparse&&Math.abs(delta)>depthBound)stats.variableDeltaPoints++;
      }
      if(!X.length)return;
      const Q={I,J,pA,pB,qA,qB,dA,dB,lo,hi,X,inactiveP,inactiveQ};
      Q.pieces=Ms.map((M,v)=>localPieces(C,Q,M,v));
      for(let k=0;k<Caps.length;k++){
        const cap=Caps[k],cons=[];
        if(cap.root===pCap)cons.push(sign>0?[dA,-1,dB+e]:[0,-1,e]);
        if(cap.root===qCap)cons.push(sign<0?[-dA,-1,-dB+e]:[0,-1,e]);
        const piece=normalize(cons,Ms.length+k,lo,hi);
        Q.pieces.push(piece?[piece]:[]);
      }
      if(Q.pieces.every(p=>p.length>0))out.push(Q);
      stats.scenarios++;
      if(isSparse)stats.sparseScenarios++;
      if(pCap>=0||qCap>=0)stats.capScenarios++;
      if(pCap>=0&&qCap>=0)stats.bothCapScenarios++;
    }
    const gaps=[0,...[...D].flatMap(d=>[-d,d])];
    for(const I of Ilist)for(const J of Ilist)for(const delta of gaps){
      const eps=J.a*I.a,C0=J.a*(I.b+delta-J.b);
      build(I,J,1,0,eps,C0,0,delta,I.l,I.h,Math.sign(delta),false);
    }
    for(const I of Ilist)for(let p=I.l;p<=I.h;p++){
      if(!exceptional(I.T,p)||iso.has(rootId(C,I.T,p)))continue;
      for(const J of Ilist)for(const sign of [-1,0,1]){
        build(I,J,0,p,1,0,J.a,J.b-dist(C,I.T,p,fixed[0]),J.l,J.h,sign,true);
      }
    }
    return out;
  }
  const zero=af(-1,0,0);
  function comparisons(Qs){
    const cmp=new Map();
    function add(f,g){
      if(f.v<0&&g.v<0||fk(f)===fk(g))return;
      if(fk(f)>fk(g))[f,g]=[g,f];cmp.set(fk(f)+"|"+fk(g),[f,g]);
    }
    for(const Q of Qs){
      const F=new Map();
      for(const ps of Q.pieces)for(const p of ps){
        for(const f of p.low.concat(p.high))F.set(fk(f),f);
        for(const f of p.unary)add(f,zero);
      }
      const a=[...F.values()];
      for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)add(a[i],a[j]);
    }
    return [...cmp.values()];
  }
  const signature=(cmp,W)=>cmp.map(([f,g])=>Math.sign(ev(f,W)-ev(g,W))+1).join("");
  function nextX(X,t){let l=0,h=X.length;while(l<h){const m=(l+h)>>1;if(X[m]<t)l=m+1;else h=m}return l===X.length?Infinity:X[l]}
  function relation(f,g,op,X){
    const vs=uniq([f.v,g.v].filter(v=>v>=0));
    const evalF=(f,A)=>f.c+(f.v<0?0:f.b*A[vs.indexOf(f.v)]);
    const fn=A=>{
      const a=evalF(f,A),b=evalF(g,A);
      if(op==="lt")return a<b;if(op==="le")return a<=b;
      if(op==="next")return nextX(X,a)>b;
      throw Error("unknown relation");
    };
    const dir=vs.map(v=>{
      if(f.v===v&&g.v===v)return 0;
      if(f.v===v)return Math.sign(f.b)*(op==="next"?1:-1);
      return Math.sign(g.b)*(op==="next"?-1:1);
    });
    return {vs,dir,fn};
  }
  function cellRelations(Qs,cmp,W){
    const rel=[];
    for(const [f,g] of cmp){
      const s=Math.sign(ev(f,W)-ev(g,W));
      if(s<0)rel.push(relation(f,g,"lt"));
      else if(s>0)rel.push(relation(g,f,"lt"));
      else rel.push(relation(f,g,"le"),relation(g,f,"le"));
    }
    const pick=(F,isMax)=>F.reduce((a,b)=>(isMax?ev(a,W)>=ev(b,W):ev(a,W)<=ev(b,W))?a:b);
    for(const Q of Qs){
      const lists=Q.pieces.map(ps=>ps.flatMap(p=>{
        if(p.unary.some(f=>ev(f,W)>0))return [];
        const l=pick(p.low,true),h=pick(p.high,false);
        return ev(l,W)<=ev(h,W)?[[l,h]]:[];
      }));
      if(lists.some(a=>a.length===0))continue;
      if(lists.length===0){rel.push({vs:[],dir:[],fn:()=>!Q.X.length});continue}
      const added=new Set();
      function rec(k,l,h){
        if(ev(l,W)>ev(h,W))return;
        if(k===lists.length){
          const key=fk(l)+"|"+fk(h);
          if(!added.has(key)){added.add(key);rel.push(relation(l,h,"next",Q.X))}
          return;
        }
        for(const [a,b] of lists[k])rec(k+1,pick([l,a],true),pick([h,b],false));
      }
      for(const [l,h] of lists[0])rec(1,l,h);
    }
    return rel;
  }
  function solveThreshold(domains,relations){
    const D=domains.map(a=>a.slice()),binary=[];
    for(const r of relations){
      if(r.vs.length===0){if(!r.fn([]))return null}
      else if(r.vs.length===1){const i=r.vs[0];D[i]=D[i].filter(x=>r.fn([x]));if(!D[i].length)return null}
      else{check(r.vs.length===2&&r.dir.every(x=>Math.abs(x)===1),"nonmonotone binary");binary.push(r)}
    }
    let count=0;const T=D.map(a=>range(0,a.length).map(()=>++count));
    const G=Array.from({length:2*count},()=>[]),H=G.map(()=>[]);
    const id=x=>2*(Math.abs(x)-1)+(x<0?1:0);
    function edge(u,v){G[u].push(v);H[v].push(u)}
    function clause(a,b){edge(id(-a),id(b));edge(id(-b),id(a))}
    for(let i=0;i<D.length;i++){
      if(!D[i].length)return null;
      clause(T[i][0],T[i][0]);clause(-T[i][D[i].length],-T[i][D[i].length]);
      for(let j=0;j<D[i].length;j++)clause(-T[i][j+1],T[i][j]);
    }
    for(const r of binary){
      const [i,j]=r.vs;
      for(let a=0;a<D[i].length;a++)for(let b=0;b<D[j].length;b++)if(!r.fn([D[i][a],D[j][b]])){
        clause(r.dir[0]>0?T[i][a+1]:-T[i][a],r.dir[1]>0?T[j][b+1]:-T[j][b]);
      }
    }
    const order=[],seen=G.map(()=>false);
    for(let root=0;root<G.length;root++)if(!seen[root]){
      seen[root]=true;const stack=[[root,0]];
      while(stack.length){
        const top=stack[stack.length-1],u=top[0];
        if(top[1]===G[u].length){order.push(u);stack.pop();continue}
        const v=G[u][top[1]++];if(!seen[v]){seen[v]=true;stack.push([v,0])}
      }
    }
    const comp=G.map(()=>-1);let k=0;
    for(let i=order.length-1;i>=0;i--)if(comp[order[i]]<0){
      const q=[order[i]];comp[order[i]]=k;
      for(let j=0;j<q.length;j++)for(const v of H[q[j]])if(comp[v]<0){comp[v]=k;q.push(v)}
      k++;
    }
    for(let i=0;i<count;i++)if(comp[2*i]===comp[2*i+1])return null;
    const ans=D.map((a,i)=>{
      let last=-1;
      for(let j=0;j<a.length;j++)if(comp[id(T[i][j])]>comp[id(-T[i][j])])last=j;
      check(last>=0,"threshold witness has no value");return a[last];
    });
    check(relations.every(r=>r.fn(r.vs.map(i=>ans[i]))),"invalid threshold witness");
    return ans;
  }
  function compression(C,P){
    const S=new Set(P),R=new Set();
    for(let v=0;v<C.b;v++)if(S.has(v))R.add(v);
    for(const t of C.threads)for(let side=0;side<2;side++){
      const a=range(1,t.k-1).filter(x=>(2*x<=t.k?0:1)===side&&S.has(t.path[x]));
      const keep=a.length<=3?a:[a[0],a[1],a[a.length-1]];
      for(const x of keep)R.add(t.path[x]);
    }
    return R;
  }
  const empty=()=>({cost:0n,count:1n,marks:[]});
  function add(a,b){if(!a||!b)return null;return {cost:a.cost+b.cost,count:a.count*b.count,marks:a.marks.concat(b.marks)}}
  function choose(a,b){if(!a)return b;if(!b)return a;if(a.cost<b.cost)return a;if(b.cost<a.cost)return b;return {...a,count:a.count+b.count}}
  function edges(G){return G.flatMap((N,u)=>N.filter(v=>u<v).map(v=>[u,v]))}
  function queryVectors(G,D,mode){return mode==="vertex"?ints(G.length).map(v=>D.map(d=>d[v])):edges(G).map(([u,v])=>D.map(d=>Math.min(d[u],d[v])))}
  function literal(V,S){const seen=new Set();for(const q of V){const k=S.map(s=>q[s]).join(",");if(seen.has(k))return false;seen.add(k)}return true}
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
    const live=G.map(()=>true),d=G.map(a=>a.length),Q=ints(G.length).filter(v=>d[v]<2);
    for(let i=0;i<Q.length;i++){
      const v=Q[i];if(!live[v])continue;live[v]=false;
      for(const u of G[v])if(live[u]&&--d[u]===1)Q.push(u);
    }
    return ints(G.length).filter(v=>live[v]);
  }
  function localModel(G,C,W,allowed){
    const S=new Set(C),M=new Map();
    for(const v of C){
      const ch=new Map(),vertices=[];
      const stack=[[v,-1]];while(stack.length){const [u,p]=stack.pop();vertices.push(u);const a=G[u].filter(w=>w!==p&&!S.has(w));ch.set(u,a);for(const w of a)stack.push([w,u])}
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
  function tree(G,V,W,allowed,mode){
    const B=ints(G.length).filter(v=>G[v].length>=3);
    if(!B.length){
      if(mode==="vertex"&&G.length<=1||mode==="edge"&&G.length<=2)return empty();
      let ans=null;
      for(const v of ints(G.length))if(G[v].length===1&&allowed[v])ans=choose(ans,{cost:BigInt(W[v]),count:1n,marks:[v]});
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

  function gcd(a,b){while(b){const r=a%b;a=b;b=r}return a<0n?-a:a}
  function fraction(x){
    if(typeof x==="bigint")return [x,1n];
    if(typeof x==="number"){check(Number.isSafeInteger(x),"cost number must be a safe integer; use a string for rational");return [BigInt(x),1n]}
    if(typeof x==="string"){
      check(/^[+-]?\d+(?:\/\d+)?$/.test(x),"cost must be integer or fraction p/q");
      const a=x.split("/").map(BigInt);return [a[0],a[1]??1n];
    }
    if(x&&typeof x==="object")return [BigInt(x.num),BigInt(x.den)];
    throw Error("invalid cost");
  }
  const n=input.n,mode=input.mode||"vertex";
  check(Number.isSafeInteger(n)&&n>=1,"n must be a positive safe integer");
  check(["vertex","edge","mixed"].includes(mode),"unknown resolution mode");
  check(Array.isArray(input.edges),"edges must be an array");
  const G=ints(n).map(()=>[]);
  for(const e of input.edges){
    check(Array.isArray(e)&&e.length===2&&e.every(v=>Number.isSafeInteger(v)&&v>=0&&v<n),"invalid edge");
    addEdge(G,e[0],e[1]);
  }
  bfs(G,0);
  const allowed=input.allowed??ints(n).map(()=>true);
  check(Array.isArray(allowed)&&allowed.length===n&&allowed.every(x=>typeof x==="boolean"),"allowed must be a length-n Boolean array");
  const raw=input.costs??ints(n).map(()=>1);
  check(Array.isArray(raw)&&raw.length===n,"costs must be a length-n array");
  const fs=raw.map(fraction);let den=1n;
  for(const [a,b] of fs){check(a>=0n&&b>0n,"costs must be nonnegative and denominators positive");den=den/gcd(den,b)*b}
  const W=fs.map(([a,b])=>a*(den/b)),positive=W.every((x,v)=>!allowed[v]||x>0n);
  const wantCount=positive&&input.count!==false;
  const rank=input.edges.length-n+1;stats.rank=rank;
  function verify(marks){
    const d=marks.map(s=>bfs(G,s)),seen=new Set();
    function insert(k){if(seen.has(k))return false;seen.add(k);return true}
    if(mode!=="edge")for(let v=0;v<n;v++)if(!insert(d.map(x=>x[v]).join(",")))return false;
    if(mode!=="vertex")for(const [u,v] of input.edges)if(!insert(d.map(x=>Math.min(x[u],x[v])).join(",")))return false;
    return true;
  }
  function finish(ans){
    if(!ans)return {feasible:false,cost:null,marks:[],count:wantCount?0n:null,stats};
    check(new Set(ans.marks).size===ans.marks.length&&ans.marks.every(v=>allowed[v]),"invalid reconstructed marks");
    check(ans.marks.reduce((z,v)=>z+W[v],0n)===ans.cost,"reconstructed cost mismatch");
    check(verify(ans.marks),"reconstructed set does not resolve original graph");
    const g=gcd(ans.cost,den);
    return {feasible:true,cost:{num:ans.cost/g,den:den/g},marks:ans.marks.slice().sort((a,b)=>a-b),count:wantCount?ans.count:null,stats};
  }
  if(rank===0){
    if(mode==="mixed"){
      const leaves=ints(n).filter(v=>G[v].length===1);
      if(leaves.some(v=>!allowed[v]))return finish(null);
      return finish({cost:leaves.reduce((z,v)=>z+W[v],0n),count:1n,marks:leaves});
    }
    const D=G.map((_,s)=>bfs(G,s));
    return finish(tree(G,queryVectors(G,D,mode),W,allowed,mode));
  }
  // Suppress degree-two paths, retaining original-label maps for reconstruction.
  const cv=core(G),cs=new Set(cv),B=cv.filter(v=>G[v].filter(w=>cs.has(w)).length!==2);
  if(!B.length)B.push(cv[0]);
  const bs=new Set(B),bi=new Map(B.map((v,i)=>[v,i])),seenEdges=new Set(),paths=[];
  const ek=(a,b)=>a<b?a+":"+b:b+":"+a;
  for(const u of B)for(const v of G[u])if(cs.has(v)&&!seenEdges.has(ek(u,v))){
    const path=[u,v];seenEdges.add(ek(u,v));let p=u,w=v;
    while(!bs.has(w)){
      const q=G[w].find(x=>cs.has(x)&&x!==p);
      check(q!==undefined&&!seenEdges.has(ek(w,q)),"invalid suppressed thread");
      path.push(q);seenEdges.add(ek(w,q));p=w;w=q;
    }
    paths.push(path);
  }
  check(seenEdges.size===cv.length-1+rank,"core edge coverage");
  const C=makeCore(B.length,paths.map(p=>[bi.get(p[0]),bi.get(p[p.length-1]),p.length-1]));
  const old=Array(C.n);B.forEach((v,i)=>old[i]=v);
  paths.forEach((p,t)=>p.forEach((v,i)=>{const u=C.threads[t].path[i];check(old[u]===undefined||old[u]===v,"inconsistent label mapping");old[u]=v}));
  check(old.length===cv.length&&old.every(v=>cs.has(v))&&new Set(old).size===cv.length,"core label bijection");
  stats.coreVertices=C.n;
  let A=[],Caps=[],base=empty(),L=Array(C.n).fill(0),opts=Array.from({length:C.n},()=>new Map());
  if(mode==="mixed"){
    for(let i=0;i<C.n;i++){
      const v=old[i],q=G[v].filter(w=>!cs.has(w)),visited=new Set([v]);
      if(q.length)A.push(i);
      for(let j=0;j<q.length;j++){
        const w=q[j];if(visited.has(w))continue;visited.add(w);
        if(G[w].length===1){
          if(!allowed[w])return finish(null);
          base=add(base,{cost:W[w],count:1n,marks:[w]});
        }
        for(const z of G[w])if(!cs.has(z)&&!visited.has(z))q.push(z);
      }
      if(!G[v].some(w=>!cs.has(w))&&allowed[v])opts[i].set("root",{cost:W[v],count:1n,marks:[v]});
    }
  }else{
    const M=localModel(G,cv,W,allowed);if(!M)return finish(null);
    A=ints(C.n).filter(i=>M.get(old[i]).A);
    const iso0=isolated(C,A);
    for(let i=0;i<C.n;i++){
      const m=M.get(old[i]);L[i]=m.h;
      if(m.A){
        if(iso0.has("v"+i))base=add(base,m.opts.reduce(choose,null));
        else{
          const values=new Map(m.opts.map(o=>[o.cap,o]));
          Caps.push({root:i,domain:[...values.keys()].sort((a,b)=>a-b),values});
        }
      }else for(const o of m.opts)if(o.mode!=="inactive")opts[i].set(o.mode,o);
    }
  }
  const iso=isolated(C,A);
  stats.mandatoryRoots=A.length;stats.capVariables=Caps.length;stats.isolatedRoots=iso.size;
  check(Caps.length<=14*rank,"cap-variable bound");
  const Aset=new Set(A);
  const ref=A.length?A[0]:-1;
  const R=A.length?uniq([ref,...compression(C,A)]):[];
  // A geometric type is a branch singleton or an open thread. Variant slots
  // are root/leg modes and parity; repeated thread slots are coordinate ordered.
  const types=[];
  for(let v=0;v<C.b;v++)if(!Aset.has(v)&&opts[v].size){
    types.push({thread:-1,branch:v,capacity:1,variants:[...opts[v].keys()].map(mode=>({thread:-1,branch:v,mode,min:opts[v].get(mode).cost}))});
  }
  for(let t=0;t<C.threads.length;t++){
    const T=C.threads[t],variants=[],available=range(1,T.k-1).filter(z=>!Aset.has(T.path[z])&&opts[T.path[z]].size);
    for(const mode of ["root","leg"])for(const r of [0,1]){
      const domain=available.filter(z=>z%2===r&&opts[T.path[z]].has(mode)).map(z=>(z-r)/2);
      if(domain.length){
        const min=domain.map(w=>opts[T.path[2*w+r]].get(mode).cost).reduce((a,b)=>a<b?a:b);
        variants.push({thread:t,r,mode,domain,min});
      }
    }
    if(available.length)types.push({thread:t,capacity:available.length,variants});
  }
  const minima=opts.flatMap((m,v)=>Aset.has(v)||!m.size?[]:[[...m.values()].map(o=>o.cost).reduce((a,b)=>a<b?a:b)]).sort((a,b)=>a<b?-1:a>b?1:0);
  const prefix=[0n];for(const x of minima)prefix.push(prefix[prefix.length-1]+x);
  const capLower=Caps.reduce((z,c)=>z+c.domain.map(a=>c.values.get(a).cost).reduce((a,b)=>a<b?a:b),0n);
  const baseline=base.cost+capLower;
  let best=null;
  const canImprove=lower=>!best||lower<best.cost||(wantCount&&lower===best.cost);
  function optAt(M,w){return opts[markPos(C,M,w)].get(M.mode)}
  function visitCells(D,cmp,order,visit){
    const w=solveThreshold(D,order);if(w===null)return;
    const stack=[{i:0,rs:order,w}];
    while(stack.length){
      const a=stack.pop();
      if(a.i===cmp.length){stats.signCells++;visit(a.w);continue}
      const [f,g]=cmp[a.i];
      for(const sign of [-1,0,1]){
        const rs=a.rs.concat(sign<0?[relation(f,g,"lt")]:sign>0?[relation(g,f,"lt")]:[relation(f,g,"le"),relation(g,f,"le")]);
        const w=Math.sign(ev(f,a.w)-ev(g,a.w))===sign?a.w:solveThreshold(D,rs);
        stats.prefixNodes++;
        if(w!==null)stack.push({i:a.i+1,rs,w});
      }
    }
  }
  function process(slots){
    stats.guesses++;
    let fixedOpt=empty(),fixedProj=[],fixedLeg=[],Ms=[];
    for(const M of slots){
      if(M.thread<0){
        fixedOpt=add(fixedOpt,opts[M.branch].get(M.mode));
        fixedProj.push(M.branch);if(M.mode==="leg")fixedLeg.push(M.branch);
      }else Ms.push({...M,domain:M.domain.slice()});
    }
    const refs=A.length?[null]:slots[0].thread<0?[null]:Ms[0].domain;
    for(const rw of refs){
      stats.referenceCases++;
      let fx=fixedOpt,fp=fixedProj.slice(),fl=fixedLeg.slice(),V=Ms.map(m=>({...m,domain:m.domain.slice()})),s0=ref;
      if(!A.length){
        if(slots[0].thread<0)s0=slots[0].branch;
        else{
          const M=V.shift();s0=markPos(C,M,rw);fx=add(fx,optAt(M,rw));fp.push(s0);if(M.mode==="leg")fl.push(s0);
          const z=2*rw+M.r;
          for(const Q of V)if(Q.thread===M.thread)Q.domain=Q.domain.filter(w=>2*w+Q.r>z);
        }
      }
      if(V.some(m=>!m.domain.length)){stats.prunedGuesses++;continue}
      const fixed=uniq([s0,...R,...fp]);
      check(s0>=0&&A.length+slots.length>=2,"reference or projection cardinality");
      const D=V.map(m=>m.domain).concat(Caps.map(c=>c.domain));
      const cost=(i,w)=>i<V.length?optAt(V[i],w).cost:Caps[i-V.length].values.get(w).cost;
      const mult=(i,w)=>i<V.length?optAt(V[i],w).count:Caps[i-V.length].values.get(w).count;
      const lower=base.cost+fx.cost+D.reduce((z,d,i)=>z+d.map(w=>cost(i,w)).reduce((a,b)=>a<b?a:b),0n);
      if(!canImprove(lower)){stats.prunedGuesses++;continue}
      const order=[];
      for(let i=0;i<V.length;i++)for(let j=i+1;j<V.length;j++)if(V[i].thread===V[j].thread)
        order.push(relation(af(i,2,V[i].r),af(j,2,V[j].r),"lt"));
      if(solveThreshold(D,order)===null){stats.prunedGuesses++;continue}
      const Qs=scenarios(C,mode,L,fixed,fl,V,Caps,0,iso),cmp=comparisons(Qs);
      visitCells(D,cmp,order,w=>{
        if(!canImprove(lower))return;
        const rel=cellRelations(Qs,cmp,w).concat(order);
        const got=solveMonotoneWeighted(D,rel,cost,false,mult);
        stats.cspStates+=got.stats.states;stats.cspMerges+=got.stats.merges;
        if(got.best===null)return;
        stats.feasibleCells++;
        const marks=base.marks.concat(fx.marks);
        got.witness.forEach((x,i)=>marks.push(...(i<V.length?optAt(V[i],x):Caps[i-V.length].values.get(x)).marks));
        const ans={cost:base.cost+fx.cost+got.best,count:base.count*fx.count*got.nBest,marks};
        best=choose(best,ans);
      });
    }
  }
  const limit=Math.min(20*rank,minima.length);
  for(let j=Math.max(0,2-A.length);j<=limit;j++){
    if(!canImprove(baseline+prefix[j]))break;
    const slots=[],used=types.map(()=>0);
    function rec(start,lower){
      if(!canImprove(baseline+lower)){stats.prunedGuesses++;return}
      if(slots.length===j){process(slots);return}
      let capacity=0;for(let t=start;t<types.length;t++)capacity+=types[t].capacity-used[t];
      if(capacity<j-slots.length)return;
      for(let t=start;t<types.length;t++){
        const T=types[t];if(used[t]>=T.capacity)continue;
        used[t]++;
        for(const M of T.variants){slots.push(M);rec(t,lower+M.min);slots.pop()}
        used[t]--;
      }
    }
    rec(0,0n);
  }
  return finish(best);
}
module.exports={solveMetricShadow};
if(require.main===module){
  const fs=require("fs"),input=JSON.parse(fs.readFileSync(0,"utf8"));
  console.log(JSON.stringify(solveMetricShadow(input),(_,x)=>typeof x==="bigint"?x.toString():x,2));
}

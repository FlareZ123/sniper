// Agent90 sparse-exception and weighted sign-cell regression; derived from frozen bounded-depth regression.
// Finite enumeration is solely a regression oracle, not the claimed FPT algorithm.
const {solveMonotoneWeighted}=require('./monotone_weighted_agent90.js');
function runSparseWeightedRegression() {
  "use strict";
  const stats={cases:0,tuples:0,scenarios:0,localPoints:0,signCells:0,feasibleCells:0,fullGraphChecks:0,thresholdTrials:0,compressionChecks:0,removedActivations:0,tripleChecks:0,sparseCases:0,mixedCases:0,sparseScenarios:0,weightedCells:0,weightedOptima:0,bothExceptional:0,variableDeltaPoints:0};
  const check=(b,m)=>{if(!b)throw Error(m)};
  let seed=0x9e3779b9;
  const rand=(n)=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
  const range=(a,b)=>Array.from({length:Math.max(0,b-a+1)},(_,i)=>a+i);
  const uniq=a=>[...new Set(a)];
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
  function exposed(C,mode,L,P,U){
    const seen=new Set(),marks=uniq(P),act=new Set(U);
    for(const T of queryTypes(C,mode))for(let x=T.lo;x<=T.hi;x++){
      const v=vroot(C,T,x),cap=mode==="mixed"||T.kind==="e"?0:(act.has(v)?0:L[v])-(mode==="edge"?1:0);
      for(let h=0;h<=cap;h++){
        const sig=marks.map(s=>dist(C,T,x,s)+h).join(",");
        if(seen.has(sig))return false;seen.add(sig);
      }
    }
    return true;
  }
  function fullGraph(C,L,mandatory){
    const adj=C.adj.map(a=>a.slice()),leaf=range(0,C.n-1),S0=[];
    function fresh(){adj.push([]);return adj.length-1}
    for(let v=0;v<C.n;v++){
      let p=v;for(let i=0;i<L[v];i++){const q=fresh();addEdge(adj,p,q);p=q}leaf[v]=p;
      if(mandatory.includes(v)){
        const f=fresh(),a=fresh(),b=fresh();
        addEdge(adj,v,f);addEdge(adj,f,a);addEdge(adj,f,b);S0.push(a);
      }
    }
    return {adj,leaf,S0};
  }
  function literalFull(G,mode,U){
    const P=mode==="mixed"?uniq(range(0,G.adj.length-1).filter(v=>G.adj[v].length===1).concat(U)):uniq(G.S0.concat(U.map(v=>G.leaf[v]))),D=P.map(s=>bfs(G.adj,s)),seen=new Set();
    if(mode!=="edge"){
      for(let v=0;v<G.adj.length;v++){
        const k=D.map(d=>d[v]).join(",");if(seen.has(k))return false;seen.add(k);
      }
    }
    if(mode!=="vertex"){
      for(let u=0;u<G.adj.length;u++)for(const v of G.adj[u])if(u<v){
        const k=D.map(d=>Math.min(d[u],d[v])).join(",");if(seen.has(k))return false;seen.add(k);
      }
    }
    return true;
  }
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
      check([-2,-1,0,1,2].includes(a)&&b%2===0,"endpoint coefficient");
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
    const a=inactiveOptions(I.T,pA,pB,M,inactiveP),b=inactiveOptions(J.T,qA,qB,M,inactiveQ);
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
  function scenarios(C,mode,L,fixed,act,Ms,depthBound){
    const Ilist=refIntervals(C,mode,fixed[0]),out=[],fixedAct=new Set(act);
    const exceptional=v=>mode!=="mixed"&&v>=0&&L[v]>depthBound;
    function build(I,J,pA,pB,qA,qB,dA,dB,lo,hi,sign,isSparse){
      const X=[];
      const inactiveP=I.T.kind==="v"&&(mode==="edge"||mode==="vertex"&&sign>0);
      const inactiveQ=J.T.kind==="v"&&(mode==="edge"||mode==="vertex"&&sign<0);
      for(let x=lo;x<=hi;x++){
        const p=pA*x+pB,q=qA*x+qB,delta=dA*x+dB;
        if(p<I.l||p>I.h||q<J.l||q>J.h||Math.sign(delta)!==sign)continue;
        if(rootId(C,I.T,p)===rootId(C,J.T,q))continue;
        const pv=vroot(C,I.T,p),qv=vroot(C,J.T,q);
        if(!isSparse&&(exceptional(pv)||exceptional(qv)))continue;
        const a=needDepth(C,mode,L,I.T,p,Math.max(delta,0)),b=needDepth(C,mode,L,J.T,q,Math.max(-delta,0));
        if(!a.ok||!b.ok||(a.inactive&&fixedAct.has(a.v))||(b.inactive&&fixedAct.has(b.v)))continue;
        if(fixed.some(s=>dist(C,J.T,q,s)-dist(C,I.T,p,s)!==delta))continue;
        X.push(x);
        if(isSparse&&exceptional(pv)&&exceptional(qv))stats.bothExceptional++;
        if(isSparse&&Math.abs(delta)>depthBound)stats.variableDeltaPoints++;
      }
      if(!X.length)return;
      const Q={I,J,pA,pB,qA,qB,dA,dB,lo,hi,X,inactiveP,inactiveQ};
      Q.pieces=Ms.map((M,v)=>localPieces(C,Q,M,v));
      for(let k=0;k<Ms.length;k++)for(const w of Ms[k].domain){
        const s=markPos(C,Ms[k],w),intervals=Q.pieces[k].map(p=>evalPiece(p,w)).filter(Boolean);
        for(const x of X){
          const p=pA*x+pB,q=qA*x+qB,delta=dA*x+dB;
          const literal=dist(C,J.T,q,s)-dist(C,I.T,p,s)===delta &&
            !(inactiveP&&vroot(C,I.T,p)===s)&&!(inactiveQ&&vroot(C,J.T,q)===s);
          const symbolic=intervals.some(([l,h])=>l<=x&&x<=h);
          check(literal===symbolic,`local sparse/mixed mismatch ${mode} sparse=${isSparse} delta=${delta}`);
          stats.localPoints++;
        }
      }
      if(Q.pieces.every(p=>p.length>0))out.push(Q);
      stats.scenarios++;
      if(isSparse)stats.sparseScenarios++;
    }
    const B=mode==="mixed"?0:depthBound;
    for(const I of Ilist)for(const J of Ilist)for(let delta=-B;delta<=B;delta++){
      const eps=J.a*I.a,C0=J.a*(I.b+delta-J.b);
      build(I,J,1,0,eps,C0,0,delta,I.l,I.h,Math.sign(delta),false);
    }
    // A long root is fixed at its actual coordinate; the other root scans a whole
    // reference interval. No depth-difference enumeration is used here.
    if(mode!=="mixed")for(const I of Ilist)if(I.T.kind==="v")for(let p=I.l;p<=I.h;p++){
      if(!exceptional(vroot(C,I.T,p)))continue;
      for(const J of Ilist)for(const sign of [-1,0,1]){
        build(I,J,0,p,1,0,J.a,J.b-dist(C,I.T,p,fixed[0]),J.l,J.h,sign,true);
      }
    }
    return out;
  }
  function symbolicResolves(Qs,W){
    for(const Q of Qs){
      const intervals=Q.pieces.map((ps,k)=>ps.map(p=>evalPiece(p,W[k])).filter(Boolean));
      if(Q.X.some(x=>intervals.every(a=>a.some(([l,h])=>l<=x&&x<=h))))return false;
    }
    return true;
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
    function dfs(u){if(seen[u])return;seen[u]=true;for(const v of G[u])dfs(v);order.push(u)}
    for(let i=0;i<G.length;i++)dfs(i);
    const comp=G.map(()=>-1);
    function back(u,k){if(comp[u]>=0)return;comp[u]=k;for(const v of H[u])back(v,k)}
    let k=0;for(let i=order.length-1;i>=0;i--)if(comp[order[i]]<0)back(order[i],k++);
    for(let i=0;i<count;i++)if(comp[2*i]===comp[2*i+1])return null;
    const ans=D.map((a,i)=>{
      let last=-1;
      for(let j=0;j<a.length;j++)if(comp[id(T[i][j])]>comp[id(-T[i][j])])last=j;
      check(last>=0,"threshold witness has no value");return a[last];
    });
    check(relations.every(r=>r.fn(r.vs.map(i=>ans[i]))),"invalid threshold witness");
    return ans;
  }
  function tuples(D){
    let A=[[]];for(const d of D)A=A.flatMap(a=>d.map(x=>a.concat(x)));return A;
  }
  function compareThresholdTrials(){
    for(let trial=0;trial<250;trial++){
      const D=range(0,2).map(()=>range(-4,5).filter(()=>rand(3)!==0));
      if(D.some(a=>!a.length)){trial--;continue}
      const rel=[];
      for(let k=0;k<8;k++){
        const i=rand(3),j=rand(3),f=af(i,rand(5)-2,rand(11)-5),g=af(j,rand(5)-2,rand(11)-5);
        const X=range(-12,12).filter(()=>rand(4)===0);
        rel.push(relation(f,g,["lt","le","next"][rand(3)],X));
      }
      // An arbitrary unary restriction, independent of monotonicity.
      const i=rand(3);rel.push({vs:[i],dir:[0],fn:([x])=>x%3!==0});
      const want=tuples(D).some(W=>rel.every(r=>r.fn(r.vs.map(i=>W[i]))));
      const got=solveThreshold(D,rel);check(!!got===want,"threshold brute mismatch");stats.thresholdTrials++;
    }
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
  function compressionTrials(C,L){
    // Three-position obstruction, for vertex roots and all edge midpoints.
    for(const t of C.threads)for(let side=0;side<2;side++){
      const a=range(1,t.k-1).filter(x=>(2*x<=t.k?0:1)===side);
      for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)for(let k=j+1;k<a.length;k++){
        const [u,r,v]=[t.path[a[i]],t.path[a[j]],t.path[a[k]]];
        for(const T of C.types)for(let x=T.lo;x<=T.hi;x++){
          if(vroot(C,T,x)===r)continue;
          const vals=[u,r,v].map(s=>dist(C,T,x,s)-C.D[s][r]);
          check(!(vals[0]===vals[1]&&vals[1]===vals[2]),"three-position obstruction");stats.tripleChecks++;
        }
      }
    }
    for(const mode of ["vertex","edge"])for(let i=0;i<20;i++){
      const A=range(0,C.n-1).filter(()=>rand(5)===0),U=range(0,C.n-1).filter(()=>rand(4)!==0);
      const P=uniq(A.concat(U));
      if(!exposed(C,mode,L,P,U))continue;
      const R=compression(C,P),U2=U.filter(v=>R.has(v)),P2=uniq(A.concat(U2));
      check(exposed(C,mode,L,P2,U2),"activation compression changed resolution");
      stats.compressionChecks++;stats.removedActivations+=U.length-U2.length;
    }
  }
  function oneCase(C,mode,L,mandatory,fixedAct,Ms,depthBound){
    stats.cases++;if(mode==="mixed")stats.mixedCases++;else if(L.some(x=>x>depthBound))stats.sparseCases++;
    const G=fullGraph(C,L,mandatory);
    // In mixed mode every root of a nontrivial attachment is a compulsory projection.
    if(mode==="mixed")mandatory=uniq(mandatory.concat(range(0,C.n-1).filter(v=>L[v]>0)));
    const fixed=uniq(mandatory.concat(fixedAct)),D=Ms.map(m=>m.domain);
    check(fixed.length>0,"reference missing");
    const Qs=scenarios(C,mode,L,fixed,fixedAct,Ms,depthBound),cmp=comparisons(Qs);
    const cells=new Map(),rootCost=range(0,C.n-1).map(()=>rand(6));
    const cost=(i,w)=>BigInt(rootCost[markPos(C,Ms[i],w)]);
    const order=[];
    for(let i=0;i<Ms.length;i++){
      order.push({vs:[i],dir:[0],fn:([w])=>!fixedAct.includes(markPos(C,Ms[i],w))});
      for(let j=i+1;j<Ms.length;j++)if(Ms[i].thread===Ms[j].thread)
        order.push(relation(af(i,2,Ms[i].r),af(j,2,Ms[j].r),"lt"));
    }
    for(const W of tuples(D)){
      if(!order.every(r=>r.fn(r.vs.map(i=>W[i]))))continue;
      const U=uniq(fixedAct.concat(Ms.map((m,i)=>markPos(C,m,W[i])))),P=uniq(mandatory.concat(U));
      const want=exposed(C,mode,L,P,U),got=symbolicResolves(Qs,W);
      check(want===got,`scenario mismatch ${mode} W=${W}`);
      check(want===literalFull(G,mode,U),"literal decorated/mixed graph mismatch");
      stats.fullGraphChecks++;stats.tuples++;
      const sig=signature(cmp,W);
      if(!cells.has(sig))cells.set(sig,{W,count:0n,best:null,nBest:0n});
      if(want){
        const a=cells.get(sig),z=W.reduce((s,w,i)=>s+cost(i,w),0n);a.count++;
        if(a.best===null||z<a.best){a.best=z;a.nBest=1n}else if(z===a.best)a.nBest++;
      }
    }
    for(const [sig,cell] of cells){
      const rel=cellRelations(Qs,cmp,cell.W).concat(order),sol=solveThreshold(D,rel);
      check(!!sol===(cell.count>0n),"sign-cell threshold mismatch");
      const got=solveMonotoneWeighted(D,rel,cost,true);
      check(got.count===cell.count&&got.best===cell.best&&got.nBest===cell.nBest,"weighted sign-cell optimum/count mismatch");
      if(sol){check(signature(cmp,sol)===sig&&symbolicResolves(Qs,sol),"sign-cell witness mismatch");stats.feasibleCells++}
      stats.signCells++;stats.weightedCells++;stats.weightedOptima+=Number(got.nBest);
    }
  }
  const templates=[
    [1,[[0,0,11]]],
    [2,[[0,1,4],[0,1,5],[0,1,7]]],
    [2,[[0,0,7],[0,1,3],[1,1,8]]],
    [3,[[0,1,2],[1,2,3],[2,0,4],[0,1,5]]],
    [4,[[0,1,1],[0,2,2],[0,3,3],[1,2,4],[1,3,2],[2,3,5]]],
    [2,[[0,0,9],[0,1,4],[0,1,6],[1,1,5]]]
  ];
  compareThresholdTrials();
  for(const [b,spec] of templates){
    const C=makeCore(b,spec),possible=C.threads.map((t,i)=>({t,i})).filter(a=>a.t.k>=2);
    const caps=range(0,C.n-1).map(v=>v%2===0?0:1+rand(3));
    compressionTrials(C,caps);
    for(const mode of ["vertex","edge","mixed"])for(let rep=0;rep<6;rep++){
      const depthBound=2;
      const L=range(0,C.n-1).map(()=>mode==="mixed"?(rand(6)===0?1+rand(5):0):rand(3));
      if(mode!=="mixed")for(let j=0;j<1+rep%3;j++)L[rand(C.n)]=6+rand(13);
      const s0=rand(C.n),mandatory=rep===1?[]:uniq([s0].concat(rep===3?[rand(C.n)]:[])),fixedAct=rep===1?[s0]:[];
      const Ms=[];
      for(let i=0;i<(rep===3||rep===5?3:2);i++){
        const {t,i:thread}=possible[rand(possible.length)];
        let r=rand(2),positions=range(1,t.k-1).filter(z=>z%2===r);
        if(!positions.length){r^=1;positions=range(1,t.k-1).filter(z=>z%2===r)}
        let domain=positions.map(z=>(z-r)/2).filter(()=>rand(4)!==0);
        if(!domain.length)domain=[(positions[rand(positions.length)]-r)/2];
        if(rep>=3&&domain.length>4)domain=domain.slice(0,4);
        Ms.push({thread,r,domain});
      }
      Ms.sort((a,b)=>a.thread-b.thread);
      oneCase(C,mode,L,mandatory,fixedAct,Ms,depthBound);
    }
  }
  check(stats.feasibleCells>0&&stats.feasibleCells<stats.signCells,"need both satisfiable and unsatisfiable cells");
  check(stats.removedActivations>0,"need actual removed activations");
  check(stats.sparseScenarios>0&&stats.bothExceptional>0&&stats.variableDeltaPoints>0&&stats.mixedCases>0&&stats.weightedOptima>0,"insufficient sparse/mixed/weighted coverage");
  return stats;
}
console.log(JSON.stringify(runSparseWeightedRegression(),null,2));

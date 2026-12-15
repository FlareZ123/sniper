// Agent 23: exact flat-incomparability DRS collision scenarios; independently checked against literal BFS.
function createFlatDRSLibrary(){
  "use strict";
  const check=(b,m)=>{if(!b)throw Error(m)};
  const range=(a,b)=>Array.from({length:Math.max(0,b-a+1)},(_,i)=>a+i);
  const uniq=a=>[...new Set(a)];
  const ekey=(u,v)=>u<v?u+","+v:v+","+u;
  function graph(n,edges){
    const G=Array.from({length:n},()=>[]);
    for(const [u,v] of edges){check(u!==v&&u>=0&&v>=0&&u<n&&v<n&&!G[u].includes(v),"not simple");G[u].push(v);G[v].push(u)}
    const D=G.map((_,r)=>{const d=G.map(()=>-1),q=[r];d[r]=0;for(let i=0;i<q.length;i++)for(const v of G[q[i]])if(d[v]<0){d[v]=d[q[i]]+1;q.push(v)}check(q.length===n,"not connected");return d});
    return {G,D,edges};
  }
  function model(n,edges,r,A,audit=false){
    const {G,D}=graph(n,edges);check(G.every(a=>a.length>=2),"expected connected core");check(A.includes(r),"reference missing");
    const B=range(0,n-1).filter(v=>G[v].length!==2||v===r),bs=new Set(B),used=new Set(),paths=[],loc=G.map(()=>null);
    for(const v of B){loc[v]={branch:v,thread:-1,x:0};for(const w of G[v]){
      if(used.has(ekey(v,w)))continue;
      const p=[v,w];used.add(ekey(v,w));
      while(!bs.has(p[p.length-1])){
        const u=p[p.length-1],z=G[u].find(x=>x!==p[p.length-2]);check(!used.has(ekey(u,z)),"thread repeats edge");used.add(ekey(u,z));p.push(z)
      }
      const j=paths.length;paths.push(p);
      for(let x=1;x+1<p.length;x++){check(!loc[p[x]],"interior repeats");loc[p[x]]={thread:j,x}}
    }}
    check(used.size===edges.length&&loc.every(Boolean),"thread partition");
    const S=new Set(A),R=new Set(B.filter(v=>S.has(v)));
    for(const p of paths){
      const L=p.length-1,H=Math.max(1,Math.floor(L/2));
      for(let start=0;start<L;start+=H){
        const a=range(start,Math.min(L,start+H)).filter(x=>S.has(p[x]));
        for(const x of a.length<=3?a:[a[0],a[1],a[a.length-1]])R.add(p[x]);
      }
    }
    const marks=[r,...[...R].filter(v=>v!==r).sort((a,b)=>a-b)];
    const prof=v=>marks.slice(1).map(s=>D[v][s]-D[v][r]);
    const profiles=G.map((_,v)=>prof(v)),keys=profiles.map(x=>x.join(","));
    if(audit)for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)check((keys[u]===keys[v])===A.every(s=>D[u][s]-D[u][r]===D[v][s]-D[v][r]),"compression changed anchor equivalence");
    function lines(j,s){
      const p=paths[j],L=p.length-1;
      return {base:[[1,D[p[0]][s]],[-1,L+D[p[L]][s]]],kink:loc[s].thread===j?loc[s].x:null};
    }
    const P=[],at=G.map(()=>-1);
    function add(p){
      p.id=P.length;P.push(p);
      for(const t of range(p.l,p.h)){
        const v=vertex(p,t);check(at[v]<0,"overlap query pieces");at[v]=p.id;
        if(audit){check(D[r][v]===t,"radial coordinate");check(p.m.every((a,k)=>a*t+p.b[k]===profiles[v][k]),"anchor affine formula")}
      }
    }
    function vertex(p,t){return p.thread<0?p.branch:paths[p.thread][p.a*t+p.c]}
    for(const v of B)add({thread:-1,branch:v,a:0,c:0,l:D[r][v],h:D[r][v],m:profiles[v].map(()=>0),b:profiles[v]});
    for(let j=0;j<paths.length;j++){
      const p=paths[j],L=p.length-1;if(L<2)continue;
      const ls=marks.map(s=>lines(j,s)),cuts=new Set([1,L]);
      for(const z of ls){
        const all=z.kink===null?z.base:z.base.concat([[1,-z.kink],[-1,z.kink]]);
        for(let i=0;i<all.length;i++)for(let k=i+1;k<all.length;k++)if(all[i][0]!==all[k][0]){
          const cut=Math.floor((all[k][1]-all[i][1])/(all[i][0]-all[k][0]))+1;if(1<cut&&cut<L)cuts.add(cut);
        }
      }
      const cs=[...cuts].sort((a,b)=>a-b);
      for(let k=0;k+1<cs.length;k++){
        const lo=cs[k],hi=cs[k+1]-1;
        const chosen=ls.map(z=>{
          const a=z.kink===null?z.base:z.base.concat([lo<=z.kink?[-1,z.kink]:[1,-z.kink]]);
          return a.reduce((u,v)=>u[0]*lo+u[1]<=v[0]*lo+v[1]?u:v)
        });
        const [a,b]=chosen[0],m=chosen.slice(1).map(([z])=>(z-a)*a);
        const bs=chosen.slice(1).map(([z,w],i)=>w-b-m[i]*b);
        check(m.every(z=>z===0||z===-2),"bad normalized radial slope");
        add({thread:j,a,c:-a*b,l:Math.min(a*lo+b,a*hi+b),h:Math.max(a*lo+b,a*hi+b),m,b:bs});
      }
    }
    check(at.every(i=>i>=0),"missing query vertex");
    const F=new Set();
    for(const [u,v] of edges)if(Math.abs(D[r][u]-D[r][v])===1&&keys[u]===keys[v]){F.add(u);F.add(v)}
    const groups=new Map();
    for(const u of F){if(!groups.has(keys[u]))groups.set(keys[u],[]);groups.get(keys[u]).push(u)}
    const cover=[],chains=[];
    const before=(u,v)=>u!==v&&D[r][u]+D[u][v]===D[r][v];
    for(const group of groups.values()){
      const a=group.sort((u,v)=>D[r][u]-D[r][v]||u-v),dp=a.map(()=>1),pred=a.map(()=>-1);
      for(let i=0;i<a.length;i++)for(let j=0;j<i;j++)if(before(a[j],a[i])&&dp[j]+1>dp[i]){dp[i]=dp[j]+1;pred[i]=j}
      let z=dp.indexOf(dp.reduce((a,b)=>Math.max(a,b),0)),ch=[];while(z>=0){ch.push(a[z]);z=pred[z]}
      const c=new Set(ch);chains.push(ch.slice().reverse());cover.push(...a.filter(u=>!c.has(u)));
    }
    const tau=cover.length,C=new Set(cover),Q=[],qs=new Set(),stats={fixed:0,adjacent:0,nonflat:0,cover:0,points:0};
    function moving(p,shift=0){return {thread:p.thread,branch:p.branch,a:p.a,c:p.c+p.a*shift,ra:1,rc:shift}}
    function fixed(v){const l=loc[v];return {thread:l.thread,branch:l.branch,a:0,c:l.x,ra:0,rc:D[r][v]}}
    function qv(q,t){return q.thread<0?q.branch:paths[q.thread][q.a*t+q.c]}
    function scenario(q1,q2,l,h,kind){
      if(l>h)return;
      const key=JSON.stringify([q1,q2,l,h]);if(qs.has(key))return;qs.add(key);
      const X=[];
      for(let t=l;t<=h;t++){
        const u=qv(q1,t),v=qv(q2,t);check(u!==undefined&&v!==undefined,"scenario coordinate outside thread");
        if(u!==v&&keys[u]===keys[v]){
          if(X.length&&X[X.length-1][1]===t-1)X[X.length-1][1]=t;else X.push([t,t]);
        }
      }
      if(!X.length)return;
      check(X.length<=2,"static line unexpectedly fragmented");Q.push({q1,q2,l,h,X,kind});
      stats[kind]++;stats.points+=X.reduce((z,[a,b])=>z+b-a+1,0);
    }
    function fixTo(u,p,kind){scenario(fixed(u),moving(p),p.l,p.h,kind)}
    for(const p of P)if(p.l<p.h)scenario(moving(p),moving(p,1),p.l,p.h-1,"adjacent");
    for(const [u,v] of edges)if(at[u]!==at[v])scenario(fixed(u),fixed(v),0,0,"adjacent");
    for(const p of P)if(p.l===p.h)for(const z of P)fixTo(vertex(p,p.l),z,"fixed");
    for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++){
      const p=P[i],z=P[j];if(p.l===p.h||z.l===z.h)continue;
      const k=p.m.findIndex((a,k)=>a||z.m[k]);if(k<0)continue;
      const a=p.m[k],b=z.m[k],x=p.b[k],y=z.b[k];
      if((x-y)%2)continue;
      if(a&&b){const shift=(y-x)/2;scenario(moving(p),moving(z,shift),Math.max(p.l,z.l-shift),Math.min(p.h,z.h-shift),"nonflat")}
      else if(a){const t=(x-y)/2;if(p.l<=t&&t<=p.h)fixTo(vertex(p,t),z,"nonflat")}
      else{const t=(y-x)/2;if(z.l<=t&&t<=z.h)fixTo(vertex(z,t),p,"nonflat")}
    }
    for(const u of cover)for(const p of P)fixTo(u,p,"cover");
    if(audit){
      const seen=new Set();
      for(const q of Q)for(const [a,b] of q.X)for(let t=a;t<=b;t++)seen.add(ekey(qv(q.q1,t),qv(q.q2,t)));
      for(const [u,v] of edges)if(keys[u]===keys[v])check(seen.has(ekey(u,v)),"uncovered equal adjacent pair");
      for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(keys[u]===keys[v]&&!before(u,v)&&!before(v,u))check(seen.has(ekey(u,v)),"uncovered incomparable pair");
      for(const a of groups.values())for(const u of a)for(const v of a)if(u!==v&&!before(u,v)&&!before(v,u))check(C.has(u)||C.has(v),"invalid chain cover");
    }
    return {n,G,D,edges,r,A,marks,paths,loc,P,F:[...F],cover,chains,tau,Q,stats,qv};
  }
  const plus=(x,y)=>x.map((a,i)=>a+y[i]),minus=(x,y)=>x.map((a,i)=>a-y[i]),neg=x=>x.map(a=>-a);
  function routeChoices(M,q,mt,parity){
    const qa=q.thread<0?[[q.branch,[0,0,0]]]:[[M.paths[q.thread][0],[q.a,0,q.c]],[M.paths[q.thread].at(-1),[-q.a,0,M.paths[q.thread].length-1-q.c]]];
    const ma=mt.thread<0?[[mt.branch,[0,0,0]]]:[[M.paths[mt.thread][0],[0,2,parity]],[M.paths[mt.thread].at(-1),[0,-2,M.paths[mt.thread].length-1-parity]]];
    const base=qa.flatMap(([u,x])=>ma.map(([v,y])=>plus(plus(x,y),[0,0,M.D[u][v]])));
    if(q.thread<0||q.thread!==mt.thread)return [{lines:base,cond:[]}];
    const z=[q.a,-2,q.c-parity];
    return [{lines:base.concat([z]),cond:[neg(z)]},{lines:base.concat([neg(z)]),cond:[z]}];
  }
  function localPieces(M,Q,mt,parity){
    const out=[],seen=new Set(),diff=[Q.q1.ra-Q.q2.ra,0,Q.q1.rc-Q.q2.rc];
    for(const U of routeChoices(M,Q.q1,mt,parity))for(const V of routeChoices(M,Q.q2,mt,parity))for(const x of U.lines)for(const y of V.lines){
      const eq=minus(minus(x,y),diff),ineq=U.cond.concat(V.cond,U.lines.map(z=>minus(x,z)),V.lines.map(z=>minus(y,z)),[eq,neg(eq)]);
      const low=[[0,Q.l]],high=[[0,Q.h]],unary=[];let ok=true;
      for(const [a,b,c] of ineq){
        check(Math.abs(a)<=2&&b%2===0,"non-unary endpoint or bad slope");
        if(a===0){if(b===0){if(c>0){ok=false;break}}else unary.push([b,c]);continue}
        check(Number.isInteger(-b/a),"fractional endpoint slope");
        if(a>0)high.push([-b/a,Math.floor(-c/a)]);else low.push([-b/a,Math.ceil(-c/a)]);
      }
      if(!ok)continue;
      const canon=a=>uniq(a.map(z=>z.join(","))).sort().map(z=>z.split(",").map(Number));
      const p={low:canon(low),high:canon(high),unary:canon(unary)},key=JSON.stringify(p);
      if(!seen.has(key)){seen.add(key);out.push(p)}
    }
    return out;
  }
  function contains(ps,t,w){return ps.some(p=>p.unary.every(([a,b])=>a*w+b<=0)&&p.low.every(([a,b])=>a*w+b<=t)&&p.high.every(([a,b])=>a*w+b>=t))}
  function literal(M,S){return new Set(range(0,M.n-1).map(v=>S.map(s=>M.D[v][s]-M.D[v][M.r]).join(","))).size===M.n}
  function scenariosResolve(M,S){
    for(const Q of M.Q)for(const [a,b] of Q.X)for(let t=a;t<=b;t++){
      const u=M.qv(Q.q1,t),v=M.qv(Q.q2,t);if(S.every(s=>M.D[u][s]-M.D[v][s]===M.D[u][M.r]-M.D[v][M.r]))return false;
    }
    return true;
  }
  return {graph,model,localPieces,contains,literal,scenariosResolve,range};
}
function regression(){
  const lib=createFlatDRSLibrary(),stats={graphs:0,profiles:0,sets:0,scenarios:0,points:0,localChecks:0,maxTau:0,flatNoCover:0,positiveCover:0};
  let seed=20261215;const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n},pick=(n,k)=>{let a=lib.range(0,n-1);for(let i=0;i<k;i++){let j=i+rand(n-i);[a[i],a[j]]=[a[j],a[i]]}return a.slice(0,k)};
  function verify(n,E,anchors,r,full){
    const M=lib.model(n,E,r,anchors,true);stats.graphs++;stats.profiles+=M.P.length;stats.scenarios+=M.Q.length;stats.points+=M.stats.points;stats.maxTau=Math.max(stats.maxTau,M.tau);
    if(M.F.length&&!M.tau)stats.flatNoCover++;if(M.tau)stats.positiveCover++;
    const subsets=full?lib.range(0,(1<<n)-1).map(mask=>lib.range(0,n-1).filter(i=>mask>>i&1)):lib.range(0,49).map(()=>pick(n,rand(Math.min(8,n))+1));
    for(const a of subsets){const S=[...new Set(anchors.concat(a))];if(lib.literal(M,S)!==lib.scenariosResolve(M,S))throw Error("scenario theorem mismatch");stats.sets++}
    for(const Q of M.Q){
      const types=M.paths.map((p,j)=>({thread:j})).concat(M.loc.filter(z=>z.thread<0));
      for(const mt of types)for(const p of mt.thread<0?[0]:[0,1]){
        const ws=mt.thread<0?[0]:lib.range(Math.ceil((1-p)/2),Math.floor((M.paths[mt.thread].length-2-p)/2));
        if(!ws.length)continue;
        const ps=lib.localPieces(M,Q,mt,p);
        for(const w of ws)for(let t=Q.l;t<=Q.h;t++){
          const s=mt.thread<0?mt.branch:M.paths[mt.thread][2*w+p],u=M.qv(Q.q1,t),v=M.qv(Q.q2,t);
          const want=M.D[u][s]-M.D[v][s]===M.D[u][M.r]-M.D[v][M.r];
          if(lib.contains(ps,t,w)!==want)throw Error("local route mismatch "+JSON.stringify({n,E,anchors,r,Q,mt,p,w,t,want,ps}));
          stats.localChecks++;
        }
      }
    }
  }
  for(let n=3;n<=18;n++){
    let E=lib.range(0,n-1).map(i=>[i,(i+1)%n]);for(let a=1;a<=Math.floor(n/2);a++){verify(n,E,[0,a],0,n<=7);let M=lib.model(n,E,0,[0,a],true);if(M.tau)throw Error("cycle flat chains theorem")}
  }
  for(let trial=0;trial<80;trial++){
    let b=3+rand(5),n=b,E=lib.range(0,b-1).map(i=>[i,(i+1)%b]),keys=new Set(E.map(([u,v])=>[Math.min(u,v),Math.max(u,v)].join(",")));
    for(let j=0;j<rand(5);j++){let [u,v]=pick(b,2),k=[Math.min(u,v),Math.max(u,v)].join(",");if(!keys.has(k)){keys.add(k);E.push([u,v])}}
    E=E.flatMap(([u,v])=>{let a=[],L=1+rand(4);for(let j=1;j<L;j++){a.push([u,n]);u=n++}a.push([u,v]);return a});
    const A=pick(n,1+rand(Math.min(5,n)));verify(n,E,A,A[0],n<=7);
  }
  return stats;
}
module.exports={...createFlatDRSLibrary(),regression};
if(require.main===module)console.log(JSON.stringify(regression(),null,2));

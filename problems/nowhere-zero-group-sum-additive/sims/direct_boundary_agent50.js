"use strict";
// Exact finite-abelian-group diagnostic for the direct boundary forest construction.
function directBoundaryDiagnostic(){
  "use strict";
  let seed=501206203;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n},shuffle=xs=>{let a=xs.slice();for(let i=a.length-1;i>0;i--){let j=rnd(i+1);[a[i],a[j]]=[a[j],a[i]]}return a};
  const stats={boundary:0,free:0,groups:0,rootNoChild:0,rootChild:0,guardedFree:0,guardedLeaf:0,maxDegreeAtLeast3:0,maxDegreeAtMost2:0,edgeChecks:0,maxFinalForbidden:0};
  const assert=(b,msg)=>{if(!b)throw Error(msg)};
  function group(moduli){
    const q=moduli.reduce((a,b)=>a*b,1);
    function op(a,b,sgn){let c=0,k=1;for(const m of moduli){c+=k*((a%m+sgn*(b%m)+m)%m);a=Math.floor(a/m);b=Math.floor(b/m);k*=m}return c}
    return {q,add:(a,b)=>op(a,b,1),sub:(a,b)=>op(a,b,-1)};
  }
  function fixture(n,type){
    const c=Array(n).fill(0),edges=[],seen=new Set();
    function link(u,v){if(u===v)return;let k=[Math.min(u,v),Math.max(u,v)].join(",");if(!seen.has(k)){seen.add(k);edges.push([u,v])}}
    if(type===0||type===1){for(let i=1;i<n;i++){c[i]=type===1?((i===n-1&&n%2===1)?2:i%2):i%2;link(i-1,i)}if(type===1&&n>=3)link(0,n-1);}
    else if(type===2){for(let i=0;i<n;i++)c[i]=i%3;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(c[i]!==c[j])link(i,j)}
    else {for(let i=1;i<n;i++){const j=rnd(i);c[i]=(c[j]+1+rnd(2))%3;link(i,j)}for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(c[i]!==c[j]&&rnd(5)===0)link(i,j)}
    return {c,edges};
  }
  function solve(g,c,internal,external){
    const {q,add,sub}=g,n=c.length,E=internal.concat(external),U=Array.from({length:n},(_,i)=>i),w=Array(n).fill(0),lab=Array(E.length).fill(null),adj=Array.from({length:n},()=>[]),ex=Array.from({length:n},()=>[]);
    for(let i=0;i<internal.length;i++){const [u,v]=E[i];assert(c[u]!==c[v],"improper input");adj[u].push([v,i]);adj[v].push([u,i])}
    for(let i=internal.length;i<E.length;i++)ex[E[i][0]].push(i);
    const roots=U.filter(u=>ex[u].length>0),privateEdges=new Set(roots.map(u=>ex[u][0]));
    function assign(i,x){assert(lab[i]===null&&x>0&&x<q,"invalid edge assignment");lab[i]=x;for(const v of E[i])if(v<n)w[v]=add(w[v],x)}
    function nonzero(forbid){const x=Array.from({length:q-1},(_,i)=>i+1).find(x=>!forbid.has(x));assert(x!==undefined,"free edge exhausted");return x}
    function forest(seeds,forced=[]){
      const parent=Array(n).fill(-1),pe=Array(n).fill(-1),dist=Array(n).fill(-1),queue=[];
      for(const r of seeds){dist[r]=0;queue.push(r)}
      for(const [u,v,i] of forced){assert(dist[u]===0&&dist[v]<0,"bad forced edge");dist[v]=1;parent[v]=u;pe[v]=i;queue.push(v)}
      for(let j=0;j<queue.length;j++){let v=queue[j];for(const [u,i] of adj[v])if(dist[u]<0){dist[u]=dist[v]+1;parent[u]=v;pe[u]=i;queue.push(u)}}
      assert(queue.length===n,"disconnected fixture");return {parent,pe,dist,queue};
    }
    function leaf(v,pe,P,guard=null){
      const p=E[pe][0]===v?E[pe][1]:E[pe][0];
      const opts=P.map(t=>sub(t,w[v])).filter(x=>x!==0&&(guard===null||add(w[p],x)!==guard));
      assert(opts.length>0,"palette exhausted");assign(pe,opts[rnd(opts.length)]);assert(P.includes(w[v]),"palette target");
    }
    if(roots.length){
      stats.boundary++;
      const p=shuffle(Array.from({length:q-1},(_,i)=>i+1)).slice(0,3),rest=shuffle(Array.from({length:q},(_,i)=>i).filter(x=>!p.includes(x)));
      const P=p.map((t,i)=>[t,rest[2*i],rest[2*i+1]]);
      const {parent,pe,dist}=forest(roots),tree=new Set(pe.filter(i=>i>=0)),children=Array(n).fill(0);
      for(const v of U)if(parent[v]>=0)children[parent[v]]++;
      const free=Array.from({length:E.length},(_,i)=>i).filter(i=>!tree.has(i)&&!privateEdges.has(i)),last=Array(n).fill(-1);
      for(const i of free)for(const v of E[i])if(v<n&&ex[v].length&&children[v]===0)last[v]=i;
      for(const r of roots)if(children[r]===0)stats.rootNoChild++;else stats.rootChild++;
      for(const i of free){let f=new Set();for(const v of E[i])if(v<n&&last[v]===i){f.add(sub(p[c[v]],w[v]));stats.guardedFree++}assign(i,nonzero(f))}
      const rem=children.slice();
      for(const v of U.filter(v=>pe[v]>=0).sort((a,b)=>dist[b]-dist[a])){
        let r=parent[v],guard=null;if(ex[r].length&&rem[r]===1){guard=p[c[r]];stats.guardedLeaf++}
        leaf(v,pe[v],P[c[v]],guard);rem[r]--;
      }
      for(const r of roots){const x=sub(p[c[r]],w[r]);assert(x!==0,"private edge zero");assign(ex[r][0],x)}
      for(const r of roots)assert(w[r]===p[c[r]],"boundary weight mismatch");
      for(const v of U)assert(P[c[v]].includes(w[v]),"boundary palette mismatch");
    }else{
      stats.free++;
      assert(q>=11&&n>=3,"bad boundary-free size");
      let r=U.find(v=>adj[v].length>=3),a,b,ea,eb;
      if(r!==undefined){stats.maxDegreeAtLeast3++;let same=new Map();for(const [v,i] of adj[r]){if(same.has(c[v])){[a,ea]=same.get(c[v]);b=v;eb=i;break}same.set(c[v],[v,i])}assert(a!==undefined,"no same-color pair")}
      else{stats.maxDegreeAtMost2++;r=U.find(v=>adj[v].length===2);assert(r!==undefined,"no degree-two vertex");[[a,ea],[b,eb]]=adj[r]}
      const {pe,dist}=forest([r],[[r,a,ea],[r,b,eb]]),tree=new Set(pe.filter(i=>i>=0));
      const vals=shuffle(Array.from({length:q},(_,i)=>i)),P=[vals.slice(0,2),vals.slice(2,4),vals.slice(4,6)],H=[...P[c[b]],vals[6]];
      for(let i=0;i<E.length;i++)if(!tree.has(i))assign(i,1+rnd(q-1));
      for(const v of U.filter(v=>v!==r&&v!==a&&v!==b).sort((a,b)=>dist[b]-dist[a]))leaf(v,pe[v],P[c[v]]);
      leaf(b,eb,H,w[a]);assert(w[r]!==w[a],"shared-edge offset conflict");
      const f=new Set();for(const [v] of adj[r])if(v!==a)f.add(sub(w[v],w[r]));for(const [v] of adj[a])if(v!==r)f.add(sub(w[v],w[a]));
      assert(f.size<=9,"forbidden count");stats.maxFinalForbidden=Math.max(stats.maxFinalForbidden,f.size);
      assign(ea,nonzero(f));
    }
    assert(lab.every(x=>x!==null&&x!==0),"incomplete");
    const actual=Array(n).fill(0);
    for(let i=0;i<E.length;i++)for(const v of E[i])if(v<n)actual[v]=add(actual[v],lab[i]);
    assert(actual.every((x,v)=>x===w[v]),"actual unsigned sum mismatch");
    for(const [u,v] of internal){stats.edgeChecks++;assert(actual[u]!==actual[v],"improper final label")}
  }
  const groups=[[9],[3,3],[10],[11],[12],[2,6],[13],[15],[16],[2,2,2,2],[4,4],[17],[19],[21],[27],[3,3,3],[31]];
  for(const ms of groups){const g=group(ms);stats.groups++;for(let t=0;t<400;t++){let n=1+rnd(29),type=t%4;if(n<=2&&type===1)type=0;let {c,edges}=fixture(n,type),external=[],roots=Array.from({length:n},(_,i)=>i).filter(()=>rnd(4)===0);if(!roots.length)roots=[rnd(n)];for(const u of roots){const d=1+rnd(4);for(let i=0;i<d;i++)external.push([u,n+i])}solve(g,c,edges,external);if(g.q>=11){n=3+rnd(35);({c,edges}=fixture(n,type));solve(g,c,edges,[])}}}
  return stats;
}
console.log(JSON.stringify(directBoundaryDiagnostic()));

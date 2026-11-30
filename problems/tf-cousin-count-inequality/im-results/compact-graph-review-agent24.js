"use strict";
// Agent 24: exhaustive graph certificate; no dependencies. Run: node compact-graph-review-agent24.js
function verify(){
  const assert=(x,m)=>{if(!x)throw Error(m)};
  const graph=n=>Array.from({length:n},()=>new Set());
  function edge(G,u,v){assert(u!==v,"loop");G[u].add(v);G[v].add(u)}
  function connected(G){let seen=new Set([0]),q=[0];for(const u of q)for(const v of G[u])if(!seen.has(v)){seen.add(v);q.push(v)}return seen.size===G.length}
  function bipartite(G){let c=Array(G.length).fill(-1);for(let i=0;i<G.length;i++)if(c[i]<0){c[i]=0;let q=[i];for(const u of q)for(const v of G[u]){if(c[v]<0){c[v]=1-c[u];q.push(v)}else if(c[v]===c[u])return false}}return true}
  function reduced(G){return new Set(G.map(N=>[...N].sort((a,b)=>a-b).join(","))).size===G.length}
  function valid(G){return connected(G)&&!bipartite(G)&&reduced(G)&&G.every((N,u)=>!N.has(u)&&[...N].every(v=>G[v].has(u)))}
  function cover(G){let B=graph(2*G.length);for(let u=0;u<G.length;u++)for(const v of G[u])edge(B,2*u,2*v+1);return B}
  function refine(G){let c=G.map(()=>0);while(true){let k=G.map((N,u)=>[c[u],...[...N].map(v=>c[v]).sort((a,b)=>a-b)].join(","));let m=new Map();let d=k.map(x=>{if(!m.has(x))m.set(x,m.size);return m.get(x)});if(new Set(c).size===m.size)return d;c=d}}
  function automorphisms(G){assert(connected(G),"disconnected");let c=refine(G),N=G.map((S,u)=>{let M=new Map();for(const v of S){assert(!M.has(c[v]),"nonunique neighbor color at "+u);M.set(c[v],v)}return M});let out=[];
    for(let root=0;root<G.length;root++)if(c[root]===c[0]){
      let p=Array(G.length).fill(-1),q=[0],used=new Set([root]),ok=true;p[0]=root;
      for(const u of q){if(N[u].size!==N[p[u]].size){ok=false;break}for(const [col,v] of N[u]){let w=N[p[u]].get(col);if(w===undefined||(p[v]>=0&&p[v]!==w)||(p[v]<0&&used.has(w))){ok=false;break}if(p[v]<0){p[v]=w;used.add(w);q.push(v)}}if(!ok)break}
      if(ok){assert(q.length===G.length&&used.size===G.length,"not bijective");assert(G.every((S,u)=>[...S].every(v=>G[p[u]].has(p[v]))),"not automorphism");out.push(p)}
    }
    return {out,colors:new Set(c).size}
  }
  const compose=(a,b)=>b.map(x=>a[x]);
  const inverse=p=>{let q=[];p.forEach((v,i)=>q[v]=i);return q};
  const key=p=>p.join(",");
  const commuting=(a,b)=>a.every((v,i)=>a[b[i]]===b[v]);
  function quotient(B,p){let ids=Array(B.length).fill(-1),n=0;for(let i=0;i<B.length;i++)if(ids[i]<0){assert(p[i]!==i&&p[p[i]]===i,"not polarity");ids[i]=ids[p[i]]=n++}let G=graph(n);for(let i=0;i<B.length;i++)for(const j of B[i])edge(G,ids[i],ids[j]);assert(valid(G),"invalid quotient");let lifted=cover(G);assert(B.every((N,u)=>[...N].every(v=>lifted[2*ids[u]+u%2].has(2*ids[v]+v%2))),"cover mismatch");return G}
  function check(name,G,expected){assert(valid(G),name+" invalid");let B=cover(G),{out,colors}=automorphisms(B),deck=B.map((_,i)=>i^1),ordinary=out.filter(p=>commuting(p,deck)).length/2;
    let pol=out.filter(p=>p[0]%2===1&&p.every((v,i)=>p[v]===i&&!B[i].has(v))),remaining=new Set(pol.map(key)),hist=[];
    for(const p of pol)if(remaining.has(key(p))){let orb=new Set(out.map(a=>key(compose(a,compose(p,inverse(a))))));for(const k of orb){assert(remaining.has(k),"orbit overlap");remaining.delete(k)}quotient(B,p);hist.push(orb.size)}
    assert(!remaining.size,"uncovered polarities");let result={name,vertices:G.length,edges:G.reduce((s,N)=>s+N.size,0)/2,colors,coverAut:out.length,ordinary,polarities:pol.length,cousins:hist.length,orbitSizes:hist.sort((a,b)=>a-b)};
    assert(expected.every((v,i)=>v===[result.vertices,result.coverAut,result.ordinary,result.cousins][i]),JSON.stringify(result));return result
  }
  const J32=v=>((v&5)<<1)|((v&10)>>1);
  const mul32=(a,b)=>((a&16)^(b&16))|((a&15)^((a&16)?J32(b&15):b&15));
  const J16=v=>v^((v&4)?1:0);
  const mul16=(a,b)=>((a&8)^(b&8))|((a&7)^((a&8)?J16(b&7):b&7)^((a&b&8)?2:0));
  const sigma16=a=>(a&8)|J16(a&7)^((a&8)?2:0);
  function lift(n,order,edges,mul,sigma){let G=graph(n*order);for(const [i,j,g] of edges)for(let h=0;h<order;h++)edge(G,i*order+h,j*order+sigma(mul(h,g)));return G}
  function twist(G,order,mul,t){let Y=graph(G.length);for(let u=0;u<G.length;u++)for(const v of G[u])edge(Y,u,Math.floor(v/order)*order+mul(t,v%order));return Y}
  let original=Array.from({length:5},(_,i)=>[i,(i+1)%5,0]);original.push([0,2,1],[0,3,4],[1,3,16]);let next=5;for(let i=0;i<5;i++){let prev=i;for(let j=0;j<=i;j++){original.push([prev,next,0]);prev=next++}}
  let compact32=[[0,1,1],[0,3,0],[0,4,4],[0,5,0],[1,2,16],[1,5,0],[2,3,0],[3,4,0],[3,5,0]];
  let compact16=[[0,1,4],[0,4,0],[1,2,8],[1,3,0],[1,4,0],[2,3,0],[3,4,0],[4,5,0]];
  return [
    check("original order-32 twist",twist(lift(20,32,original,mul32,x=>x),32,mul32,16),[640,64,8,11]),
    check("compact order-32 twist",twist(lift(6,32,compact32,mul32,x=>x),32,mul32,16),[192,64,8,11]),
    check("compact order-16 twisted matching",lift(6,16,compact16,mul16,sigma16),[96,32,4,5])
  ];
}
console.log(JSON.stringify(verify(), null, 2));

// Agent20: finite regression for Helly-signature core (node, no dependencies)
function run() {
  const assert=(p,m)=>{if(!p)throw Error(m)};
  let seed=20261204;
  const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
  const bits=n=>Array.from({length:n},(_,i)=>i);
  const pop=x=>{let n=0;while(x){x&=x-1n;n++}return n};
  const sub=(a,b)=>(a&b)===a;
  function triple(n,edges){
    const U=(1<<n)-1;
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++){
      const a=1<<i,b=1<<j,c=1<<k;
      let z=U;
      for(const e of edges)if(((e&a)&&(e&b))||((e&a)&&(e&c))||((e&b)&&(e&c)))z&=e;
      if(!z)return [i,j,k];
    }return null;
  }
  function bruteHelly(n,edges){
    const es=[...new Set(edges)].filter(Boolean);
    function rec(start,chosen,z){
      if(chosen.length&&!z)return false;
      for(let j=start;j<es.length;j++)if(chosen.every(e=>e&es[j])&&!rec(j+1,[...chosen,es[j]],z&es[j]))return false;
      return true;
    }return rec(0,[],(1<<n)-1);
  }
  let hypergraphs=0,nonHelly=0,persistence=0;
  function checkHyper(n,es){
    const w=triple(n,es);
    assert(!w===bruteHelly(n,es),"Helly mismatch");
    hypergraphs++;
    if(w){
      nonHelly++;const W=w.reduce((z,i)=>z|(1<<i),0);
      for(let keep=0;keep<(1<<n);keep++)if((keep&W)===W){
        let t=0;const map=bits(n).filter(i=>keep&(1<<i));
        const rs=es.map(e=>map.reduce((z,i,j)=>z+((e>>i&1)<<j),0));
        assert(triple(map.length,rs),"persistence");persistence++;
      }
    }
  }
  for(let f=0;f<256;f++)checkHyper(3,bits(8).filter(i=>f>>i&1));
  for(let t=0;t<2000;t++){let n=3+rand(4);checkHyper(n,bits(1+rand(13)).map(()=>rand(1<<n)))}
  const minD=d=>[...new Set(d)].filter(a=>!d.some(b=>a!==b&&sub(b,a)));
  function hits(d,nv){return [...bits(2*nv).map(i=>d.reduce((z,s,j)=>z+((s&(1n<<BigInt(i^1)))?0:1<<j),0)),(1<<d.length)-1]}
  function findCore(ds,nv){
    const w=B=>{for(const d of ds){const R=d.filter(x=>!B.includes(x)),q=triple(R.length,hits(R,nv));if(q)return q.map(i=>R[i])}return null};
    const go=(B,b)=>{let q=w(B);if(!q)return B;if(!b)return null;for(const x of q){let a=go([...B,x],b-1);if(a)return a}return null};
    let B=null;for(let i=0;!B;i++)B=go([],i);return B
  }
  function sat2(n,clauses){
    const R=bits(2*n).map(i=>bits(2*n).map(j=>i===j));
    for(const [a,b] of clauses){R[a][b^1]=true;R[b][a^1]=true}
    for(let k=0;k<2*n;k++)for(let i=0;i<2*n;i++)if(R[i][k])for(let j=0;j<2*n;j++)if(R[k][j])R[i][j]=true;
    return bits(n).every(i=>!R[2*i][2*i+1]||!R[2*i+1][2*i]);
  }
  function coreSat(ds,nv,B){
    for(let j=0;j<(1<<B.length);j++){
      const J=B.filter((_,i)=>j>>i&1),C=[[2*nv+1,2*nv+1]];
      for(const b of J)for(let l=0;l<2*nv;l++)if(b&(1n<<BigInt(l)))C.push([l^1,l^1]);
      for(const d of ds)if(!d.some(s=>J.includes(s))){
        const a=hits(d.filter(s=>!B.includes(s)),nv);
        for(let l=0;l<a.length;l++)for(let k=l;k<a.length;k++)if(!(a[l]&a[k]))C.push([l,k]);
      }
      if(sat2(nv+1,C))return true;
    }return false;
  }
  function exact(ds,nv){
    for(let x=0;x<(1<<nv);x++){
      const o=bits(nv).reduce((z,i)=>z|(1n<<BigInt(2*i+((x>>i)&1))),0n);
      if(ds.every(d=>d.some(s=>sub(s,o))))return true;
    }return false;
  }
  let instances=0,yes=0,positiveCore=0,maxEta=0;
  for(let t=0;t<600;t++){
    const nv=3+rand(3),pool=[...new Set(bits(8).map(()=>bits(nv).reduce((z,i)=>{const a=rand(3);return a<2?z|(1n<<BigInt(2*i+a)):z},0n)))];
    const ds=bits(1+rand(6)).map(()=>minD(pool.filter(()=>rand(3)!==0)));
    const U=[...new Set(ds.flat())],B=findCore(ds,nv);
    let brute=U.length;
    for(let f=0;f<(1<<U.length);f++){
      let b=U.filter((_,i)=>f>>i&1);if(b.length>=brute)continue;
      if(ds.every(d=>{let R=d.filter(x=>!b.includes(x));return !triple(R.length,hits(R,nv))}))brute=b.length;
    }
    assert(B.length===brute,"minimum core mismatch");
    const e=exact(ds,nv);assert(coreSat(ds,nv,B)===e,"decision mismatch");
    instances++;yes+=Number(e);positiveCore+=Number(!!B.length);maxEta=Math.max(maxEta,B.length);
  }
  // Deliberately non-Helly three singleton signature requirements.
  const special=[[1n,4n,16n]];
  assert(findCore(special,3).length===1,"explicit non-Helly core");
  assert(coreSat(special,3,findCore(special,3))===true,"explicit non-Helly solution");
  function graphTest(m,independent){
    const n=10,L=3*m+10,V=n+L,U=(1n<<BigInt(V))-1n;
    const mask=i=>1n<<BigInt(i),tail=U^((1n<<10n)-1n);
    const edges=[];
    for(let i=0;i<5;i++){
      for(let j=0;j<3;j++)edges.push([2*i,2*i+1]);
      edges.push([2*i+1,2*((i+1)%5)]);
    }
    for(let j=0;j<L;j++)for(let r=0;r<2;r++)edges.push([j===0?0:9+j,10+j]);
    const all=new Set([0n,U]);
    for(let i=0;i<5;i++)for(let len=1;len<5;len++){
      let s=0n;for(let j=0;j<len;j++){const b=(i+j)%5;s|=mask(2*b)|mask(2*b+1)}
      if(s&1n)s|=tail;all.add(s)
    }
    for(let p=0;p<L;p++){let s=U^((1n<<BigInt(10+p))-1n);all.add(s);all.add(U^s)}
    const cuts=[...all];
    function components(H,removed=[]){
      const adj=bits(V).map(()=>[]);
      for(let i=0;i<edges.length;i++)if(!removed.includes(i)){
        const [a,b]=edges[i];if(!(H&mask(a))&&!(H&mask(b))){adj[a].push(b);adj[b].push(a)}
      }
      let todo=U^H;const cs=[];
      while(todo){
        const root=bits(V).find(i=>todo&mask(i));let Q=[root],C=mask(root);todo^=C;
        while(Q.length)for(const v of adj[Q.pop()])if(todo&mask(v)){todo^=mask(v);C|=mask(v);Q.push(v)}
        cs.push(C)
      }return cs;
    }
    if(independent){
      const A=new Set();
      const sets=[[],...bits(edges.length).map(i=>[i])];
      for(let i=0;i<edges.length;i++)for(let j=i+1;j<edges.length;j++)sets.push([i,j]);
      for(const r of sets){
        const cs=components(0n,r);
        for(let x=0;x<(1<<cs.length);x++)A.add(cs.reduce((z,c,j)=>z|((x>>j&1)?c:0n),0n))
      }
      assert(A.size===all.size&&[...A].every(s=>all.has(s)),"independent cut catalogue");
    }
    const forced=cuts.filter(s=>pop(U^s)<3);
    const selectable=cuts.filter(s=>pop(s)>=3);
    const unforced=cuts.filter(s=>pop(s)>=3&&pop(U^s)>=3);
    function domain(H){
      const live=components(H).filter(c=>forced.every(s=>c&s));
      const data=live.map(c=>[c,unforced.reduce((z,s,i)=>z|(sub(c,s)?1n<<BigInt(i):0n),0n)]);
      const d=minD(data.map(x=>x[1]));return d.map(s=>data.find(x=>x[1]===s));
    }
    let checks=0,maxDomain=0;
    const Hs=[0n,...bits(V).map(mask)];
    for(let i=0;i<V;i++)for(let j=i+1;j<V;j++)Hs.push(mask(i)|mask(j));
    for(const H of Hs){
      const D=domain(H),es=selectable.map(s=>D.reduce((z,[c],i)=>z|((s&c)?1<<i:0),0));
      assert(!triple(D.length,es),"graph Helly failure");
      assert(components(H).some(c=>bits(5).filter(i=>c&(mask(2*i)|mask(2*i+1))).length>=3),"ring witness");
      checks++;maxDomain=Math.max(maxDomain,D.length);
    }
    const seen=new Set();
    for(let j=1;j<=m;j++){
      const p=3+j,q=m+7+j;
      const d=domain(mask(9+p)|mask(9+q));
      assert(d.length===3,"three minimal signatures");
      for(const [c,s] of d){assert(!seen.has(s),"disjoint planted domains");seen.add(s)}
    }
    return {m,V,cuts:cuts.length,deletions:checks,maxDomain,disjointDomains:m,independent}
  }
  const graph=[1,3,6,12,20].map(m=>graphTest(m,m<=6));
  return {hypergraphs,nonHelly,persistence,instances,yes,positiveCore,maxEta,graph};
}
console.log(JSON.stringify(run(),null,2));

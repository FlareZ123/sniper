// Exact integer-weight diagnostic for the Critic all-removal/inverse uncovered-mass count.
// This tests finite identities, not the analytic variance or entropy estimates.
function exactTrimDiagnostic() {
  const N=9, full=(1<<N)-1, pop=x=>{let s=0;while(x){s+=x&1;x>>=1}return s};
  const E=[[],[]], all=[];
  for(let t=0;t<2;t++)for(let mask=1;mask<=full;mask++)if(pop(mask)===t+2){
    const e={id:all.length,t,mask,w:BigInt(1+(mask*7+t)%5)};
    E[t].push(e);all.push(e);
    if(mask===(1<<(t+2))-1){const p={id:all.length,t,mask,w:2n};E[t].push(p);all.push(p)}
  }
  const prod=xs=>xs.reduce((a,b)=>a*b,1n), weight=xs=>prod(xs.map(e=>e.w));
  const maskOf=xs=>xs.reduce((a,e)=>a|e.mask,0), sumWeight=(t,free)=>E[t].reduce((z,e)=>z+((e.mask&free)===e.mask?e.w:0n),0n);
  const fac=n=>{let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a}, choose=(n,k)=>fac(n)/fac(k)/fac(n-k), pow=(a,n)=>a**BigInt(n);
  function matchings(profile, free) {
    const out=[];
    function walk(t,remain,start,available,arr){
      if(t===2){out.push(arr.slice());return}
      if(!remain){walk(t+1,profile[t+1]||0,0,available,arr);return}
      for(let z=start;z<E[t].length;z++){
        const e=E[t][z];if((e.mask&available)!==e.mask)continue;
        arr.push(e);walk(t,remain-1,z+1,available^e.mask,arr);arr.pop()
      }
    }
    walk(0,profile[0],0,free,[]);return out
  }
  function removals(M, a) {
    const out=[];
    for(let b=0;b<(1<<M.length);b++){const R=M.filter((_,i)=>b&(1<<i));if(a.every((v,t)=>R.filter(e=>e.t===t).length===v))out.push(R)}
    return out
  }
  const key=es=>es.map(e=>e.id).sort((a,b)=>a-b).join(",");
  const cases=[[[3,0],[1,1]],[[2,0],[1,1]],[[0,2],[1,1]],[[1,1],[2,1]],[[2,1],[1,1]],[[0,0],[1,1]],[[1,1],[1,1]],[[2,0],[2,1]],[[0,0],[1,2]]];
  const reports=[];
  for(const [j,m] of cases){
    const a=j.map((v,t)=>Math.max(0,v-m[t])), b=j.map((v,t)=>Math.max(0,m[t]-v)), need=b.reduce((z,v,t)=>z+(t+2)*v,0);
    const L=[null,null], U=[0n,0n], seen=new Set();let G=0n, pair=0n, supports=0;
    for(const M of matchings(j,full)){
      let free=full^maskOf(M);
      if(pop(free)<need)continue;
      if(pop(free)>need&&free)free^=free&-free;
      const Aset=matchings(b,free);if(!Aset.length)continue;
      supports++;G+=weight(M);
      const order=b.flatMap((v,t)=>Array(v).fill(t));
      function prefixes(s,available){
        if(s===order.length)return;
        const t=order[s],W=sumWeight(t,available);
        if(W<=0n)throw Error("dead extension prefix");
        if(L[t]===null||W<L[t])L[t]=W;
        for(const e of E[t])if((e.mask&available)===e.mask)prefixes(s+1,available^e.mask)
      }
      prefixes(0,free);
      for(const R of removals(M,a))for(const A of Aset){
        const ids=new Set(R.map(e=>e.id)), M2=M.filter(e=>!ids.has(e.id)).concat(A);
        const k=key(M2)+"|"+key(A)+"|"+key(R);
        if(seen.has(k))throw Error("noninjective");seen.add(k);
        if(weight(M)*weight(A)!==weight(M2)*weight(R))throw Error("weight mismatch");
        if(pop(maskOf(M2))!==m.reduce((z,v,t)=>z+(t+2)*v,0))throw Error("bad output");
        const uncovered=full^maskOf(M2);
        if(maskOf(R)&~uncovered)throw Error("inverse removal not uncovered");
        for(let t=0;t<2;t++){const W=sumWeight(t,uncovered);if(W>U[t])U[t]=W}
        pair+=weight(M)*weight(A)
      }
    }
    const P=matchings(m,full).reduce((z,M)=>z+weight(M),0n);
    if(G===0n||P===0n)throw Error("empty case "+JSON.stringify({j,m}));
    const lower=G*prod(j.map((v,t)=>choose(v,a[t])*pow(L[t]??1n,b[t])));
    const upper=P*prod(m.map((v,t)=>choose(v,b[t])*pow(U[t],a[t])));
    if(lower>pair*prod(b.map(fac)))throw Error("lower multiplicity");
    if(pair*prod(a.map(fac))>upper)throw Error("upper inverse mass");
    if(lower*prod(a.map(fac))>upper*prod(b.map(fac)))throw Error("double count");
    const slopeLeft=G*prod(m.map((v,t)=>pow(BigInt(v),a[t])*pow(L[t]??1n,b[t])));
    const slopeRight=P*prod(m.map((v,t)=>pow(U[t],a[t])*pow(BigInt(v),b[t])));
    if(slopeLeft>slopeRight)throw Error("signed slope inequality");
    reports.push({j,m,supports,triples:seen.size})
  }
  return reports
}
console.log(JSON.stringify(exactTrimDiagnostic(),null,2));

// Exact, standalone diagnostic for Agent 15's marked-time caterpillar reconstruction.
// Run: node caterpillar_peeling_agent15.js
function peelingDiagnostic() {
  const fact = n => {let x=1n;for(let i=2;i<=n;i++)x*=BigInt(i);return x};
  const mul = xs => xs.reduce((a,b)=>a*b,1n);
  let seed=20261206;
  const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
  function* perms(xs) {if(!xs.length){yield [];return;} for(let i=0;i<xs.length;i++)for(const p of perms(xs.slice(0,i).concat(xs.slice(i+1))))yield [xs[i],...p]}
  function* peels(l,r) {if(l===r){yield [l];return;}for(const p of peels(l+1,r))yield [l,...p];for(const p of peels(l,r-1))yield [r,...p];}
  let permutations=0, accepted=0, fixtures=0, stochasticCases=0;
  function check(h, groups) {
    const N=groups.length, leaves=groups.flatMap((a,i)=>a.map(c=>({i,c}))),q=leaves.length;
    const max=h.reduce((a,b)=>a+b,0)+leaves.reduce((a,b)=>a+b.c,0);
    const X=Array.from({length:N},()=>Array.from({length:max+1},()=>BigInt(1+rand(7))));
    const dY=Array.from({length:N},()=>Array.from({length:max+1},()=>BigInt(1+rand(5))));
    const Y=dY.map((_,j)=>dY[0].map((_,c)=>dY.slice(0,j+1).reduce((a,r)=>a+r[c],0n)));
    const Z=Array.from({length:max+1},()=>BigInt(1+rand(7)));
    const fac=fact(q);
    let lhs=0n;
    for(const order of perms(leaves)){
      permutations++;
      let cnt=groups.map(a=>a.length),j=q,lo=0,hi=N-1,span=hi-lo;
      let next=0,weight=1n,den=1n,ordinary=0,valid=true;
      for(const {i,c} of order){
        const oldLo=lo,oldHi=hi;
        cnt[i]--;j--;
        while(lo<N && !cnt[lo])lo++;
        while(hi>=0 && !cnt[hi])hi--;
        const newSpan=j>0?hi-lo:0;
        const drop=span-newSpan;
        let lost=c;
        if(j>=2) {
          for(let k=oldLo;k<lo;k++)lost+=h[k];
          for(let k=hi+1;k<=oldHi;k++)lost+=h[k];
        } else if(j===1) {
          for(let k=oldLo;k<=oldHi;k++)lost+=h[k];
        }
        if(drop>0){
          if(drop!==1 || j<2 || next>=N-1){valid=false;break;}
          weight*=X[next][lost];den*=fact(ordinary);ordinary=0;next++;
        } else if(j===1){
          if(next!==N-1){valid=false;break;}
          weight*=X[N-1][lost];den*=fact(ordinary);ordinary=0;next++;
        } else if(j===0){
          if(next!==N){valid=false;break;}
          weight*=Z[lost];
        } else {
          weight*=dY[next][lost];ordinary++;
        }
        span=newSpan;
      }
      if(valid && next===N){if(fac%den!==0n)throw Error("denominator");lhs+=weight*(fac/den);accepted++;}
    }
    const P=(g,j)=>groups[g].reduce((s,c,a)=>s+X[j][h[g]+c]*mul(groups[g].filter((_,b)=>b!==a).map(d=>Y[j][d])),0n);
    const Q=g=>groups[g].reduce((s,c,a)=>s+groups[g].reduce((t,d,b)=>t+(a===b?0n:X[N-1][h[g]+c]*Z[d]*mul(groups[g].filter((_,k)=>k!==a&&k!==b).map(e=>Y[N-1][e]))),0n),0n);
    let rhs=0n;
    for(const p of peels(0,N-1))rhs+=mul(p.slice(0,-1).map(P))*Q(p[N-1]);
    if(lhs!==rhs*fac)throw Error("marked-time identity mismatch");
    fixtures++;
  }
  check([0,2],[ [1,3],[2,2] ]);
  check([3,0,2],[[1,2],[3,1],[2,2]]);
  check([1,3,0],[[1,2,2],[1,1],[2,3]]);
  check([0,0,0],[[1,1],[1,1,1],[1,1]]);
  check([0,2,1,3],[[1,2],[1,1],[2,2],[1,3]]);
  check([0,4,0],[[1,2,3],[2,2,2],[1,1]]);
  // Exact prefix tensor deletion reconstruction diagnostic for deterministic
  // colors, including repeated symmetric prefixes and nontrivial orientations.
  function hist(a,k){
    const M=new Map();
    for(const p of peels(0,a.length-1)){
      const key=p.slice(0,k).map(i=>a[i]).join(",");
      M.set(key,(M.get(key)||0)+1);
    }
    return [...M].sort().map(x=>x.join(":")).join(";");
  }
  for(let n=2;n<=10;n++){
    let seen=new Map();
    for(let b=0;b<(1<<n);b++){
      const a=Array.from({length:n},(_,i)=>(b>>i)&1);
      const h=hist(a,Math.ceil(n/2));
      const w=a.join(""),r=a.slice().reverse().join("");
      const canon=w<r?w:r;
      if(seen.has(h)&&seen.get(h)!==canon)throw Error("colored path ambiguity");
      seen.set(h,canon);stochasticCases++;
    }
  }
  return {fixtures,permutations,accepted,binaryPathCases:stochasticCases,seed:20261206};
}
console.log(JSON.stringify(peelingDiagnostic()));

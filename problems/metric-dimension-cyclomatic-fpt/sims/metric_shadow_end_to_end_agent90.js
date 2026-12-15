// Independent exhaustive original-graph regression for the end-to-end solver.
"use strict";
const {solveMetricShadow}=require('./metric_shadow_solver_agent90.js');
function runEndToEnd(){
  let seed=0x9c6edc81;
  const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
  const check=(b,m)=>{if(!b)throw Error(m)};
  const range=n=>Array.from({length:n},(_,i)=>i);
  const stats={graphs:0,cases:0,treeCases:0,cyclicCases:0,mixedCases:0,positiveCountCases:0,zeroCostCases:0,
    rationalCases:0,whitelistCases:0,infeasible:0,bruteSubsets:0,guesses:0,referenceCases:0,
    signCells:0,feasibleCells:0,prefixNodes:0,cspStates:0,cspMerges:0,capVariables:0,maxCoverSize:0,
    noMandatoryCyclic:0,nonemptyMandatoryCyclic:0,rank2Cases:0,rank3Cases:0,symmetricLongCases:0,symmetricLongVertices:0};
  const gcd=(a,b)=>{while(b){const r=a%b;a=b;b=r}return a};
  function oracle(n,E,W,A,mode){
    const G=range(n).map(()=>[]);
    for(const [u,v] of E){G[u].push(v);G[v].push(u)}
    const D=range(n).map(s=>{
      const d=range(n).map(()=>-1),q=[s];d[s]=0;
      for(let i=0;i<q.length;i++)for(const v of G[q[i]])if(d[v]<0){d[v]=d[q[i]]+1;q.push(v)}
      return d;
    });
    const Q=[];
    if(mode!=="edge")for(let v=0;v<n;v++)Q.push(D.map(d=>d[v]));
    if(mode!=="vertex")for(const [u,v] of E)Q.push(D.map(d=>Math.min(d[u],d[v])));
    const allowed=range(n).filter(v=>A[v]),masks=new Set();
    for(let i=0;i<Q.length;i++)for(let j=i+1;j<Q.length;j++){
      let m=0;for(let k=0;k<allowed.length;k++)if(Q[i][allowed[k]]!==Q[j][allowed[k]])m|=1<<k;
      if(!m)return {best:null,count:0n};masks.add(m);
    }
    let best=null,count=0n;const M=1<<allowed.length;
    for(let mask=0;mask<M;mask++){
      stats.bruteSubsets++;
      let cost=0n;for(let k=0;k<allowed.length;k++)if(mask&(1<<k))cost+=W[allowed[k]];
      if(best!==null&&cost>best)continue;
      if(![...masks].every(m=>m&mask))continue;
      if(best===null||cost<best){best=cost;count=0n}count++;
    }
    return {best,count};
  }
  function test(n,E,kind,forceCosts=null,forceAllowed=null){
    stats.graphs++;
    const numer=forceCosts||range(n).map(()=>kind%4===0?rand(6):1+rand(5));
    const denom=range(n).map(()=>kind%5===0?1+rand(7):1);
    let common=1n;for(const d of denom)common=common/gcd(common,BigInt(d))*BigInt(d);
    const W=numer.map((x,v)=>BigInt(x)*(common/BigInt(denom[v])));
    const A=forceAllowed||range(n).map(()=>kind%3!==0||rand(4)!==0);
    const costs=numer.map((x,v)=>x+"/"+denom[v]);
    const positive=W.every((x,v)=>!A[v]||x>0n);
    for(const mode of ["vertex","edge","mixed"]){
      const o=oracle(n,E,W,A,mode),r=solveMetricShadow({n,edges:E,costs,allowed:A,mode});
      const desc=JSON.stringify({n,E,costs,A,mode});
      check(r.feasible===(o.best!==null),"feasibility mismatch "+desc);
      if(r.feasible){
        check(r.cost.num*common===o.best*r.cost.den,"cost mismatch "+desc+" got "+r.cost.num+"/"+r.cost.den+" want "+o.best+"/"+common);
        if(positive)check(r.count===o.count,"count mismatch "+desc+" got "+r.count+" want "+o.count);
      }else stats.infeasible++;
      if(positive){check(r.count===o.count,"positive count mismatch "+desc);stats.positiveCountCases++}
      else{check(r.count===null,"zero-weight count should not be asserted");stats.zeroCostCases++}
      stats.cases++;stats.mixedCases+=mode==="mixed"?1:0;
      const rank=E.length-n+1;if(rank===0)stats.treeCases++;else{
        stats.cyclicCases++;stats.noMandatoryCyclic+=r.stats.mandatoryRoots===0?1:0;
        stats.nonemptyMandatoryCyclic+=r.stats.mandatoryRoots>0?1:0;
      }
      stats.rank2Cases+=rank===2?1:0;stats.rank3Cases+=rank===3?1:0;
      if(denom.some(x=>x>1))stats.rationalCases++;
      if(A.some(x=>!x))stats.whitelistCases++;
      for(const k of ["guesses","referenceCases","signCells","feasibleCells","prefixNodes","cspStates","cspMerges","capVariables"])stats[k]+=r.stats[k];
      stats.maxCoverSize=Math.max(stats.maxCoverSize,r.stats.maxCoverSize);
    }
  }
  // Paths, nonpath trees, arbitrary costs and whitelists.
  for(let t=0;t<25;t++){
    const n=1+rand(10),E=[];
    for(let v=1;v<n;v++)E.push([t%4===0?v-1:rand(v),v]);
    test(n,E,t);
  }
  // Cores of ranks 1-3, nontrivial rooted branching and unbranched hairs.
  for(let t=0;t<42;t++){
    const c=3+rand(4),E=range(c).map(i=>[i,(i+1)%c]),set=new Set(E.map(([u,v])=>[Math.min(u,v),Math.max(u,v)].join(":")));
    for(let k=0;k<t%3;k++){
      const options=[];for(let i=0;i<c;i++)for(let j=i+1;j<c;j++)if(!set.has(i+":"+j))options.push([i,j]);
      if(options.length){const e=options[rand(options.length)];E.push(e);set.add(e.join(":"))}
    }
    const n=c+rand(5);for(let v=c;v<n;v++)E.push([rand(v),v]);
    test(n,E,25+t);
  }
  // Loops in the suppressed core and bridges linking cycles.
  test(9,[[0,1],[1,2],[2,0],[0,3],[3,4],[4,5],[5,3],[1,6],[1,7],[7,8]],3,[3,2,4,1,3,2,2,4,1]);
  // Branching root with a nonshortest omitted leg and multiple local witnesses.
  test(10,[[0,1],[1,2],[2,0],[0,3],[0,4],[4,5],[0,6],[6,7],[7,8],[1,9]],5,[4,3,2,7,1,1,3,3,3,2]);
  test(7,[[0,1],[1,2],[2,3],[3,0],[0,4],[0,5],[2,6]],9,[1,1,1,1,1,1,1],[false,true,true,true,true,true,false]);
  // Large analytic family outside the brute subset range: symmetric long hairs.
  // Two antipodal branching roots force one of two leaves each; any single
  // extra projection off the antipodes breaks every reflected pair.
  for(const [m,H] of [[6,8],[10,15]]){
    const E=range(2*m).map(i=>[i,(i+1)%(2*m)]);let n=2*m;
    for(const a of [0,m]){E.push([a,n++],[a,n++])}
    for(let v=0;v<2*m;v++)if(v!==0&&v!==m){let p=v;for(let i=0;i<H;i++){E.push([p,n]);p=n++}}
    for(const mode of ["vertex","edge"]){
      const r=solveMetricShadow({n,edges:E,mode});
      check(r.feasible&&r.cost.num===3n&&r.cost.den===1n,"long symmetric optimum");
      check(r.count===4n*BigInt(2*m-2)*BigInt(H+1),"long symmetric optimum count");
      check(r.stats.maxCoverSize===0,"long symmetric cover not empty");
      stats.symmetricLongCases++;stats.symmetricLongVertices+=n;
    }
  }
  check(stats.positiveCountCases>0&&stats.zeroCostCases>0&&stats.rationalCases>0&&stats.whitelistCases>0&&stats.infeasible>0&&stats.capVariables>0&&stats.cspMerges>0&&stats.noMandatoryCyclic>0&&stats.nonemptyMandatoryCyclic>0&&stats.rank3Cases>0,"insufficient end-to-end coverage");
  return stats;
}
console.log(JSON.stringify(runEndToEnd(),null,2));

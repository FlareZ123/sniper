// Exact finite regression of interval and laminar covering theorems.
// Run: node problems/fractional-triangular-maximal-domination/sims/exact_cover_agent39.js
// All masses and powers are exact safe integers in the tested range.
function replay() {
  let seed=3913528, checks=0, mongeChecks=0, reversals=0;
  const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>8)%n;};
  const ok=(p,msg)=>{if(!p)throw Error(msg);};
  function tree(parent,w) {
    const n=parent.length, adj=parent.map(()=>[]), anc=parent.map((_,v)=>{
      let a=[];while(v>=0){a.push(v);v=parent[v];}return a;
    });
    for(let i=1;i<n;i++){adj[i].push(parent[i]);adj[parent[i]].push(i);}
    let ds=parent.map((_,v)=>{
      let d=Array(n).fill(-1),q=[v];d[v]=0;
      for(let i=0;i<q.length;i++)for(let u of adj[q[i]])if(d[u]<0){d[u]=d[q[i]]+1;q.push(u);}return d;
    });
    const depth=anc.map(a=>a.length-1);
    const tri=(v,r)=>parent.map((_,y)=>y).filter(y=>anc[y].includes(v)&&depth[y]-depth[v]<=r);
    const ball=(v,r)=>parent.map((_,y)=>y).filter(y=>ds[v][y]<=r);
    const vol=S=>S.reduce((a,y)=>a+w[y],0);
    return {n,parent,w,anc,ds,depth,tri,ball,vol};
  }
  function literal(T,x,g,kind) {
    let a=[];
    for(let c=0;c<T.n;c++)for(let r=0;r<T.n;r++){
      let S=T[kind](c,r);
      if(S.includes(x))a.push({S,cost:T.vol(S)**g});
    }
    return a;
  }
  function bruteCover(E,sets) {
    let N=1<<E.length, dp=Array(N).fill(Infinity);dp[0]=0;
    let ss=sets.map(s=>({m:E.reduce((m,y,i)=>m|(s.S.includes(y)?1<<i:0),0),cost:s.cost}));
    for(let m=0;m<N;m++)if(Number.isFinite(dp[m]))for(let s of ss)if((m|s.m)!==m)
      dp[m|s.m]=Math.min(dp[m|s.m],dp[m]+s.cost);
    return dp[N-1];
  }
  function assertFeasible(m,sets) {
    for(let s of sets)ok(s.S.reduce((z,y)=>z+(m[y]||0),0)<=s.cost,"dual infeasible");
  }
  function intervals(T,x,E,g) {
    let P=[];
    for(let y of E) {
      // Height increases toward the parent: h(x)-h(y)=depth(y)-depth(x).
      let j=T.anc[x].findIndex(u=>T.anc[y].includes(u)),d=Math.max(0,T.depth[y]-T.depth[x]);
      if(!P.some(p=>p.j===j&&p.d===d))P.push({j,d,y});
    }
    P=P.filter(p=>!P.some(q=>q!==p&&q.j>=p.j&&q.d>=p.d)).sort((a,b)=>a.j-b.j);
    for(let i=1;i<P.length;i++)ok(P[i].d<P[i-1].d,"frontier order");
    const c=(i,k)=>T.vol(T.tri(T.anc[x][P[k].j],P[k].j+P[i].d))**g;
    let F=[];
    for(let k=0;k<P.length;k++) {
      F[k]=Infinity;
      for(let i=0;i<=k;i++)F[k]=Math.min(F[k],(F[i-1]||0)+c(i,k));
    }
    let mass={};
    for(let k=0;k<P.length;k++){mass[P[k].y]=F[k]-(F[k-1]||0);ok(mass[P[k].y]>=0,"negative interval mass");}
    for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++)
      for(let k=j;k<P.length;k++)for(let l=k+1;l<P.length;l++){
        ok(c(i,k)+c(j,l)<=c(i,l)+c(j,k),"Monge");mongeChecks++;
      }
    // Online Monge lower-envelope DP, with integer binary-search crossings.
    let G=[],Q=[],head=0,m=P.length;
    const value=(i,k)=>(G[i-1]||0)+c(i,k);
    for(let k=0;k<m;k++){
      while(Q.length>head+1&&Q[head+1].start<=k)head++;
      if(Q.length>head)Q[head].start=k;
      let inserted=false;
      while(Q.length>head){
        let e=Q[Q.length-1],s=e.start;
        if(value(k,s)<=value(e.i,s)){Q.pop();continue;}
        if(value(k,m-1)<=value(e.i,m-1)){
          let lo=s+1,hi=m-1;
          while(lo<hi){let mid=(lo+hi)>>1;if(value(k,mid)<=value(e.i,mid))hi=mid;else lo=mid+1;}
          Q.push({i:k,start:lo});
        }
        inserted=true;break;
      }
      if(!inserted)Q.push({i:k,start:k});
      G[k]=value(Q[head].i,k);
      ok(G[k]===F[k],"Monge DP mismatch");
    }
    return {value:F.at(-1),mass};
  }
  function laminar(T,x,S,r,g) {
    let qmax=Math.ceil(r/2),parent=Array(T.n).fill(-1),paths={};
    for(let y of S){
      let p=[y];
      while(p.at(-1)!==x){
        let v=p.at(-1),u=T.parent[v];
        if(u>=0&&T.ds[x][u]===T.ds[x][v]-1)p.push(u);
        else {let z=T.parent.findIndex((a,z)=>a===v&&T.ds[x][z]===T.ds[x][v]-1);ok(z>=0,"path");p.push(z);}
      }
      p.reverse();paths[y]=p;
      for(let i=1;i<p.length;i++)parent[p[i]]=p[i-1];
    }
    let V=[...new Set(S.flatMap(y=>paths[y].slice(0,qmax+1)))];
    let child=v=>V.filter(u=>parent[u]===v);
    let val={},caps={};
    for(let v of V.sort((a,b)=>T.ds[x][b]-T.ds[x][a])){
      let q=T.ds[x][v],cap=T.vol(T.ball(v,Math.max(q,r-q)))**g;
      caps[v]=cap;let ch=child(v);
      val[v]=ch.length?Math.min(cap,ch.reduce((s,u)=>s+val[u],0)):cap;
    }
    let mass={};
    function distribute(v,t){
      ok(t>=0&&t<=val[v],"bad cut allocation");
      let ch=child(v);
      if(!ch.length){let y=S.find(y=>paths[y][qmax]===v);ok(y!==undefined,"missing terminal");mass[y]=t;return;}
      for(let u of ch){let z=Math.min(t,val[u]);distribute(u,z);t-=z;}
      ok(t===0,"unallocated mass");
    }
    distribute(x,val[x]);return {value:val[x],mass};
  }
  for(let trial=0;trial<1000;trial++){
    let n=2+rand(9),p=[-1],w=[1+rand(5)];
    for(let i=1;i<n;i++){p.push(rand(i));w.push(1+rand(5));}
    let T=tree(p,w),x=rand(n);
    let E=p.map((_,v)=>v).filter(()=>rand(3)!==0);if(!E.length)E=[rand(n)];
    let r=rand(1+Math.max(...T.ds[x])),S=p.map((_,v)=>v).filter(v=>T.ds[x][v]===r);
    S=S.filter(()=>rand(3)!==0);if(!S.length)S=[p.findIndex((_,v)=>T.ds[x][v]===r)];
    let H=p.map((_,v)=>v).filter(v=>S.some(y=>T.ds[x][v]+T.ds[v][y]===r)&&(S.includes(v)||rand(2)===0));
    for(let g of [1,2,3]){
      let A=literal(T,x,g,"tri"),L=intervals(T,x,E,g);
      ok(L.value===bruteCover(E,A),"interval cover mismatch");assertFeasible(L.mass,A);
      ok(Object.values(L.mass).reduce((a,b)=>a+b,0)===L.value,"interval total");
      let B=literal(T,x,g,"ball"),K=laminar(T,x,S,r,g);
      ok(K.value===bruteCover(H,B),"laminar cover mismatch");assertFeasible(K.mass,B);
      ok(Object.values(K.mass).reduce((a,b)=>a+b,0)===K.value,"laminar total");
      checks+=2;
    }
  }
  // Long Pareto antichains, with all targets at fixed distance below their
  // own spine ancestor. This exercises the full triangular Monge array.
  for(let m=4;m<=10;m++)for(let trial=0;trial<12;trial++){
    let p=[-1],w=[1+rand(5)];
    for(let i=1;i<m;i++){p.push(i-1);w.push(1+rand(5));}
    let x=m-1,E=[];
    for(let j=0;j<m;j++){
      let v=x-j;
      for(let d=0;d<m;d++){p.push(v);w.push(1+rand(5));v=p.length-1;}
      E.push(v);
    }
    let T=tree(p,w);
    for(let g of [1,2,3]){
      let L=intervals(T,x,E,g),A=literal(T,x,g,"tri");
      ok(L.value===bruteCover(E,A),"long frontier cover mismatch");
      assertFeasible(L.mass,A);checks++;
    }
  }
  for(let trial=0;trial<100;trial++){
    let r=1+rand(3),p=[-1],d=[0],kids=[[]];
    for(let i=0;i<p.length;i++)if(d[i]<2*r){
      let b=2+rand(3);for(let z=0;z<b;z++){kids[i].push(p.length);p.push(i);d.push(d[i]+1);kids.push([]);}
    }
    function anc(v){let A=[];for(;v>=0;v=p[v])A.push(v);return A;}
    const centers=p.map((_,v)=>v).filter(v=>d[v]===r);
    let total=0n,scale=12n**BigInt(r),D=p.filter((_,v)=>d[v]===2*r).length;
    for(let c of centers){
      let A=anc(c),prob=1n;
      for(let i=1;i<A.length;i++)prob*=12n/BigInt(kids[A[i]].length);
      let sz=0;
      for(let y=0;y<p.length;y++){let h=anc(y).find(u=>A.includes(u));if(r+d[y]-2*d[h]<=r)sz++;}
      total+=prob*BigInt(sz);
    }
    ok(total*2n**BigInt(r)<=3n*scale*BigInt(D),"reverse expected-ball bound");
    reversals++;
  }
  return {checks,mongeChecks,reversals,seed};
}
if(typeof module!=="undefined"&&require.main===module)console.log(JSON.stringify(replay()));

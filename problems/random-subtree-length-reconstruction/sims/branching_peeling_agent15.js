// Standalone exact diagnostic for branching marked-time peeling and rational adjacency.
// Run: node branching_peeling_agent15.js
function branchingPeelDiagnostic() {
  let seed=2026120607;
  const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
  const fact=n=>{let v=1n;for(let i=2;i<=n;i++)v*=BigInt(i);return v};
  const mul=xs=>xs.reduce((a,b)=>a*b,1n);
  function* perms(a) {if(a.length===0){yield [];return;}for(let i=0;i<a.length;i++)for(const p of perms(a.slice(0,i).concat(a.slice(i+1))))yield [a[i],...p]}
  function* leafOrders(adj,active) {
    if(active.length===1){yield active;return;}
    const S=new Set(active);
    for(const v of active)if(adj[v].filter(w=>S.has(w)).length===1)for(const p of leafOrders(adj,active.filter(w=>w!==v)))yield [v,...p];
  }
  let orders=0,qualifying=0,fixtures=0;
  function check(adj,h,groups){
    const N=h.length, leaves=groups.flatMap((G,g)=>G.map(a=>({g,a}))),q=leaves.length,n=h.reduce((a,b)=>a+b,0)+leaves.reduce((a,b)=>a+b.a,0);
    const X=Array.from({length:N},()=>Array.from({length:n+1},()=>BigInt(1+rand(7))));
    const dY=Array.from({length:N},()=>Array.from({length:n+1},()=>BigInt(1+rand(7))));
    const Y=dY.map((_,j)=>dY[0].map((_,d)=>dY.slice(0,j+1).reduce((a,r)=>a+r[d],0n)));
    const B=Array.from({length:n+1},()=>BigInt(1+rand(5)));
    function hull(remaining){
      if(remaining.length<=1)return {R:0,Z:remaining.length?remaining[0].a:0};
      const occ=new Set(remaining.map(t=>t.g)),S=new Set(adj.map((_,v)=>v));
      while(true){let v=[...S].find(u=>!occ.has(u)&&adj[u].filter(w=>S.has(w)).length<=1);if(v===undefined)break;S.delete(v)}
      return {R:S.size-1,Z:[...S].reduce((a,v)=>a+h[v],0)+remaining.reduce((a,t)=>a+t.a,0)};
    }
    const fac=fact(q);let lhs=0n;
    for(const order of perms(leaves)){
      orders++;let old=hull(order),next=0,k=0,den=1n,W=1n,valid=true;
      for(let j=0;j<q;j++){
        const rem=order.slice(j+1),nw=hull(rem),drop=old.R-nw.R,d=old.Z-nw.Z;
        if(drop>0){if(drop!==1||rem.length<2||next>=N-1){valid=false;break;}W*=X[next][d];den*=fact(k);next++;k=0;}
        else if(rem.length===1){if(next!==N-1){valid=false;break;}W*=X[next][d];den*=fact(k);next++;k=0;}
        else if(rem.length===0){if(next!==N){valid=false;break;}W*=B[d];}
        else {W*=dY[next][d];k++;}
        old=nw;
      }
      if(valid&&next===N){qualifying++;if(fac%den)throw Error("denominator");lhs+=W*(fac/den)}
    }
    const P=(g,i)=>groups[g].reduce((s,a,b)=>s+X[i][h[g]+a]*mul(groups[g].filter((_,r)=>r!==b).map(d=>Y[i][d])),0n);
    const Q=g=>groups[g].reduce((s,a,b)=>s+groups[g].reduce((t,d,e)=>t+(b===e?0n:X[N-1][h[g]+a]*B[d]*mul(groups[g].filter((_,r)=>r!==b&&r!==e).map(d=>Y[N-1][d]))),0n),0n);
    let rhs=0n;
    for(const p of leafOrders(adj,adj.map((_,v)=>v)))rhs+=mul(p.slice(0,-1).map(P))*Q(p[N-1]);
    if(lhs!==rhs*fac)throw Error("branching polynomial");
    fixtures++;
  }
  check([[1,2,3],[0],[0],[0]],[1,0,2,4],[[1,2],[1,1],[2,3],[1,3]]);
  check([[1,2,3],[0],[0],[0]],[0,2,0,1],[[1,1],[2,2],[1,3],[2,3]]);
  check([[1,2],[0],[0]],[3,0,1],[[1,2,3],[1,1],[2,2]]);
  // The algebraic adjacency separation uses real rational functions.
  // Check that exact modular evaluation columns have full rank, including
  // all singleton/midpoint dependencies in the m=2, fixed-total layer.
  const P=1000003;
  const mod=x=>((x%P)+P)%P;
  function inv(a){let b=P-2,r=1;while(b){if(b%2)r=mod(r*a);a=mod(a*a);b=Math.floor(b/2);}return r}
  function comps(m,colors,lo=1,prefix=[]){
    if(m===0)return [prefix];let out=[];for(let a=lo;a<=colors;a++)out.push(...comps(m-1,colors,a,[...prefix,a]));return out;
  }
  function forms(ms,colors,T){
    const out=[];
    for(const m of ms)for(const A of comps(m,colors)){
      const h=T-A.reduce((a,b)=>a+b,0),S=new Map();if(h<0)continue;
      for(let b=0;b<m;b++){
        const key=(h+A[b])+":"+A.filter((_,i)=>i!==b).join(",");
        S.set(key,(S.get(key)||0)+1);
      }
      out.push(S);
    }
    return out;
  }
  function rankTest(F){
    const alphabet=[...new Set(F.flatMap(f=>[...f.keys()]))];
    const n=F.length,pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
    const v=()=>new Map(alphabet.map(k=>[k,1+rand(P-1)]));
    const evalF=(f,x)=>mod([...f].reduce((a,[k,c])=>a+c*x.get(k),0));
    const rows=new Map();
    for(let iter=0;iter<10*pairs.length&&rows.size<pairs.length;iter++){
      const t=v(),x=v(),y=v(),T=F.map(f=>evalF(f,t)),X=F.map(f=>evalF(f,x)),Y=F.map(f=>evalF(f,y));
      if(T.includes(0))continue;
      const r=pairs.map(([i,j])=>mod(mod(X[i]*Y[j]+X[j]*Y[i])*inv(mod(T[i]*T[j]))));
      for(let j=0;j<r.length;j++){
        if(!r[j])continue;
        if(rows.has(j)){const q=rows.get(j),a=r[j];for(let k=j;k<r.length;k++)r[k]=mod(r[k]-a*q[k]);}
        else {const a=inv(r[j]);for(let k=j;k<r.length;k++)r[k]=mod(r[k]*a);rows.set(j,r);break;}
      }
    }
    if(rows.size!==pairs.length)throw Error("rank deficit "+rows.size+"/"+pairs.length);
    return {profiles:n,columns:pairs.length,rank:rows.size,alphabet:alphabet.length};
  }
  const ranks=[rankTest(forms([2],3,10)),rankTest(forms([3],3,12)),rankTest(forms([2,3],3,15)),rankTest(forms([2],4,12))];
  return {fixtures,orders,qualifying,ranks,seed:2026120607};
}
console.log(JSON.stringify(branchingPeelDiagnostic()));

// Agent 39: odd Fibonacci expansion; exact denominator exclusion for n=13.
function checkOddFibonacci() {
  const edge=(u,v)=>u<v?[u,v]:[v,u];
  const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
  function witness(t){
    const f=[0n,1n];while(f.length<=t)f.push(f.at(-1)+f.at(-2));
    const D=f[t],n=2*t+1,r=0,z=2*t,A=i=>2*i-2,B=i=>2*i-1,E=[],seen=new Set();
    function add(u,v,w){const [a,b]=edge(u,v),k=a+":"+b;if(w<=0n||a===b||seen.has(k))throw Error("bad edge "+k);seen.add(k);E.push([a,b,w]);}
    add(B(1),z,D);add(r,B(1),f[t-2]);add(r,z,f[t-1]);
    for(let i=2;i<=t;i++)add(A(i),B(i),D);
    for(let i=2;i<t;i++)add(r,B(i),f[t-i]);
    add(r,B(t),1n);
    for(let i=3;i<=t;i++){
      add(A(i-1),A(i),f[t-i+1]);
      add(i===3?z:B(i-2),A(i),D-f[t-i+2]);
    }
    add(B(1),A(2),f[t-1]);add(B(t-1),B(t),D-1n);
    return{t,n,r,z,D,E,A,B};
  }
  function rank(rows){
    let a=rows.map(r=>r.map(BigInt)), k=0;
    for(let j=0;j<a[0].length&&k<a.length;j++){
      const i=a.findIndex((r,i)=>i>=k&&r[j]!==0n);if(i<0)continue;
      [a[k],a[i]]=[a[i],a[k]];
      for(let i=k+1;i<a.length;i++){if(a[i][j]===0n)continue;const p=a[k][j],q=a[i][j];for(let z=j;z<a[i].length;z++)a[i][z]=p*a[i][z]-q*a[k][z];const g=a[i].slice(j+1).reduce(gcd,0n);if(g>1n)for(let z=j+1;z<a[i].length;z++)a[i][z]/=g;}
      k++;
    }return k;
  }
  function minCut(n,E){
    const a=Array.from({length:n},()=>Array(n).fill(0n));for(const [u,v,w] of E)a[u][v]=a[v][u]=w;
    const active=Array.from({length:n},(_,i)=>i);let best=null;
    while(active.length>1){
      let used=new Set(),w=Array(n).fill(0n),prev=-1;
      for(let i=0;i<active.length;i++){let v=-1;for(const z of active)if(!used.has(z)&&(v<0||w[z]>w[v]))v=z;
        if(i===active.length-1){if(best===null||w[v]<best)best=w[v];for(const z of active)if(z!==v&&z!==prev){a[prev][z]+=a[v][z];a[z][prev]=a[prev][z];}active.splice(active.indexOf(v),1);break;}
        used.add(v);for(const z of active)if(!used.has(z))w[z]+=a[v][z];prev=v;
      }
    }return best;
  }
  function verify(w){
    const {n,E,D,r,t,z,A,B}=w,deg=Array(n).fill(0),wt=Array(n).fill(0n);
    for(const [u,v,c] of E){if(c>D)throw Error("box");deg[u]++;deg[v]++;wt[u]+=c;wt[v]+=c;}
    if(wt.some(c=>c!==2n*D)||deg[r]!==t+1||Math.max(...deg)!==t+1||E.length!==2*n-3)throw Error("degrees");
    if(E.reduce((g,e)=>gcd(g,e[2]),D)!==1n)throw Error("denom");
    if(minCut(n,E)!==2n*D)throw Error("cut");
    const V=Array.from({length:n},(_,i)=>i),pairs=[[B(1),z]];
    for(let i=2;i<=t;i++)pairs.push([A(i),B(i)]);
    const sets=V.filter(v=>v!==r).map(v=>new Set([v]));
    for(const P of pairs)sets.push(new Set(P));
    for(let i=t-2;i>=0;i--)sets.push(new Set(pairs.slice(i).flat()));
    const rows=sets.map(S=>E.map(([u,v])=>Number(S.has(u)!==S.has(v))));
    for(const row of rows)if(row.reduce((s,c,i)=>s+BigInt(c)*E[i][2],0n)!==2n*D)throw Error("non-tight");
    if(rows.length!==E.length||rank(rows)!==E.length)throw Error("rank");
    let cuts=0;
    if(n<=17)for(let mask=1;mask<(1<<(n-1));mask++){
      const c=E.reduce((s,[u,v,w])=>s+((((mask>>u)&1)!==((mask>>v)&1))?w:0n),0n);
      if(c<2n*D)throw Error("exhaustive cut");cuts++;
    }
    if(D*D>4n*3n**BigInt(t-3))throw Error("bound");
    return{n,D:String(D),m:deg[r],rank:rows.length,cuts};
  }
  const out=[];for(let t=3;t<=40;t++)out.push(verify(witness(t)));
  return {instances:out.length,exhaustiveCuts:out.reduce((s,w)=>s+w.cuts,0),first:out.slice(0,5),last:out.at(-1)};
}

function searchBinaryDenominator(t,D,maxWits=3) {
  const b=t-1;
  let tested=0, rowsTotal=0, branches=0, wits=[];
  const gcd=(a,b)=>b?gcd(b,a%b):a;
  function rank(rows) {
    const M=rows.map(r=>r.map(BigInt));let k=0;
    for(let j=0;j<b&&k<M.length;j++){
      let i=k;while(i<M.length&&M[i][j]===0n)i++;
      if(i===M.length)continue;
      [M[k],M[i]]=[M[i],M[k]];
      for(let z=k+1;z<M.length;z++){
        const c=M[z][j],a=M[k][j];if(c===0n)continue;
        for(let l=j;l<b;l++)M[z][l]=a*M[z][l]-c*M[k][l];
      }
      k++;
    }return k;
  }
  function solve(p) {
    if(p.reduce(gcd,D)!==1)return;tested++;
    const rows=[];
    for(let v=1;v<3**b;v++){
      let a=v,r=[],weight=0,k=0;
      for(let i=0;i<b;i++){let c=a%3;a=Math.floor(a/3);r.push(c===2?-1:c);weight+=c===1?p[i]:c===2?D-p[i]:0;if(c)k++;}
      if(weight===D&&k>=2)rows.push({r,k});
    }
    rowsTotal+=rows.length;
    const pos=Array(b).fill(0),neg=Array(b).fill(0),M=[];
    function dfs(j,nnz){
      branches++;
      if(M.length===b){wits.push({p:p.slice(),rows:M.map(x=>x.slice()),nnz});return wits.length>=maxWits;}
      if(rows.length-j<b-M.length||nnz+2*(b-M.length)>3*b-2)return false;
      for(let i=j;i<rows.length;i++){
        const {r,k}=rows[i];if(nnz+k+2*(b-M.length-1)>3*b-2||r.some((x,l)=>x===1?pos[l]>=2:x===-1?neg[l]>=2:false))continue;
        M.push(r);if(rank(M)===M.length){
          r.forEach((x,l)=>{if(x===1)pos[l]++;if(x===-1)neg[l]++;});
          if(dfs(i+1,nnz+k))return true;
          r.forEach((x,l)=>{if(x===1)pos[l]--;if(x===-1)neg[l]--;});
        }
        M.pop();
      }
      return false;
    }
    return dfs(0,0);
  }
  function multi(p,min){if(p.length===b)return solve(p);for(let z=min;z<=Math.floor(D/2);z++){p.push(z);if(multi(p,z))return true;p.pop();}return false;}
  multi([],1);return{t,D,tested,rowsTotal,branches,wits};
}

const result={oddFibonacci:checkOddFibonacci(),exclusion13:[9,10].map(D=>searchBinaryDenominator(6,D))};
if(result.exclusion13.some(x=>x.wits.length))throw Error('unexpected candidate');
console.log(JSON.stringify(result,null,2));

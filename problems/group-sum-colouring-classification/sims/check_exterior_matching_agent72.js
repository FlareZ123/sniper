// Exact holonomy coefficients and structural residual-ring diagnostics.
function exteriorDiagnostics(){
  const fact=n=>{let f=1n;for(let i=2;i<=n;i++)f*=BigInt(i);return f};
  const sign=n=>n%2?-1n:1n;
  function* permutations(n,a=[]){
    if(a.length===n){let inv=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(a[i]>a[j])inv++;yield [a.slice(),sign(inv)];return}
    for(let i=0;i<n;i++)if(!a.includes(i)){a.push(i);yield* permutations(n,a);a.pop()}
  }
  function coefficient(x,yn,clique=[]){
    let ans=0n;const a=[0],fac=Array.from({length:x},(_,i)=>sign(i)*fact(i));
    function rec(k){
      if(a.length===x){
        if(clique.length&&new Set(clique.map(i=>a[i])).size!==clique.length)return;
        let v=fac[k];for(const row of yn){let mask=0;for(const z of row)mask|=1<<a[z];let r=0;while(mask){mask&=mask-1;r++}v*=-BigInt(r)}
        ans+=v;return;
      }
      for(let z=0;z<=k+1;z++){a.push(z);rec(Math.max(k,z));a.pop()}
    }
    rec(0);return ans;
  }
  const arr=n=>Array.from({length:n},(_,i)=>i);
  function toy(s,D,L,pi,extra){
    const yn=[],A=i=>arr(s).map(j=>i*s+j);
    for(let i=0;i<L;i++){
      for(let j=0;j<s;j++)yn.push([...A(i).filter(k=>k!==i*s+j), ((i+L-1)%L)*s+(i===0?pi.indexOf(j):j)]);
      for(let j=0;j<D-s;j++)yn.push(A(i));
    }
    const h=Array.from({length:D-s},()=>arr(s));
    if(extra){const z=L*s;yn.push([z,...A(0)],[z,0]);h.push([s,...arr(s)],[s,0])}
    const F=coefficient(s+extra,h,arr(s))/(sign(s-1)*fact(s-1));
    return {yn,x:L*s+extra,F};
  }
  let exact=0,coeffCalls=0,assemblies=0,cuts=0,exhaustive=0,seed=72,maxn=0;
  for(let s=2;s<=4;s++)for(let D=s+1;D<=s+2;D++)for(const L of (s<4?[2,3]:[2]))for(const extra of (s===3&&L===3?[0]:[0,1])){
    let total=0n,F=0n;
    for(const [pi,sg] of permutations(s)){const g=toy(s,D,L,pi,extra);F=g.F;total+=sg*coefficient(g.x,g.yn);coeffCalls++}
    const expected=sign((s-1)*(L+1))*fact(s-1)*BigInt(s-1)**BigInt(L-1)*F*(-BigInt(s))**BigInt((D-s)*(L-1))*BigInt((s-1)-L*s*s);
    if(total!==expected)throw Error(`signed sum ${s} ${D} ${L} ${extra}: ${total} vs ${expected}`);
    exact++;
  }
  function actual(s,D,t,m,L,pi){
    const r=D-s,e=Math.ceil(s*t/r),cx=s*m+e,cy=D*m+e+t,base=L*s,yn=[],A=i=>arr(s).map(j=>i*s+j);
    const windows=arr(cx).map(i=>Math.floor((i+1)*cy/cx)-Math.floor(i*cy/cx));
    const mark=arr(cx).filter(i=>windows[i]>=2).slice(0,s);
    if(mark.length!==s)throw Error("ports");
    for(let i=0;i<L;i++){
      for(let j=0;j<s;j++)yn.push([...A(i).filter(k=>k!==i*s+j),((i+L-1)%L)*s+(i===0?pi.indexOf(j):j)]);
      for(let j=0;j<r-(i===0?1:0);j++)yn.push(A(i));
    }
    yn.push(mark.map(i=>base+i));
    for(let i=0;i<cx;i++)for(let j=0;j<windows[i];j++){
      const row=arr(s).map(k=>base+(i+k)%cx);
      if(j===1&&mark.includes(i))row[0]=mark.indexOf(i);
      yn.push(row);
    }
    const x=base+cx, y=yn.length,deg=Array(x).fill(0);
    for(const row of yn){if(row.length!==s||new Set(row).size!==s)throw Error("simple");for(const v of row)deg[v]++}
    if(x!==s*(L+m)+e||y!==D*(L+m)+e+t||deg.some(d=>d<s||d>D)||deg.reduce((a,d)=>a+D-d,0)!==r*e-s*t)throw Error("size/degree");
    const adj=Array.from({length:x+y},()=>[]);
    for(let i=0;i<y;i++)for(const v of yn[i]){adj[v].push(x+i);adj[x+i].push(v)}
    return {x,y,adj};
  }
  function connected(adj,removed){
    const gone=new Set(removed),seen=new Set(),q=[adj.findIndex((_,i)=>!gone.has(i))];seen.add(q[0]);
    for(let i=0;i<q.length;i++)for(const v of adj[q[i]])if(!gone.has(v)&&!seen.has(v)){seen.add(v);q.push(v)}
    return seen.size+gone.size===adj.length;
  }
  const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
  for(let s=3;s<=9;s++)for(let D=s+1;D<=s+5;D++){
    const r=D-s,m0=Math.max(2,Math.ceil(s/r));
    for(const t of new Set([0,Math.floor(r/2),r-1]))for(const m of [m0,m0+1]){
      const pi=arr(s);for(let i=s-1;i>0;i--){const j=rnd(i+1);[pi[i],pi[j]]=[pi[j],pi[i]]}
      const g=actual(s,D,t,m,2,pi),n=g.adj.length;maxn=Math.max(maxn,n);assemblies++;
      for(let z=0;z<20;z++){const cut=new Set();while(cut.size<s-1)cut.add(rnd(n));if(!connected(g.adj,[...cut]))throw Error("sample cut");cuts++}
      if(s===3&&D<=5&&t===0&&m===m0){
        for(let i=0;i<n;i++){if(!connected(g.adj,[i]))throw Error("singleton");exhaustive++;for(let j=i+1;j<n;j++){if(!connected(g.adj,[i,j]))throw Error("pair");exhaustive++}}
      }
    }
  }
  return {exact,coeffCalls,assemblies,cuts,exhaustive,maxn};
}
console.log(JSON.stringify(exteriorDiagnostics()));

// Agent 39 independent exact Held-Karp review. Node.js, no dependencies.
function verifyHK() {
  const edge=(u,v)=>u<v?[u,v]:[v,u];
  const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a;};
  function witness(t,odd){
    const E=[], seen=new Set(),n=2*t+Number(odd);let D;
    function add(u,v,w){const [a,b]=edge(u,v),k=a+":"+b;if(w<=0n||a===b||seen.has(k))throw Error("bad edge "+k);seen.add(k);E.push([a,b,w]);}
    const A=i=>2*i-2,B=i=>2*i-1;
    if(odd){D=BigInt(t-1);const r=2*t;
      for(let i=1;i<=t;i++){add(A(i),B(i),D);add(r,A(i),1n);}
      add(r,B(t),D-1n);add(B(1),B(2),1n);add(A(1),A(2),D-1n);add(B(1),A(3),D-1n);add(B(2),B(3),1n);
      for(let i=4;i<=t;i++){add(B(i-1),A(i),D-1n);add(B(2),B(i),1n);}
    } else {
      const f=[0n,1n];while(f.length<=t)f.push(f.at(-1)+f.at(-2));D=f[t];
      for(let i=1;i<=t;i++)add(A(i),B(i),D);
      for(let i=2;i<t;i++)add(A(1),B(i),f[t-i]);add(A(1),B(t),1n);
      for(let i=3;i<=t;i++){add(A(i-1),A(i),f[t-i+1]);add(B(i-2),A(i),D-f[t-i+2]);}
      add(B(1),A(2),f[t-1]);add(B(t-1),B(t),D-1n);
    }
    const r=odd?2*t:0;return{n,E,D,r,t,odd};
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
    const {n,E,D,r,t,odd}=w, deg=Array(n).fill(0),wt=Array(n).fill(0n);
    for(const [u,v,c] of E){if(c>D)throw Error("box");deg[u]++;deg[v]++;wt[u]+=c;wt[v]+=c;}
    if(wt.some(c=>c!==2n*D)||deg[r]!==t+Number(odd)||Math.max(...deg)!==deg[r]||E.length!==2*n-3)throw Error("degrees");
    if(minCut(n,E)!==2n*D)throw Error("cut");
    // Rooted ranks: choose a different root for even order, B_t.
    const root=odd?r:2*t-1;
    const V=Array.from({length:n},(_,i)=>i);
    const sets=V.filter(v=>v!==root).map(v=>new Set([v]));
    for(let i=1;i<=t-Number(!odd);i++)sets.push(new Set([2*i-2,2*i-1]));
    for(let i=2;i<=(odd?t:t-1);i++)sets.push(new Set(V.slice(0,2*i)));
    if(!odd)sets.push(new Set(V.filter(v=>v!==root)));
    const rows=sets.map(S=>E.map(([u,v])=>Number(S.has(u)!==S.has(v))));
    for(const row of rows)if(row.reduce((s,c,i)=>s+BigInt(c)*E[i][2],0n)!==2n*D)throw Error("non-tight");
    if(rows.length!==E.length||rank(rows)!==E.length)throw Error("rank");
    let cuts=0;
    if(n<=17)for(let mask=1;mask<(1<<(n-1));mask++){
      const c=E.reduce((s,[u,v,w])=>s+((((mask>>u)&1)!==((mask>>v)&1))?w:0n),0n);
      if(c<2n*D)throw Error("exhaustive cut");cuts++;
    }
    const units=E.filter(([u,v,w])=>w===D&&u!==r&&v!==r).length;
    if(deg[r]>units+1)throw Error("unit bound");
    const b=n-1-deg[r];
    // Our squared denominator bound D^2 <= 3^b * (2/3)^(odd?2:1).
    const loss=odd?2:1;if(D*D*3n**BigInt(loss)>3n**BigInt(b)*2n**BigInt(loss))throw Error("denominator bound");
    return{n,D:String(D),m:deg[r],rank:rows.length,cuts};
  }
  const out=[];for(let t=3;t<=30;t++)for(const odd of [false,true])out.push(verify(witness(t,odd)));
  return {instances:out.length,exhaustiveCuts:out.reduce((s,w)=>s+w.cuts,0),first:out.slice(0,6),last:out.slice(-2)};
}
console.log(JSON.stringify(verifyHK(), null, 2));

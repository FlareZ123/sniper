// Exact diagnostics for the path-cover joint-envelope theorem. Node.js, no dependencies.
function audit(){
  const check=(c,msg)=>{if(!c)throw Error(msg)};
  function params(n,E){
    const G=Array.from({length:n},()=>[]);
    for(const [a,b] of E){G[a].push(b);G[b].push(a)}
    function visit(v,parent){
      const ch=G[v].filter(w=>w!==parent).map(w=>visit(w,v));
      const cap=k=>{
        const i=k-1,base=ch.reduce((s,c)=>s+c.f[i][0],0);
        const gains=ch.map(c=>1+c.f[i][1]-c.f[i][0]).sort((a,b)=>b-a);
        return [0,1].map(q=>base+gains.slice(0,k-q).reduce((s,z)=>s+Math.max(0,z),0));
      };
      const d=[[Infinity,Infinity],[Infinity,Infinity]];
      for(let s=0;s<2;s++){
        let cost=[0,Infinity];
        for(const c of ch){
          let next=[Infinity,Infinity];
          for(let a=0;a<2;a++)for(let b=0;b<2;b++)next[a|b]=Math.min(next[a|b],cost[a]+c.d[s][b]);
          cost=next;
        }
        d[0][s]=s+cost[1];d[1][s]=s+Math.min(...cost);
      }
      return {d,f:[cap(1),cap(2)]};
    }
    const a=visit(0,-1);
    return {t:Math.min(...a.d[0]),m:a.f[0][0],p:n-a.f[1][0],G};
  }
  function prufer(n,word){
    const deg=Array(n).fill(1);for(const v of word)deg[v]++;
    const E=[];
    for(const v of word){const u=deg.indexOf(1);E.push([u,v]);deg[u]--;deg[v]--}
    E.push(deg.map((d,i)=>d===1?i:-1).filter(i=>i>=0));return E;
  }
  function brute(n,E,G){
    let t=n,m=0,p=n;
    for(let s=0;s<(1<<n);s++){
      let k=0;for(let i=0;i<n;i++)k+=(s>>i)&1;
      if(k<t&&G.every(N=>N.some(v=>(s>>v)&1)))t=k;
    }
    for(let s=0;s<(1<<E.length);s++){
      let k=0;const d=Array(n).fill(0);
      for(let i=0;i<E.length;i++)if((s>>i)&1){k++;for(const v of E[i])d[v]++}
      if(d.every(x=>x<=1))m=Math.max(m,k);
      if(d.every(x=>x<=2))p=Math.min(p,n-k);
    }
    return {t,m,p};
  }
  const stat={labelled:0,brute:0,leafCover:0,eq3plus:0,witnesses:0,minOrderWitnesses:0};
  for(let n=2;n<=8;n++){
    const total=n**(n-2);
    for(let code=0;code<total;code++){
      let z=code;const word=[];for(let k=0;k<n-2;k++){word.push(z%n);z=Math.floor(z/n)}
      const E=prufer(n,word),a=params(n,E),{p,t,m,G}=a;
      check(m<=t+Math.floor(t/2)-1,"component bound");
      check(m<=t+Math.max(0,p-2),"additive");
      if(p>=3&&m-t===p-2){check(n>=6*p-8&&t>=2*p-2,"min order");stat.eq3plus++}
      if(n<=6){
        const b=brute(n,E,G);check(t===b.t&&p===b.p&&m===b.m,"DP mismatch");stat.brute++;
        for(let mask=0;mask<(1<<E.length);mask++){
          const par=Array.from({length:n},(_,i)=>i),d=Array(n).fill(0);
          const root=v=>par[v]===v?v:(par[v]=root(par[v]));
          for(let j=0;j<E.length;j++)if((mask>>j)&1){const [u,v]=E[j];d[u]++;d[v]++;par[root(u)]=root(v)}
          if(d.some(x=>x>2))continue;
          const Q=new Map();for(let i=0;i<n;i++)Q.set(root(i),0);
          for(let j=0;j<E.length;j++)if(!((mask>>j)&1)){const [u,v]=E[j];Q.set(root(u),Q.get(root(u))+1);Q.set(root(v),Q.get(root(v))+1)}
          const k=Q.size,L=[...Q.values()].filter(x=>x===1).length;
          if(k>=3){check(m-t<=k-1-Math.ceil(L/2),"leaf bound");stat.leafCover++}
        }
      }
      stat.labelled++;
    }
  }
  function witness(p,t){
    const q=Math.min(p,Math.floor(t/2)+1),E=[],D=[];
    let n=0;
    function path(k,marks){const a=n;n+=k;for(let j=1;j<k;j++)E.push([a+j-1,a+j]);for(const j of marks)D.push(a+j);return a}
    function join(a,b){E.push([a,b])}
    let end;
    if(q===2){
      if(t%2===0){
        const marks=[];for(let j=0;j<2*t;j+=4)marks.push(j+1,j+2);
        path(2*t,marks);join(1,n++);
      }else{
        n=6;E.push([1,0],[1,2],[0,3],[0,5],[3,4]);D.push(1,0,3);end=2;
        for(let j=3;j<t;j+=2){const a=path(4,[1,2]);join(end,a);end=a+3}
      }
    }else{
      const odd=t%2;
      const a=odd?path(4,[1,2]):path(2,[0]);
      let prev=a+odd;end=a+(odd?3:1);
      for(let i=0;i<q-2;i++){const b=path(6,[1,4]);join(prev,b+1);prev=b+4}
      const b=path(2,[0]);join(prev,b);
      for(let j=2*q-2+odd;j<t;j+=2){const a=path(4,[1,2]);join(end,a);end=a+3}
    }
    let a=params(n,E);
    check(a.p===q,"initial path cover");
    while(a.p<p){join(D[0],n++);const b=params(n,E);check(b.p>=a.p&&b.p<=a.p+1,"leaf increment");a=b}
    check(D.length===t&&a.G.every(N=>N.some(v=>D.includes(v))),"witness domination");
    check(a.t===t&&a.p===p&&a.m===t+Math.min(p-2,Math.floor(t/2)-1),"joint extremum");
    if(p>=3&&t===2*p-2){check(n===6*p-8,"sharp min order");stat.minOrderWitnesses++}
    stat.witnesses++;
  }
  for(let p=2;p<=32;p++)for(let t=2;t<=64;t++)witness(p,t);
  return stat;
}
console.log(JSON.stringify(audit(), null, 2));

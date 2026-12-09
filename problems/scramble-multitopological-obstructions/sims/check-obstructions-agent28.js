// Exact integer max-flow and ordered-layout regression; no dependencies.
function validate(){
  function check(x,msg){if(!x)throw Error(msg)}
  let flowTests=0, deletionTests=0, fullWidthTests=0, brokenTests=0, protectedTests=0;
  let seed=381943;
  function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  function maxflow(n,edges,A,B){
    let s=n,t=n+1,N=n+2,C=Array.from({length:N},()=>Array(N).fill(0));
    for(let [u,v] of edges){C[u][v]++;C[v][u]++;}
    for(let a of A)C[s][a]=edges.length+1;
    for(let b of B)C[b][t]=edges.length+1;
    let f=0;
    for(;;){
      let prev=Array(N).fill(-1),q=[s];prev[s]=s;
      for(let i=0;i<q.length&&prev[t]<0;i++)for(let v=0;v<N;v++)if(prev[v]<0&&C[q[i]][v]>0){prev[v]=q[i];q.push(v)}
      if(prev[t]<0)return f;
      let d=Infinity;
      for(let v=t;v!==s;v=prev[v])d=Math.min(d,C[prev[v]][v]);
      for(let v=t;v!==s;v=prev[v]){C[prev[v]][v]-=d;C[v][prev[v]]+=d}
      f+=d;
    }
  }
  function width(n,edges,order){
    let p=Array(n);order.forEach((v,i)=>p[v]=i);
    check(order.length===n&&new Set(order).size===n,"bad order");
    let cuts=Array(n).fill(0),skip=Array(n).fill(0);
    for(let [u,v] of edges){let a=Math.min(p[u],p[v]),b=Math.max(p[u],p[v]);for(let i=a;i<b;i++)cuts[i]++;for(let i=a+1;i<b;i++)skip[i]++}
    return Math.max(...cuts,...skip.map(s=>s+1));
  }
  function cyclicOrder(n,g){return Array.from({length:n},(_,i)=>(g+1+i)%n)}
  function verify(n,k,edges,eggs,critical){
    check(new Set(eggs.flat()).size===eggs.flat().length&&eggs.length===k,"disjoint eggs");
    for(let i=0;i<eggs.length;i++)for(let j=i+1;j<eggs.length;j++){
      check(maxflow(n,edges,eggs[i],eggs[j])>=k,`egg cut ${n}/${k}/${i}/${j}`);flowTests++;
    }
    check(width(n,edges,cyclicOrder(n,critical[0][1]))<=k,"full width");fullWidthTests++;
    for(let [i,g] of critical){
      check(width(n,edges.filter((_,j)=>j!==i),cyclicOrder(n,g))<=k-1,`deletion width ${n}/${k}/${i}/${g}`);deletionTests++;
    }
  }
  function even(r,n){
    let edges=[],crit=[];
    for(let u=0;u<n;u++){
      for(let i=0;i<r-2;i++){crit.push([edges.length,u]);edges.push([u,(u+1)%n])}
      crit.push([edges.length,u]);edges.push([u,(u+2)%n])
    }
    const eggs=Array.from({length:2*r},(_,i)=>[2*i,2*i+1]);
    let adj=Array.from({length:n},()=>new Set());
    for(let [u,v] of edges){adj[u].add(v);adj[v].add(u)}
    check(adj.every(s=>s.size===4),"even distinct degree");
    verify(n,2*r,edges,eggs,crit);
  }
  function odd(r,L){
    // high path 0,1,...,h, low path h,h+1,...,n-1,0
    const h=2*r+1,n=h+L,low=Array.from({length:L+1},(_,i)=>(h+i)%n),edges=[],crit=[];
    for(let u=0;u<h;u++)for(let i=0;i<r+1;i++)edges.push([u,u+1]);
    const lowEdges=[];
    for(let j=0;j<L;j++){
      let m=r-(j>0?1:0)-(j<L-1?1:0);
      for(let i=0;i<m;i++){crit.push([edges.length,low[j]]);edges.push([low[j],low[j+1]]);lowEdges.push([low[j],low[j+1]])}
      if(j<L-1){crit.push([edges.length,low[j]]);edges.push([low[j],low[j+2]]);lowEdges.push([low[j],low[j+2]])}
    }
    const eggs=[...Array.from({length:2*r},(_,i)=>[i+1]),low];
    verify(n,2*r+1,edges,eggs,crit);
    // Random high-path reduced states. Contracted links have capacities <=r+1;
    // absent links split off path components. The low path is protected.
    for(let it=0;it<100;it++){
      let high=[0,...Array.from({length:h-1},(_,i)=>i+1).filter(()=>rnd(3)!==0),h], caps=Array.from({length:high.length-1},()=>rnd(r+2));
      if(it%2===0)caps=caps.map(c=>Math.max(1,c));
      let ee=lowEdges.slice();
      for(let i=0;i<caps.length;i++)for(let j=0;j<caps[i];j++)ee.push([high[i],high[i+1]]);
      const all=[...new Set([...low,...high])];
      if(caps.every(c=>c>0)){
        let adj=new Map(all.map(v=>[v,new Set()]));
        for(let [u,v] of ee){adj.get(u).add(v);adj.get(v).add(u)}
        check(low.every(v=>adj.get(v).size>=3),"protected low vertex");
        protectedTests++;
      }else{
        let first=caps.indexOf(0),last=caps.lastIndexOf(0);
        const order=[...high.slice(last+1,-1),...low,...high.slice(1,first+1),...high.slice(first+1,last+1)];
        // B-side stub must run from its remote tip toward B (already ordered).
        // A-side stub runs from A toward its tip (also already ordered).
        check(order.length===all.length&&new Set(order).size===all.length,"broken high layout");
        const idx=new Map(all.map((v,i)=>[v,i]));
        check(width(all.length,ee.map(([u,v])=>[idx.get(u),idx.get(v)]),order.map(v=>idx.get(v)))<=r+1,"broken high width");
        brokenTests++;
      }
    }
  }
  for(let r=3;r<=8;r++)for(let t of [0,1,7]){even(r,4*r+t);odd(r,4+t+r)}
  return {flowTests,deletionTests,fullWidthTests,protectedTests,brokenTests};
}
console.log(JSON.stringify(validate()));

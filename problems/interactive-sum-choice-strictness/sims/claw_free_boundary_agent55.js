// Exhaustive color-partition certificates. Run: node claw_free_boundary_agent55.js
function certificate() {
  const cases=[
    {n:5,edges:[[0,2],[0,3],[1,2],[1,3],[2,3],[0,4],[1,4]],target:10},
    {n:8,edges:[[0,2],[0,3],[1,2],[1,3],[2,3],[4,6],[4,7],[5,6],[5,7],[6,7],[1,4],[5,0]],target:17}
  ];
  function check({n,edges,target}) {
    const all=(1<<n)-1, pop=x=>{let s=0;while(x){x&=x-1;s++}return s},
    vertices=m=>Array.from({length:n},(_,i)=>i).filter(i=>m>>i&1);
    const adj=Array(n).fill(0);
    for(const [u,v] of edges){adj[u]|=1<<v;adj[v]|=1<<u}
    const e=Array.from({length:all+1},(_,m)=>edges.filter(([u,v])=>(m>>u&1)&&(m>>v&1)).length);
    const connected=m=>{if(!m)return false;let seen=m&-m;for(;;){let next=seen;for(const u of vertices(seen))next|=adj[u]&m;if(next===seen)return seen===m;seen=next}};
    const B=Array(all+1).fill(0);
    for(let m=1;m<=all;m++){
      const h=pop(m),z=e[m];let b=h+z;
      if(connected(m)){
        if(z===h-1)b=Math.min(b,Math.floor(3*h/2));
        if(vertices(m).every(u=>pop(adj[u]&m)===2))b=Math.min(b,Math.floor(3*(h+1)/2));
        if(z<h*(h-1)/2)b=Math.min(b,h+z-1);
      }
      const root=m&-m;
      for(let f=(m-1)&m;f;f=(f-1)&m)if(f&root){
        const r=m^f;b=Math.min(b,B[f]+B[r]+z-e[f]-e[r])
      }
      B[m]=b;
    }
    let count=0,failures=0,maxCertified=0;
    const a=Array(n).fill(-1);
    function partition(i,last){
      if(i<n){for(let c=0;c<=last+1;c++){a[i]=c;partition(i+1,Math.max(c,last))}return}
      count++;
      let best=n+edges.length;
      for(let f=0;f<=all;f++){
        if(edges.some(([u,v])=>(f>>u&1)&&(f>>v&1)&&a[u]===a[v]))continue;
        const u=all^f;
        const c=pop(f)+B[u]+vertices(u).reduce((s,v)=>s+new Set(vertices(adj[v]&f).map(w=>a[w])).size,0);
        best=Math.min(best,c);
      }
      maxCertified=Math.max(maxCertified,best);
      if(best>target)failures++;
    }
    partition(0,-1);
    return {n,target,partitions:count,failures,maxCertified,unconditionalBound:B[all]};
  }
  const out=cases.map(check);
  if(out[0].partitions!==52 || out[1].partitions!==4140 || out.some(x=>x.failures))throw Error(JSON.stringify(out));
  return out;
}
console.log(JSON.stringify(certificate(),null,2));

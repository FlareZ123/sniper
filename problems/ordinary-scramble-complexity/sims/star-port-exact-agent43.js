// Exact small-instance orientation oracle. Run with Node.js.
function exactThreshold(n, edges, k) {
  // Quotient edges [u,v,p] denote p matched port pairs. Internal star
  // multiplicity is >= k. Vertices are centers plus distinct ports.
  const full=(1<<n)-1, m=edges.length;
  const pop=x=>{let s=0;while(x){x&=x-1;s++}return s};
  const deg=Array(n).fill(0);
  for(const [u,v,p] of edges){deg[u]+=p;deg[v]+=p}
  if(Math.max(...deg)+1>=k)return {yes:true,gate:true,states:0,cuts:0};
  const cuts=[];
  for(let S=1;S<full;S+=2) {
    if(pop(S)===1||pop(S)===n-1)continue;
    let c=0;
    for(const [u,v,p] of edges) if(((S>>u)^(S>>v))&1)c+=p;
    if(c<k)cuts.push(S);
  }
  if(cuts.length>16)throw Error("Too many orientation bits for small-instance oracle");
  const count=1<<cuts.length, all=(1n<<BigInt(count))-1n;
  const one=cuts.map((_,j)=>{let b=0n;for(let i=0;i<count;i++)if(i&(1<<j))b|=1n<<BigInt(i);return b});
  const compat=Array(1<<n).fill(0n);
  for(let E=1;E<=full;E++){
    if(pop(E)<2)continue;
    let b=all;
    for(let j=0;j<cuts.length;j++){
      if((E&cuts[j])===E)b&=one[j];
      else if(!(E&cuts[j]))b&=all^one[j];
    }
    compat[E]=b;
  }
  let feasible=all, states=0;
  const prices=Array(1<<m).fill(0);
  for(let F=1;F<prices.length;F++){
    const bit=F&-F,j=31-Math.clz32(bit);prices[F]=prices[F^bit]+edges[j][2];
  }
  for(let D=0;D<=full;D++) for(let F=0;F<prices.length;F++){
    if(pop(D)+prices[F]>=k)continue;
    states++;
    const adj=Array(n).fill(0);
    for(let j=0;j<m;j++)if(!(F&(1<<j))){
      const [u,v]=edges[j];adj[u]|=1<<v;adj[v]|=1<<u;
    }
    let remain=full^D, witness=0n;
    while(remain){
      let C=remain&-remain, todo=C;remain^=C;
      while(todo){
        const bit=todo&-todo;todo^=bit;const v=31-Math.clz32(bit);
        const fresh=adj[v]&remain;C|=fresh;todo|=fresh;remain^=fresh;
      }
      let reach=C;
      for(let v=0;v<n;v++)if(C&(1<<v))reach|=adj[v]&D;
      witness|=compat[reach];
    }
    for(let j=0;j<m;j++)if(!(F&(1<<j))){
      const [u,v]=edges[j], pair=(1<<u)|(1<<v);
      if((pair&D)===pair)witness|=compat[pair];
    }
    feasible&=witness;
    if(!feasible)return {yes:false,gate:false,states,cuts:cuts.length};
  }
  return {yes:true,gate:false,states,cuts:cuts.length};
}
function runChecks(){
  let results=[];
  for(let n=2;n<=5;n++)for(let p=1;p<=6;p++){
    let E=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)E.push([u,v,p]);
    let K=n===2?p+1:n===3?3*p:Math.max(p*(n-1)+Math.min(n-1,p*(n-2)),2*p*(n-2));
    const a=exactThreshold(n,E,K),b=exactThreshold(n,E,K+1);
    if(!a.yes||b.yes)throw Error(JSON.stringify({n,p,K,a,b}));
    results.push({family:"complete",n,p,K,a,b});
  }
  for(let m of [3,4]){
    let E=[];for(let i=1;i<=m;i++)E.push([0,i,1]);
    for(let i=1;i<=m;i++)E.push([i,i===m?1:i+1,1]);
    const K=m+2,a=exactThreshold(m+1,E,K),b=exactThreshold(m+1,E,K+1);
    if(!a.yes||b.yes)throw Error(JSON.stringify({m,K,a,b}));
    results.push({family:"cone-cycle",n:m+1,K,a,b});
  }
  return {instances:results.length,thresholds:2*results.length,states:results.reduce((a,x)=>a+x.a.states+x.b.states,0),results};
}
console.log(JSON.stringify(runChecks(),null,2));

// Node.js, no dependencies. Exact core subset-partition DP and every individual edge deletion.
function verify(){
 const cases=[
 {name:"23-vertex planar witness",h:3,H:[[0,1],[1,2],[0,2]],L:7,a:[2,2,2]},
 {name:"triangle with even pendant leaves",h:3,H:[[0,1],[1,2],[0,2]],L:7,a:[2,2,3]},
 {name:"bridge plus triangle",h:4,H:[[0,1],[1,2],[0,2],[2,3]],L:9,a:[2,2,3,1]},
 {name:"four-cycle",h:4,H:[[0,1],[1,2],[2,3],[3,0]],L:9,a:[2,2,2,2]},
 {name:"tree",h:3,H:[[0,1],[1,2]],L:5,a:[1,2,1]},
 {name:"single edge",h:2,H:[[0,1]],L:3,a:[1,2]}
 ];
 function assert(p,msg){if(!p)throw Error(msg)}
 function maxPartition(n,ed,req){
  assert(n<=20,"core size bound");const a=new Int32Array(n);
  for(const [u,v] of ed){a[u]|=1<<v;a[v]|=1<<u}
  const N=1<<n,pc=new Uint8Array(N),good=new Uint8Array(N),dp=new Int16Array(N).fill(-1000);
  for(let s=1;s<N;s++)pc[s]=pc[s>>1]+(s&1);
  for(let s=1;s<N;s++){good[s]=1;for(let i=0;i<n;i++)if((s>>i&1)&&pc[s&a[i]]<req[i]){good[s]=0;break}}
  dp[0]=0;
  for(let s=1;s<N;s++){const root=s&-s;for(let t=s;t;t=(t-1)&s)if((t&root)&&good[t])dp[s]=Math.max(dp[s],1+dp[s^t])}
  return dp[N-1]
 }
 function isBridge(h,H,k){const seen=new Set([H[k][0]]);let more=true;while(more){more=false;for(let j=0;j<H.length;j++)if(j!==k){const [u,v]=H[j];if(seen.has(u)!==seen.has(v)){seen.add(u);seen.add(v);more=true}}}return !seen.has(H[k][1])}
 let total=0;const report=[];
 for(const {name,h,H,L,a} of cases){
  const n=h+L,d=new Array(h).fill(0);for(const [u,v] of H){d[u]++;d[v]++}
  const ed=H.map(e=>e.slice()),leaves=Array(n).fill(1);for(let i=0;i<h;i++){assert(a[i]>=d[i],"a>=d");leaves[i]=a[i]-d[i]}
  for(let i=0;i<L;i++)ed.push([h+i,h+(i+1)%L]);let p=h;
  for(let i=0;i<h;i++)for(let j=0;j<a[i];j++){assert(p<n,"disjoint assigned sets");ed.push([i,p]);leaves[p++]=2}
  const all=ed.map(e=>e.slice());let N=n;for(let i=0;i<n;i++)for(let j=0;j<leaves[i];j++)all.push([i,N++]);
  function reduceAndEval(graph){
   // The original core remains fixed; if a leaf is isolated, count it separately.
   const degree=Array(N).fill(0),attached=Array(n).fill(0),core=[];
   for(const [u,v] of graph){degree[u]++;degree[v]++;if(u<n&&v<n)core.push([u,v]);else{assert(u<n&&v>=n,"one private pendant endpoint");attached[u]++}}
   for(let j=n;j<N;j++)assert(degree[j]<=1,"leaf invariant");
   const req=Array.from({length:n},(_,i)=>Math.ceil(degree[i]/2)-attached[i]);
   const isolated=degree.slice(n).filter(x=>x===0).length;
   return maxPartition(n,core,req)+isolated
  }
  const base=reduceAndEval(all),r=(L-1)/2;assert(base===r+1,name+" base");
  let down=0,neutral=0,up=0;
  for(let k=0;k<all.length;k++){
   const actual=reduceAndEval(all.filter((_,i)=>i!==k));
   const target=k<H.length?(isBridge(h,H,k)?base:base-1):base+1;
   assert(actual===target,name+" deleted "+all[k]+" got "+actual+" want "+target);
   if(actual<base)down++;else if(actual===base)neutral++;else up++;total++;
  }
  assert(N===h+2*L+2*a.reduce((x,y)=>x+y,0)-2*H.length,"order formula");
  assert(all.length===2*L+3*a.reduce((x,y)=>x+y,0)-H.length,"edge formula");
  report.push({name,vertices:N,edges:all.length,M:base,down,neutral,up})
 }
 return {cases:report,totalEdgeDeletions:total}
}
console.log(JSON.stringify(verify(),null,2));

// Agent 26: independent Ferrers-row DP, component-type knapsack, exhaustive cut/avoidance profile.
// Node.js CommonJS, no dependencies. Run: node rook-review-agent26.js
function ferrersMax(a,b,e,memo=new Map()){
  if(a===0)return e===0?0:-Infinity;
  if(e<a||e>a*b)return -Infinity;
  const key=[a,b,e].join(",");
  if(memo.has(key))return memo.get(key);
  let best=-Infinity;
  for(let l=1;l<=Math.min(b,e);l++){
    best=Math.max(best,l*l+l+2*(e-l)+ferrersMax(a-1,l,e-l,memo));
  }
  memo.set(key,best);return best;
}
function connectedScore(a,b,e,memo){
  if(e<a+b-1||e>a*b)return -Infinity;
  return b*b+b+2*(e-b)+ferrersMax(a-1,b,e-b,memo);
}
function alternate(m,n,r,memo=new Map()){
  const types=[];
  for(let a=1;a<=m;a++)for(let b=1;b<=n&&a+b<=m-1;b++){
    let best=0;
    for(let e=a+b-1;e<=Math.min(a*b,m-2);e++)
      if((m+n)*e-connectedScore(a,b,e,memo)<r)best=e;
    if(best)types.push([a,b,best]);
  }
  const dp=Array.from({length:m+1},()=>new Int32Array(n+1));
  for(const [a,b,e] of types)for(let i=a;i<=m;i++)for(let j=b;j<=n;j++)
    dp[i][j]=Math.max(dp[i][j],dp[i-a][j-b]+e);
  return dp[m][n];
}
function original(m,n,r){
  const memo=new Map();
  function q(a,b,e){
    if(e<0||e>a*b)return -Infinity;
    if(!a||!b)return e===0?0:-Infinity;
    const k=[a,b,e].join(",");
    if(memo.has(k))return memo.get(k);
    const v=Math.max(q(a,b-1,e),b*(b+1)+2*(e-b)+q(a-1,b,e-b));
    memo.set(k,v);return v;
  }
  const types=[];
  for(let a=1;a<=m;a++)for(let b=1;b<=n&&a+b<=m-1;b++){
    let best=0;
    for(let e=a+b-1;e<=Math.min(a*b,m-2);e++){
      const z=e-a-b+1;
      const cut=(m+n)*e-a*a-b*b-a-b+2-4*z-q(a-1,b-1,z);
      if(cut<r)best=e;
    }
    if(best)types.push([a,b,best]);
  }
  const dp=Array.from({length:m+1},()=>new Int32Array(n+1));
  for(let i=1;i<=m;i++)for(let j=1;j<=n;j++){
    dp[i][j]=Math.max(dp[i-1][j],dp[i][j-1]);
    for(const [a,b,e] of types)if(i>=a&&j>=b)
      dp[i][j]=Math.max(dp[i][j],dp[i-a][j-b]+e);
  }
  return dp[m][n];
}
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
function check(cond,msg){if(!cond)throw Error(msg)}
function exhaustive(m,n){
  const N=m*n,d=m+n-2,g=(m-1)*n,M=1<<N,INF=32767;
  const adj=Array.from({length:N},(_,u)=>{
    let x=0;for(let v=0;v<N;v++)if(v!==u&&(Math.floor(u/n)===Math.floor(v/n)||u%n===v%n))x|=1<<v;
    return x;
  });
  const cut=new Int16Array(M),sz=new Uint8Array(M),mincut=new Int16Array(M);
  const minProfile=new Map();
  function component(mask){
    let c=mask&-mask,front=c;
    while(front){
      const bit=front&-front;front^=bit;
      const add=adj[31-Math.clz32(bit)]&mask&~c;
      c|=add;front|=add;
    }
    return c;
  }
  let largeMin=INF;
  for(let mask=1;mask<M;mask++){
    const bit=mask&-mask,rest=mask^bit;
    sz[mask]=sz[rest]+1;
    cut[mask]=cut[rest]+d-2*pop(adj[31-Math.clz32(bit)]&rest);
    if(sz[mask]<=N/2&&sz[mask]>=m-1)largeMin=Math.min(largeMin,cut[mask]);
    if(sz[mask]<=m-2&&component(mask)===mask){
      let rows=0,cols=0,x=mask;
      while(x){const t=x&-x,u=31-Math.clz32(t);x^=t;rows|=1<<Math.floor(u/n);cols|=1<<(u%n)}
      const key=[pop(rows),pop(cols),sz[mask]].join(",");
      minProfile.set(key,Math.min(minProfile.get(key)??INF,cut[mask]));
    }
  }
  check(largeMin>=g,"large cut "+[m,n,largeMin]);
  for(let mask=0;mask<M;mask++)mincut[mask]=sz[mask]<=N/2?cut[mask]:INF;
  for(let k=0;k<N;k++)for(let mask=0;mask<M;mask++)if(!(mask&(1<<k)))
    mincut[mask]=Math.min(mincut[mask],mincut[mask|(1<<k)]);
  const profile=new Int32Array(g+1);
  for(let mask=0;mask<M;mask++){
    let x=mask,need=0;
    while(x){const c=component(x);x^=c;need=Math.max(need,mincut[c]+1);if(need>g)break}
    if(need<=g)profile[need]=Math.max(profile[need],sz[mask]);
  }
  for(let r=1;r<=g;r++)profile[r]=Math.max(profile[r],profile[r-1]);
  const memo=new Map();
  for(const [key,value] of minProfile){
    const [a,b,e]=key.split(",").map(Number);
    check((m+n)*e-connectedScore(a,b,e,memo)===value,"component profile "+[m,n,key]);
  }
  let sn=0;
  for(let r=d;r<=g;r++){
    check(alternate(m,n,r,memo)===profile[r],"avoidance "+[m,n,r]);
    check(original(m,n,r)===profile[r],"original "+[m,n,r]);
    if(r+profile[r]<=N)sn=r;
  }
  return {m,n,subsets:M,componentProfiles:minProfile.size,thresholds:g-d+1,sn};
}
function main(){
  const exact=[];
  for(const [m,n] of [[2,2],[2,3],[2,4],[2,5],[3,3],[3,4],[3,5],[4,4],[4,5]])exact.push(exhaustive(m,n));
  const squares=[];
  let comparisons=0;
  for(let m=2;m<=16;m++)for(let n=m;n<=Math.min(20,m+3);n++){
    const memo=new Map(),d=m+n-2,g=(m-1)*n;
    let sn=0;
    for(let r=d;r<=g;r++){
      const a=alternate(m,n,r,memo),b=original(m,n,r);
      check(a===b,"DP disagreement "+[m,n,r]);
      comparisons++;
      if(r+a<=m*n)sn=r;
    }
    if(m===n)squares.push(sn);
  }
  return {exact,squares,comparisons};
}
console.log(JSON.stringify(main(),null,2));

"use strict";
function run() {
 const assert=(p,s)=>{if(!p)throw Error(s)};
 function make(m,j) {
   const n=m+(m-2)*(j-2), adj=Array.from({length:n},()=>new Set()), layer=Array.from({length:n},(_,i)=>i<m?i:-1), strips=[];
   const edge=(a,b)=>{adj[a].add(b);adj[b].add(a)};
   const square=xs=>{for(let a=0;a<xs.length;a++)for(let b=a+1;b<Math.min(a+3,xs.length);b++)edge(xs[a],xs[b]);};
   square(Array.from({length:m},(_,i)=>i));
   let next=m;
   for(let k=1;k<m-1;k++){const xs=[k-1,k+1];while(xs.length<j){layer[next]=k;xs.push(next++);}square(xs);strips.push(xs);}
   return {adj,layer,strips,n};
 }
 const gcd=(a,b)=>b===0n?a:gcd(b,a%b);
 const F=(a,b=1n)=>{if(b<0n){a=-a;b=-b;}const g=gcd(a<0n?-a:a,b);return[a/g,b/g]};
 const add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
 const neg=a=>[-a[0],a[1]], sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]);
 function terminalConductance(j){
  const adj=Array.from({length:j},(_,i)=>Array.from({length:j},(_,k)=>k).filter(k=>k!==i&&Math.abs(i-k)<=2));
  let A=Array.from({length:j-2},(_,i)=>Array.from({length:j-1},(_,k)=>F(BigInt(k===j-2?(adj[i+2].includes(0)?1:0):k===i?adj[i+2].length:adj[i+2].includes(k+2)?-1:0))));
  for(let i=0;i<j-2;i++){
    const p=A[i][i];assert(p[0]!==0n,"pivot");A[i]=A[i].map(x=>div(x,p));
    for(let k=0;k<j-2;k++)if(k!==i){const c=A[k][i];A[k]=A[k].map((x,l)=>sub(x,mul(c,A[i][l])));}
  }
  const f=[F(1n),F(0n),...A.map(a=>a[j-2])];
  return adj[0].reduce((s,k)=>add(s,sub(f[0],f[k])),F(0n));
 }
 let T=1n,S=1n,conductanceChecks=0,graphChecks=0,rankChecks=0;
 for(let j=3;j<=25;j++){[T,S]=[2n*T+S,T+S];let [a,b]=terminalConductance(j);assert(a===T&&b===S,"conductance "+j);conductanceChecks++}
 for(let m=3;m<=18;m++)for(let j=3;j<=14;j++){
  const {adj,layer,strips,n}=make(m,j);
  assert(adj.reduce((s,x)=>s+x.size,0)/2===2*n-3,"edge count");
  assert(Math.max(...adj.map(x=>x.size))<=7,"max degree");
  for(let k=0;k<m-1;k++)for(let u=0;u<n;u++)for(const v of adj[u])if(layer[u]<=k&&layer[v]>k){
    assert((u===k&&v===k+1)||strips.slice(Math.max(0,k-1),Math.min(strips.length,k+1)).some(xs=>xs.includes(u)&&xs.includes(v)),"cut locality");
  }
  graphChecks++;
  for(const xs of strips)for(let t=2;t<j;t++){
   const f=Array(n).fill(t-1);for(let i=0;i<j;i++)f[xs[i]]=Math.max(0,t-i);
   const dp=f.map((x,u)=>(u<m?8:0)-[...adj[u]].reduce((s,v)=>s+x-f[v],0));
   assert(dp.every(x=>x>=0)&&dp[xs[t]]>0,"rank witness");
   rankChecks++;
  }
 }
 return {conductanceChecks,graphChecks,rankChecks};
}
console.log(JSON.stringify(run()));

"use strict";
function run() {
 const assert=(p,s)=>{if(!p)throw Error(s)};
 const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
 function word(p){
  const n=p*p, prev=new Int32Array(n).fill(-1), step=new Int8Array(n), Q=new Int32Array(n);
  const start=p,target=2*p-1; let a=0,b=1; Q[0]=start;prev[start]=start;
  while(a<b&&prev[target]<0){const id=Q[a++],s=Math.floor(id/p),t=id%p;
   for(const k of [2,4]){const v=((k+1)*s+k*t)%p*p+(s+t)%p;if(prev[v]<0){prev[v]=id;step[v]=k;Q[b++]=v}}
  }
  assert(prev[target]>=0,"no modular word");let z=target,w=[];while(z!==start){w.push(step[z]);z=prev[z]}return w.reverse();
 }
 function det(M){let n=M.length;if(n===0)return 1n;let A=M.map(x=>x.slice()),prev=1n,sgn=1n;for(let i=0;i<n-1;i++){if(A[i][i]===0n){let j=i+1;while(j<n&&A[j][i]===0n)j++;if(j===n)return 0n;[A[i],A[j]]=[A[j],A[i]];sgn=-sgn;}let d=A[i][i];for(let j=i+1;j<n;j++){for(let k=i+1;k<n;k++){let x=A[j][k]*d-A[j][i]*A[i][k];assert(x%prev===0n,"Bareiss");A[j][k]=x/prev;}A[j][i]=0n}prev=d;}return sgn*A[n-1][n-1];}
 let primeChecks=0,rankChecks=0,maxLength=0,maxVertices=0;
 for(let p=3;p<=211;p+=2){if(Array.from({length:Math.floor(Math.sqrt(p))-1},(_,i)=>i+2).some(d=>p%d===0))continue;
  const w=word(p);let T=1n,S=1n,cols=1,rungs=new Set([0]);for(const k of w){[T,S]=[BigInt(k+1)*T+S,BigInt(k)*T+S];cols+=k/2;rungs.add(cols-1)}
  assert(T%BigInt(p)===0n&&S%BigInt(p)===1n&&gcd(T,S)===1n,"modular count");
  const n=2*cols,adj=Array.from({length:n},()=>new Set());
  const e=(a,b)=>{adj[a].add(b);adj[b].add(a)};
  for(let i=0;i<cols;i++){if(rungs.has(i))e(2*i,2*i+1);if(i+1<cols){e(2*i,2*i+2);e(2*i+1,2*i+3)}}
  const L=adj.map((ns,i)=>Array.from({length:n},(_,j)=>BigInt(i===j?ns.size:ns.has(j)?-1:0)));
  const minor=(m)=>L.slice(0,m).map(a=>a.slice(0,m));
  assert(det(minor(n-1))===T&&det(minor(n-2))===S,"tree/forest counts");
  assert(Math.max(...adj.map(x=>x.size))<=3&&adj[n-1].size===2&&adj[n-2].size===2,"degree");
  for(let t=0;t<cols;t++){
   const f=Array.from({length:n},(_,i)=>Math.max(0,Math.floor(i/2)-t));
   const Dp=f.map((x,i)=>(i>=n-2?1:0)-[...adj[i]].reduce((s,j)=>s+x-f[j],0));
   assert(Dp.every((x,i)=>x===(Math.floor(i/2)===t?1:0)),"pair witness");rankChecks++;
  }
  maxLength=Math.max(maxLength,w.length);maxVertices=Math.max(maxVertices,n);primeChecks++;
 }
 const K=128,T=[0n,1n];for(let j=2;j<=K;j++)T.push(4n*T[j-1]-T[j-2]);const U=[0n,1n];
 let gcdChecks=0,primitiveChecks=0;
 for(let j=2;j<=K;j++){let v=T[j];for(let k=1;k<j;k++)if(j%k===0){assert(v%U[k]===0n,"primitive factor");v/=U[k]}U.push(v);primitiveChecks++}
 for(let i=1;i<=K;i++)for(let j=1;j<=K;j++){assert(gcd(T[i],T[j])===T[Number(gcd(BigInt(i),BigInt(j)))],"strong divisibility");gcdChecks++}
 return {primeChecks,rankChecks,maxLength,maxVertices,gcdChecks,primitiveChecks};
}
console.log(JSON.stringify(run()));

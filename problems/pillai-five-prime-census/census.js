"use strict";
// Exact, uncapped BigInt replay. Run: node census.js
function replay(r) {
  function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
  function prime(n){
    if(n<2n)return false;
    if(n%2n===0n)return n===2n;
    for(let d=3n;d*d<=n;d+=2n)if(n%d===0n)return false;
    return true;
  }
  let nodes=0, pairs=0, max=0n, hits=[];
  function rec(m,A,last,t){
    nodes++;
    if(gcd(m,A)!==1n)return;
    let c=A,d=m,p=last;
    for(let i=0;i<t;i++){do{p++}while(!prime(p));c*=2n*p-1n;d*=p;}
    let lo=c/d+1n, hi=((1n<<BigInt(t))*A-1n)/m;
    const odd=m>1n&&m%2n===1n;
    if(odd&&lo%2n)lo++;
    if(lo>hi)return;
    if(t===2){
      for(let k=lo;k<=hi;k+=odd?2n:1n){
        const D=4n*A-k*m, K=4n*A*A-D*(A+1n);
        if(K<=0n)continue;
        let x=last+1n;
        if(x<=2n*A/D)x=2n*A/D+1n;
        for(;(D*x-2n*A)**2n<K;x++){
          if(!prime(x))continue;
          pairs++;
          const u=D*x-2n*A;
          if(K%u)continue;
          const z=K/u+2n*A;
          if(z%D)continue;
          const y=z/D;
          if(y>x&&prime(y)&&(A*(2n*x-1n)*(2n*y-1n)+1n)%(m*x*y)===0n)
            hits.push({prefix:String(m),p:String(x),q:String(y),n:String(m*x*y),k:String(k)});
        }
      }
      return;
    }
    const D=(1n<<BigInt(t))*A-hi*m;
    const b=BigInt(t)*(1n<<BigInt(t-1))*A/D;
    if(b>max)max=b;
    for(let x=last+1n;x<=b;x++)if(prime(x))rec(m*x,A*(2n*x-1n),x,t-1);
  }
  rec(1n,1n,1n,r);
  return {r,nodes,pairs,max:String(max),hits};
}
const results = [2,3,4,5].map(replay);
console.log(JSON.stringify(results,null,2));
if(results.slice(0,3).some(x=>x.hits.length)||results[3].hits.length!==1||results[3].hits[0].n!=="23492890653051") throw Error("unexpected census");

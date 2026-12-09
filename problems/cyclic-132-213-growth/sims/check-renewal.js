// Node >=18, exact integer certificate. No dependencies.
"use strict";
const assert=require("node:assert/strict");
const K=22, dp=Array.from({length:K+1},()=>new Map()), h=Array(K+1).fill(0n);
dp[0].set("2,0,2,1",1n);
function moves(p) {
 const a=p[0], b=p.at(-1);
 assert(a>b&&b>0);
 const out=[[a-b,[2*a-b,...p.slice(1,-1),a]]];
 for(const q of [p,[...p].reverse()]){
  const [u,w]=q;
  if(w>0)out.push([w,[u+2*w,...q.slice(2),w]]);
  out.push([u,[2*u,...q.slice(1),u]]);
 }
 return out;
}
for(let j=0;j<=K;j++)for(const [key,m] of dp[j]){
 const p=key.split(",").map(Number);
 for(const [d,q] of moves(p)){
  assert(d>0&&q[0]>q.at(-1)&&q.filter(x=>x===0).length===1);
  if(j+d>K)continue;
  if(q[0]===2&&q.at(-2)===2&&q.at(-1)===1)h[j+d]+=m;
  else{const k=q.join(",");dp[j+d].set(k,(dp[j+d].get(k)||0n)+m);}
 }
}
assert.deepEqual(h.map(Number),[0,1,0,0,0,1,0,2,1,3,4,11,6,16,25,53,42,94,119,247,264,501,584]);
let num=0n;for(let j=1;j<=K;j++)num+=h[j]*100n**BigInt(2*j)*129n**BigInt(2*(K-j));
const den=129n**BigInt(2*K);
assert(num>den);
function cyclic(p){let n=p.reduce((a,b)=>a+b,0),x=n,pi=[];for(const a of p){x-=a;for(let j=1;j<=a;j++)pi.push(x+j)}let v=1,k=0;do{v=pi[v-1];k++}while(v!==1&&k<=n);return k===n}
assert(cyclic([2,2,2,1]));assert(cyclic([2,1,2,1]));
console.log("PASS h =",h.map(String).join(","));
console.log("PASS exact comparison numerator - denominator =",String(num-den));

// Exact attainable rooted profiles for triangle-free cacti, n <= 39.
// Run: node cactus_profile_agent24.js
"use strict";
const N=39,R=Array.from({length:N+1},()=>new Set()), A=Array.from({length:N},()=>new Set()), B=Array.from({length:N},()=>new Set()), S=Array.from({length:N},()=>Array.from({length:4},()=>new Set()));
const pack=(a,b,c=0)=>a+64*b+4096*c, p2=x=>[x%64,(x>>6)%64],p3=x=>[x%64,(x>>6)%64,(x>>12)%64];
R[1].add(pack(1,1));A[0].add(0);S[0][0].add(pack(0,63,0));
let min=[1],peak=0,total=0;
for(let n=1;n<N;n++){
 for(let a=1;a<=n;a++)for(const r of R[a]){const[d,b]=p2(r);for(let q=0;q<4;q++)for(const z of S[n-a][q]){const[s,m,M]=p3(z);S[n][Math.min(3,q+1)].add(pack(s+d,Math.min(m,d),Math.max(M,b)));}}
 for(const r of R[n])B[n].add(r);
 for(const z of S[n][3]){const[s,m,M]=p3(z);B[n].add(pack(s-m,Math.max(s,M)));}
 for(let a=1;a<=n;a++)for(const u of B[a]){const[g,e]=p2(u);for(const v of A[n-a]){const[G,E]=p2(v);A[n].add(pack(g+G,Math.max(e,E)));}}
 for(const v of A[n]){const[g,e]=p2(v);R[n+1].add(pack(g+1,Math.max(g+1,e)));}
 min.push(Math.min(...Array.from(R[n+1],x=>p2(x)[1])));
 peak=Math.max(peak,S[n].reduce((s,x)=>s+x.size,0));total+=R[n+1].size;
}
const expected=[1,2,3,3,4,5,5,6,7,7,8,8,9,9,9,9,10,11,11,12,12,13,13,13,13,14,15,15,16,16,17,17,17,17,18,18,19,19,19];
function check(p,msg){if(!p)throw Error(msg)}
check(JSON.stringify(min)===JSON.stringify(expected),"minima");
check(peak===4660&&total===2150,"profile counts");
check(min.findIndex((b,i)=>2*b<i+1)+1===39,"least failure");
console.log(JSON.stringify({min,peakSequenceProfiles:peak,totalRootProfiles:total,minimumCounterexampleOrder:39}));

#!/usr/bin/env node
"use strict";
/*
Exact all-even rank-five signed minimum at total seven.
Agent115, 14 December 2026.
Specializes Agent83's complete mod-eight residue theorem and parity-zero
normal forms; see residue-minima-rank45-agent83.md, Sections 2 and 4.
No positive-weight filter is imposed: every integer signed system is covered.
All polynomial certificates use BigInt; the residue DP uses exact 32-bit sets.
*/
function xperm(a,t){let z=0;for(let i=0;i<32;i++)if((a>>>i)&1)z|=1<<(i^t);return z>>>0}
function subsetxor(c){const dp=Array(c.length+1).fill(0);dp[0]=1;let n=0;for(const t of c){for(let k=n;k>=0;k--)dp[k+1]=(dp[k+1]|xperm(dp[k],t))>>>0;n++;}return dp}
function balance(cnt,S){const L=cnt.length,M=cnt.reduce((s,x)=>s+x,0),mod=(x,y)=>(x%y+y)%y;let a=Math.floor(S/M)-L+1,B=cnt.reduce((s,c,i)=>s+c*(a+mod(i-a,L)),0);while(B+L*cnt[mod(a,L)]<S){B+=L*cnt[mod(a,L)];a++;}let k=(S-B)/L; if(!Number.isInteger(k)||k<0||k>cnt[mod(a,L)])throw Error("balance");const c=Array.from({length:L},(_,j)=>cnt[mod(a+j,L)]).concat([k]);c[0]-=k;while(c[0]===0){c.shift();a++;}while(c[c.length-1]===0)c.pop();return{a,c}}
function choose(n,k){if(k<0||k>n)return 0n;let v=1n;for(let j=1;j<=k;j++)v=v*BigInt(n-j+1)/BigInt(j);return v;}
function transform(w,v){let a=Math.min(w.a,v.a),d=Math.max(w.a+w.c.length,v.a+v.c.length)-a-1,c=Array(d+1).fill(0n);for(const [p,sgn]of[[w,1n],[v,-1n]])for(let i=0;i<p.c.length;i++)c[p.a+i-a]+=sgn*BigInt(p.c[i]);return c.map((_,k)=>c.slice(0,k+1).reduce((s,z,j)=>s+z*choose(d-j,k-j),0n));}
function assert(c,m){if(!c)throw Error(m)}
const patterns=new Map();let normalForms=0,feasibleSplits=0;
function process(mons){
 const C=[[],[],[],[]];let target=0,odd=0;
 for(let t=1;t<32;t++){
  let q=0;for(const m of mons)if((t&m)===m)q+=2;q&=7;
  C[q&3].push(t);if(q>=4){target^=t;odd^=1;}
 }
 assert(C[1].length===0&&C[3].length===0,"parity-zero normal form");
 const n=C.map(x=>x.length),dp=C.map(subsetxor);
 for(let a=0;a<=n[0];a++)for(let c=0;c<=n[2];c++){
  if(((a+c)&1)!==odd)continue;
  if(!(dp[0][a]&xperm(dp[2][c],target)))continue;
  const counts=[n[0]-a,0,n[2]-c,0,a,0,c,0];
  patterns.set(counts.join(","),counts);feasibleSplits++;
 }
 normalForms++;
}
for(let h=0;h<=2;h++)for(let l=0;l<32;l++){
 const mons=[];for(let i=0;i<h;i++)mons.push(3<<(2*i));
 for(let i=0;i<5;i++)if((l>>i)&1)mons.push(1<<i);
 process(mons);
}
assert(normalForms===96&&feasibleSplits===9920&&patterns.size===562,"enumeration totals");
const target={a:2,c:[9,0,19,0,3]};
let strictDominance=0,equalitySpectra=0;
for(const cnt of patterns.values()){
 const w=balance(cnt,112),certificate=transform(w,target);
 assert(certificate.every(x=>x>=0n),"uncertified balanced spectrum "+JSON.stringify(w));
 if(certificate.every(x=>x===0n)){equalitySpectra++;assert(JSON.stringify(w)===JSON.stringify(target),"zero certificate");}
 else strictDominance++;
}
assert(strictDominance===561&&equalitySpectra===1,"dominance totals");
// Literal direct sum of a three-column and a four-column circuit.
const labels=[1,2,3,4,8,16,28],hist=Array(8).fill(0);
function parity(n){let out=0;while(n){out^=n&1;n>>>=1;}return out}
for(let t=0;t<32;t++){const w=labels.reduce((s,g)=>s+parity(t&g),0);hist[w]++}
assert(JSON.stringify(hist)===JSON.stringify([1,0,9,0,19,0,3,0]),"literal attaining construction");
// c=z_a=1 in rank six: even lower E3*E4, odd lower 8*x^3+24*x^5.
// Subtract P_A and divide by x^2. Certify on 0<x<=1/5 by x=t/(5*(1+t)).
const b=[3n,-16n,7n,16n,-7n,0n,-3n];
const intervalCertificate=b.map((_,k)=>b.slice(0,k+1).reduce((s,c,j)=>s+c*5n**BigInt(6-j)*choose(6-j,k-j),0n));
assert(intervalCertificate.every(x=>x>0n),"coefficient-one interval comparison");
assert(intervalCertificate[6]===3072n,"closed endpoint x=1/5");
console.log(JSON.stringify({normalForms,feasibleSplits,residuePatterns:patterns.size,strictDominance,equalitySpectra,allScaleEvenRankFive:"PASS",rankSixCoefficientOneRange:"0<x<=1/5",intervalCertificate:intervalCertificate.map(String),status:"PASS"}));


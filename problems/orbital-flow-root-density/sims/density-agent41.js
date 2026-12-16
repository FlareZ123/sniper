// Exact finite checks for the density theorem (Node.js, no dependencies).
// All inequalities use BigInt; no floating-point root tests.
// The analytic density proof is in ../im-results/density-and-quotients-agent41.md.
"use strict";
const assert = require("node:assert/strict");
const abs = n => n<0n ? -n : n;
function mag(p,q,a,b) {
  const N=abs(p-q)**BigInt(a)*abs(p-2n*q)*abs(p-3n*q)**BigInt(b);
  const D=q**BigInt(a+b+1);
  return N>D ? 1 : N<D ? -1 : 0;
}
function negative(p,q,a,b) {
  return ((p<q ? a : 0)+(p<2n*q ? 1 : 0)+(p<3n*q ? b : 0))%2===1;
}
function bracket(lo,hi,q,cap=300) {
  for(let b=1;b<=cap;b++) for(let a=1;a<=cap;a++) {
    if(!negative(lo,q,a,b)||!negative(hi,q,a,b)) continue;
    if(mag(lo,q,a,b)*mag(hi,q,a,b)<0) return [a,b];
  }
  throw Error("No certificate within finite cap");
}
// Check nonempty rational subintervals inside each of (0,1),(1,2),(2,3).
// Each witness gives a real root by IVT, with exact sign inequalities.
let brackets=0, maxA=0,maxB=0;
for(let interval=0;interval<3;interval++) {
  for(let j=1;j<=8;j++) {
    const q=10n, lo=BigInt(10*interval+j), hi=lo+1n;
    const [a,b]=bracket(lo,hi,q);
    assert(negative(lo,q,a,b)&&negative(hi,q,a,b));
    assert(mag(lo,q,a,b)*mag(hi,q,a,b)===-1);
    brackets++; maxA=Math.max(maxA,a);maxB=Math.max(maxB,b);
    console.log("interval",String(lo)+"/10",String(hi)+"/10","a,b",a,b);
  }
}
// Independent graph-side brute-force flow count over cyclic groups.
// Assign every edge a nonzero residue; enforce conservation at each vertex.
function flows(edges,n,q) {
  const balance=Array(n).fill(0);let count=0;
  function go(i) {
    if(i===edges.length) {
      if(balance.every(x=>x%q===0)) count++;
      return;
    }
    const [u,v]=edges[i];
    for(let x=1;x<q;x++) {
      balance[u]+=x;balance[v]-=x;
      go(i+1);balance[u]-=x;balance[v]+=x;
    }
  }
  go(0);return count;
}
let k4=[];
for(let u=0;u<4;u++)for(let v=u+1;v<4;v++)k4.push([u,v]);
const triangle=[[0,1],[1,2],[2,0]];
const wedge=[...k4,...triangle.map(([u,v])=>[u===0?0:u+3,v===0?0:v+3])];
for(const q of [3,4,5]) {
  const F=(q-1)*(q-2)*(q-3);
  assert.equal(flows(k4,4,q),F);
  assert.equal(flows(wedge,6,q),F*(q-1));
}
// Explicit C2-orbit count on two copies of a cycle, glued at a vertex.
for(const q of [3,4,5,7]) {
  const reps=new Set();
  for(let i=1;i<q;i++)for(let j=1;j<q;j++)
    reps.add([Math.min(i,j),Math.max(i,j)].join(","));
  assert.equal(reps.size,(q-1)*q/2);
}
console.log({brackets,maxA,maxB,graphChecks:6,orbitChecks:4});

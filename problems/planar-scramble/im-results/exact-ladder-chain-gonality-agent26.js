// Node >= 16; exact integer residue-state DP for the ladder-chain theorem.
"use strict";
function ladder(j) {
  const w=[1,2];
  for(let i=2;i<j;i++) w.push(4*w[i-1]-w[i-2]-1);
  const T=3*w[j-1]-w[j-2]-1;
  const mod=x=>(x%T+T)%T;
  const W=[...new Set(w.flatMap(x=>[mod(x),mod(1-x)]))];
  const ell=Array(T).fill(Infinity), queue=[0]; ell[0]=0;
  for(let i=0;i<queue.length;i++) for(const x of W){
    const y=mod(queue[i]+x);
    if(ell[y]===Infinity){ell[y]=ell[queue[i]]+1;queue.push(y);}
  }
  const rho=ell.map((_,x)=>1+Math.max(...W.map(y=>ell[mod(x-y)])));
  return {T,W,ell,rho,mod};
}
let checked=0;
for(let j=2;j<=8;j++){
  const {T,W,ell,rho,mod}=ladder(j);
  // 54 >= the conjectured minimum for all tested g<=100.
  // The DP enumerates *every* local rank-one class of degree <=cap.
  const cap=Math.min(T,54), E=new Map();
  for(let q=1;q<=cap;q++) for(let x=0;x<T;x++) if(rho[x]<=q){
    const u=q-ell[mod(q-x)],v=q-ell[x],k=u*(cap+1)+v;
    if(u<=0||v<=0) throw Error("nonpositive rank-one maximum");
    if(!E.has(k)||E.get(k).q>q) E.set(k,{u,v,q});
  }
  let dp=Array.from({length:cap+1},(_,x)=>x||Infinity);
  for(let g=1;g<=100;g++){
    const next=Array(cap+1).fill(Infinity);
    for(const {u,v,q} of E.values()) next[v]=Math.min(next[v],dp[u]+q-u);
    dp=next;
    const got=Math.min(...dp);
    const expected=Math.min(T,j===2?Math.ceil((g+2)/2):Math.min(g+1,Math.ceil((g+6)/2)));
    if(got!==expected)throw Error([j,g,got,expected].join(" "));
    checked++;
  }
  console.log({j,T,residues:W.length,transitions:E.size,checks:100});
}
console.log("Passed",checked,"exact comparisons.");

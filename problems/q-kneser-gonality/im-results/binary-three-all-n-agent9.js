'use strict';
const assert=require('node:assert/strict');
function subspaces(n,k){
 let ret=[];
 function comb(p,start){
  if(p.length===k){
   let free=[];
   for(let i=0;i<k;i++)for(let j=p[i]+1;j<n;j++)
    if(!p.includes(j))free.push([i,j]);
   for(let a=0;a<1<<free.length;a++){
    let rows=p.map(j=>1<<j);
    for(let z=0;z<free.length;z++)
     if((a>>z)&1)rows[free[z][0]]|=1<<free[z][1];
    let span=[0];for(let x of rows)span=span.concat(span.map(v=>v^x));
    ret.push(span.slice(1).reduce((s,v)=>s|(1n<<BigInt(v)),0n));
   }
   return;
  }
  for(let j=start;j<n-(k-p.length)+1;j++)comb([...p,j],j+1);
 }
 comb([],0);return ret;
}
function mask(b){
 let p=[0];for(let x of b)p=p.concat(p.map(y=>y^x));
 assert.equal(new Set(p).size,8);
 return p.slice(1).reduce((s,x)=>s|(1n<<BigInt(x)),0n);
}
for(const [n,N,B] of [
 [7,11811,[[5,25,66],[1,34,82],[30,47,70],[6,51,72],[2,20,104],[15,23,39]]],
 [8,97155,[[176,157,159],[66,227,137],[237,209,244],[191,192,160],[236,108,53]]]
]){
 const S=B.map(mask),A=subspaces(n,3);
 assert.equal(A.length,N);assert.equal(new Set(A).size,N);
 assert(S.every(x=>A.includes(x)));
 assert(S.every((x,i)=>S.slice(i+1).every(y=>!(x&y))));
 const trans=A.filter(w=>S.every(x=>x&w));
 assert.equal(trans.length,0);
 console.log({n,vertices:N,centers:S.length,transversals:trans.length});
}

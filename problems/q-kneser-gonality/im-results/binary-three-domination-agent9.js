// Exact normalized partial-spread enumeration for K_2(6,3,1).
'use strict';
const assert=require('node:assert/strict');
function subspaces(n,k){
 const ret=[];
 function comb(p,start){
  if(p.length===k){
   const free=[];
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
const A=subspaces(6,3),N=A.length;
assert.equal(N,1395);assert.equal(new Set(A).size,N);
const nb=A.map(x=>A.reduce((s,y,j)=>x&y?s:s|1n<<BigInt(j),0n));
const bits=Array.from({length:N},(_,j)=>1n<<BigInt(j));
const all=(1n<<BigInt(N))-1n;
const mask=vs=>vs.reduce((s,v)=>s|1n<<BigInt(v),0n);
const U=A.indexOf(mask([1,2,3,4,5,6,7]));
const V=A.indexOf(mask([8,16,24,32,40,48,56]));
const W=A.indexOf(mask([9,18,27,36,45,54,63]));
assert(U>=0&&V>=0&&W>=0);
assert((nb[U]&bits[V])&&(nb[U]&bits[W])&&(nb[V]&bits[W]));
const cand=nb[U]&nb[V]&nb[W];
const cn=bits.map((b,j)=>cand&b?j:-1).filter(j=>j>=0);
assert.equal(cn.length,48);
let num=0;
function dfs(start,cl,cs,union){
 if(cl.length===4){
  num++;
  let R=all&~union,c=0;while(R){R&=R-1n;c++}
  assert.equal(c,14);
  return;
 }
 for(let z=start;z<cn.length;z++){
  const j=cn[z];
  if(cs&bits[j])dfs(z+1,[...cl,j],cs&nb[j],union|nb[j]);
 }
}
dfs(0,[],cand,nb[U]|nb[V]|nb[W]);
assert.equal(num,120);
console.log({vertices:N,commonNeighbors:cn.length,normalizedSevenCliques:num,transversalsEach:14});

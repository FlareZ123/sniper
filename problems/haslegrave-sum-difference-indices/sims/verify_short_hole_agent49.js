/* Agent49, exact finite-state and graph replay, Node.js >=14. */
"use strict";
const assert=require("assert");
const M=8,K=M*(M-1)+1;
const cases=[
 [1,1,[0,16,32],[56,26,8,0]],
 [1,2,[0,16,32,47,32],[168,102,56,24,8,0]],
 [1,3,[0,16,6,28,15,16],[280,190,128,84,36,18,0]],
 [2,1,[0,16,32,47,28],[196,116,60,24,4,0]],
 [3,1,[0,16,32,42,12,2,11,14],[392,262,168,104,64,44,24,12,0]],
 [4,1,[0,16,23,18,7,0],[490,340,232,156,72,36,0]]
];
function masks(n,k){return Array.from({length:2**n},(_,x)=>x).filter(x=>x.toString(2).replace(/0/g,"").length===k)}
function flip(x,n,i){const j=(i+1)%n;return ((x>>i)&1)!==((x>>j)&1)?x^(1<<i)^(1<<j):null}
for(const [a,b,word,expected] of cases){
 let S=new Set(masks(8,a).flatMap(x=>masks(7,b).map(y=>128*x+y)));
 const counts=[S.size];
 for(const q of word){
  const i=Math.floor(q/7),j=q%7,T=new Set();
  for(const z of S){
   const x=z>>7,y=z&127,u=flip(x,8,i),v=flip(y,7,j);
   if(u!==null)T.add(128*u+y);
   if(v!==null)T.add(128*x+v);
   if(u!==null&&v!==null)T.add(128*u+v);
  }
  S=T;counts.push(S.size);
 }
 assert.deepStrictEqual(counts,expected);assert.strictEqual(S.size,0);
 console.log("mortal",a,b,counts.join(","));
}
const reverse=L=>Array.from({length:L-1},(_,r)=>Array.from({length:L-1-r},(_,j)=>j)).flat();
const long=[],short=[];let last=-1;
function schedule(predicate,step,arr){
 let i=last+step;
 while(!predicate(i))i++;
 assert(i-last>=step);assert(predicate(i));
 arr.push(i);last=i;
}
for(const j of reverse(M))schedule(i=>(i-1)%M===j,K+1,long);
for(const j of reverse(M-1))schedule(i=>i%(M-1)===j,K+1,long);
for(const j of [0,2,4])schedule(i=>i%(M-1)===j,K+1,long);
for(const [,,word] of cases)for(const q of word)schedule(i=>(i-1)%M===Math.floor(q/7)&&i%(M-1)===q%7,K+1,long);
for(const j of reverse(M-1))schedule(i=>i%(M-1)===j,K+M+1,short);
const n=last+K+M+1,L=new Set(long),S=new Set(short);
assert.deepStrictEqual([n,long.length,short.length,long[0],long[long.length-1],short[0],short[short.length-1]],[7360,85,21,57,5817,5887,7294]);
assert.strictEqual(L.size,long.length);assert.strictEqual(S.size,short.length);
const adj=Array.from({length:2*n},()=>[]);let edges=0;
function add(i,j){adj[i].push(n+j);adj[n+j].push(i);edges++}
for(let i=0;i<n;i++){add(i,i);if(i+1<n&&!S.has(i))add(i+1,i);if(i+M<n&&!L.has(i))add(i+M,i)}
const vis=new Set([0]),q=[0];for(let z=0;z<q.length;z++)for(const v of adj[q[z]])if(!vis.has(v)){vis.add(v);q.push(v)}
assert.strictEqual(vis.size,2*n);assert.strictEqual(edges,21965);assert.strictEqual(Math.max(...adj.map(x=>x.length)),3);
console.log("PASS",2*n,edges,long.length,short.length);

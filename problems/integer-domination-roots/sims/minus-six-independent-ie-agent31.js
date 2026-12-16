#!/usr/bin/env node
"use strict";
// Agent 31 independent mathematical review, 2026-11-30.
// Source certificate: a10b9fc5fd0ababa394f7f896f575b4da3233c72,
// blob 71a1174e2316b2f0d4c0e1a635b75d6923abea6a.
// Independent method: inclusion-exclusion over failed domination demands,
// rather than enumeration of selected dominating subsets.
// Run: node minus-six-independent-ie-agent31.js
const GADGETS=[
 [10,1,0,[]],
 [1,6,5,[[0,4],[0,5],[1,3],[1,4],[2,3],[2,4]]],
 [1,7,4,[[0,1],[0,2],[0,4],[0,5],[0,6],[1,2],[2,3],[2,5],[3,4]]],
 [1,7,2,[[0,3],[0,4],[1,2],[1,4],[1,6],[2,3],[3,4],[3,5],[4,5],[5,6]]],
 [1,7,0,[[0,3],[0,6],[1,2],[1,5],[2,4],[2,6],[3,4],[3,5],[4,5],[4,6],[5,6]]],
 [2,7,2,[[0,3],[0,6],[1,2],[1,5],[2,4],[2,6],[3,4],[3,5],[4,5],[4,6],[5,6]]],
 [2,7,2,[[0,1],[0,3],[0,4],[0,6],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5],[5,6]]],
 [1,7,0,[[0,1],[0,3],[0,5],[1,2],[1,4],[1,6],[2,3],[2,4],[3,4],[3,5],[4,5],[5,6]]],
 [1,7,0,[[0,4],[0,5],[0,6],[1,2],[1,3],[1,6],[2,4],[2,5],[2,6],[3,4],[3,5],[3,6],[4,5]]]
];
const EXPECTED=[
 [-6,0,1],[19224,-3852,756],[-91980,13896,900],
 [-95040,15444,540],[-94392,15192,612],[-94356,15156,-144],
 [-94572,16272,-108],[-94356,15768,-144],[-93672,15696,-108]
];
function popcount(s){let c=0;while(s){s&=s-1;c++;}return c;}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b];}return a;}
function ratio(a,b){const g=gcd(a,b);a/=g;b/=g;if(b<0n){a=-a;b=-b;}return String(a)+"/"+String(b);}
function assert(ok,message){if(!ok)throw new Error(message);}
let productD=1n,productT=1n,productB=1n,order=1,edges=[],rows=[],terms=0,branches=0;
for(let g=0;g<GADGETS.length;g++){
 const [mult,n,root,E]=GADGETS[g],full=(1<<n)-1;
 assert(root>=0&&root<n,"bad root");
 const nb=Array.from({length:n},(_,i)=>1<<i),localEdges=new Set();
 for(const [u,v]of E){
  assert(u>=0&&u<n&&v>=0&&v<n&&u!==v,"bad local edge");
  const key=Math.min(u,v)+","+Math.max(u,v);
  assert(!localEdges.has(key),"duplicate local edge");localEdges.add(key);
  nb[u]|=1<<v;nb[v]|=1<<u;
 }
 let D=0n,T=0n,A=0n;
 for(let U=0;U<=full;U++){
  let covered=0;
  for(let i=0;i<n;i++)if(U>>i&1)covered|=nb[i];
  const sign=popcount(U)%2?-1n:1n;
  const w=sign*((-5n)**BigInt(n-popcount(covered)));
  D+=w;terms++;
  // Demands exclude the root: partial-domination total T=A+B+C.
  if(!(U>>root&1)){T+=w;terms++;}
  // Force the root selected. Only vertices outside its closed neighborhood
  // can fail domination. Their neighborhood union does not contain root.
  if((U&nb[root])===0){
   assert(!(covered>>root&1),"forced-root demand error");
   A+=(-6n)*sign*((-5n)**BigInt(n-1-popcount(covered)));terms++;
  }
 }
 const B=D-A,C=T-D;
 assert([A,B,C].every((v,j)=>v===BigInt(EXPECTED[g][j])),"state mismatch "+g);
 assert(T!==0n,"zero branch total");
 rows.push({multiplicity:mult,order:n,root,A:String(A),B:String(B),C:String(C),ratio:ratio(D,T)});
 for(let j=0;j<mult;j++){
  productD*=D;productT*=T;productB*=B;branches++;
  for(const [u,v]of E)edges.push([order+u,order+v]);
  edges.push([0,order+root]);order+=n;
 }
}
const edgeSet=new Set(edges.map(([u,v])=>Math.min(u,v)+","+Math.max(u,v)));
assert(edgeSet.size===edges.length,"duplicate assembled edge");
assert(edges.every(([u,v])=>u!==v&&u>=0&&u<order&&v>=0&&v<order),"bad assembled edge");
const adjacency=Array.from({length:order},()=>[]);
for(const[u,v]of edges){adjacency[u].push(v);adjacency[v].push(u);}
const reached=new Set([0]),queue=[0];
for(let i=0;i<queue.length;i++)for(const v of adjacency[queue[i]])if(!reached.has(v)){reached.add(v);queue.push(v);}
const value=-6n*productT+productD-productB;
assert(order===80&&edges.length===125&&branches===20&&reached.size===80,"assembly failure");
assert(productB===0n&&productD===6n*productT&&value===0n,"cancellation failure");
console.log(JSON.stringify({
 method:"independent inclusion-exclusion over failed demands",
 certificate_commit:"a10b9fc5fd0ababa394f7f896f575b4da3233c72",
 certificate_blob:"71a1174e2316b2f0d4c0e1a635b75d6923abea6a",
 rows,terms_evaluated:terms,branches,vertices:order,edges:edges.length,
 connected_vertices:reached.size,product_ratio:ratio(productD,productT),
 D_at_minus6:String(value)
},null,2));

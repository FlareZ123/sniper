// Node.js; independent direct connected-subgraph histogram diagnostic.
"use strict";
function deck(w,c,arms){
 const m=w.length,n=m+7,total=w.reduce((a,b)=>a+b,0);
 const D=Array.from({length:n+1},(_,s)=>new Int32Array(s+1));
 const prefix=[0];for(const b of w)prefix.push(prefix.at(-1)+b);
 const g=[];
 for(let a=0;a<3;a++)for(let b=0;b<3;b++)for(let d=0;d<3;d++){
   const ls=[a,b,d];let ones=c;
   for(let i=0;i<3;i++)for(let j=0;j<ls[i];j++)ones+=arms[i][j];
   g.push([1+a+b+d,ones]);
 }
 for(const [s,k] of g)D[m+s][total+k]++;
 for(let i=0;i<m;i++)for(let j=i+1;j<=m;j++){
   const s=j-i,k=prefix[j]-prefix[i];D[s][k]++;
   for(const [t,h] of g)D[m-s+t][total-k+h]++;
 }
 for(const [a,b] of arms){D[1][a]++;D[1][b]++;D[2][a+b]++}
 return D;
}
const summaries=[];
for(const r of [12,16,24,32,48,64,96,128,192,256]){
 const ds=[];for(let d=2;d<=Math.floor(r/3);d+=2)ds.push(d);
 const maps=Array.from({length:2*r+8},()=>new Map());
 for(const d of ds){
   const w=[];for(let j=0;j<r;j++){const a=(j%2)^Number(j===d||j===d+1);w.push(a,1-a)}
   const D=deck(w,0,[[0,1],[1,0],[1,0]]);
   for(let s=1;s<D.length;s++){
     const sig=Array.from(D[s]).join(",");
     maps[s].set(sig,(maps[s].get(sig)||0)+1);
   }
 }
 const worst=Math.max(...maps.slice(1).map(M=>ds.length-Math.max(...M.values())));
 if(worst>52)throw Error("exception bound failed");
 summaries.push({r,H:ds.length,worst});
}
const ar=[];
for(let a=0;a<4;a++)for(let b=a;b<4;b++)for(let c=b;c<4;c++)
 ar.push([a,b,c].map(x=>[x>>1,x&1]));
let checked=0;const collisions=new Map(),full=new Set();
for(let mask=0;mask<16;mask++){
 const w=Array.from({length:4},(_,i)=>(mask>>i)&1);
 if(w.join("")>w.slice().reverse().join(""))continue;
 for(let c=0;c<2;c++)for(const arms of ar){
   const D=deck(w,c,arms);
   const f=D.map(row=>row.reduce((a,b,i)=>a+b*i,0)).join(",");
   const marginal=[c,arms.reduce((a,b)=>a+b[0],0),arms.reduce((a,b)=>a+b[1],0),w[0]+w[3],w[1]+w[2]].join(",");
   const prev=collisions.get(f);if(prev&&prev!==marginal)throw Error("first moment collision");
   collisions.set(f,marginal);
   const sig=D.map(row=>Array.from(row).join(",")).join(";");
   if(full.has(sig))throw Error("full deck collision");full.add(sig);
   checked++;
 }
}
console.log(JSON.stringify({summaries,exhaustive_m4:checked,first_moment_classes:collisions.size,full_deck_classes:full.size},null,2));

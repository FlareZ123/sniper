#!/usr/bin/env node
// Exact minimum-length verifier; no LP solver or floating-point inference.
function verify(keys,data){
const assert=(x,s="certificate failure")=>{if(!x)throw Error(s)};
const perms=a=>a.length===0?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[x,...p]));
const std=w=>w.map(x=>w.filter(y=>y<x).length).join("");
const ix=Object.fromEntries(perms([0,1,2]).map((p,i)=>[p.join(""),i]));
const P=[],I={};for(let k=1;k<=3;k++)for(let p of perms(Array.from({length:k},(_,i)=>i)))for(let m=0;m<1<<(k+1);m++){if(k===3&&m===0)continue;I[`${p.join("")}:${m}`]=P.length;P.push({k,p,m})}
assert(P.length===110);
const W=[];for(let n=1;n<=7;n++)W.push(...perms(Array.from({length:n},(_,i)=>i)));assert(W.length===5913);
const combos=(n,k,l=0)=>k===0?[[]]:Array.from({length:Math.max(0,n-k-l+1)},(_,i)=>l+i).flatMap(i=>combos(n,k-1,i+1).map(a=>[i,...a]));
const A=W.map(w=>{const row=new Int16Array(P.length),n=w.length;for(let k=1;k<=Math.min(n,3);k++)for(let pos of combos(n,k)){const p=std(pos.map(i=>w[i]));let m=+(pos[0]===0)|((+(pos[k-1]===n-1))<<k);for(let j=1;j<k;j++)m|=(+(pos[j]===pos[j-1]+1))<<j;for(let z=m;;z=(z-1)&m){const id=I[`${p}:${z}`];if(id!==undefined)row[id]++;if(z===0)break}}return row});
const val=(k,w)=>{const n=w.length;if(n<2)return 0;if(n===2)return +(w[0]>w[1]);let s=0;for(let i=0;i<n-2;i++)s+=k[ix[std(w.slice(i,i+3))]];for(let i=1;i<n-2;i++)s-=+(w[i]>w[i+1]);for(let i=0;i<n;i++)for(let j=i+3;j<n;j++){const a=w[i],b=w[i+1],c=w[j-1],d=w[j],cat=x=>+(a<x)+ +(d<x);s+=k[6+9*+(a>d)+3*cat(b)+cat(c)]}return s};
const K=keys.trim().split("\n").map(l=>l.split(/\s+/)[0]);const C=data.trim().split("\n").map(l=>l.split(/\s+/));assert(K.length===91&&new Set(K).size===91&&C.length===91);
let primal=0,comparisons=0,dual=0,dualChecks=0,witnesses=0,counts={};
for(let j=0;j<K.length;j++){let k=[...K[j]].map(c=>parseInt(c,32)-8),B=W.map(w=>val(k,w));assert(C[j].length===3);for(let v=0;v<3;v++){let label=["both","left","right"][v];const allowed=i=>v===0||(v===1?!(P[i].m&(1<<P[i].k)):!(P[i].m&1));const cert=C[j][v],kind=cert[0],tail=cert.slice(1);const inv=K[j]==="899aab888888888999999999";let length;
if(kind==="p"){assert(tail.length%2===0&&tail.length>0);const ids=tail.match(/../g).map(s=>parseInt(s,32));assert(ids.every(i=>i>=0&&i<P.length&&allowed(i)));for(let i=0;i<W.length;i++){assert(ids.reduce((s,j)=>s+A[i][j],0)===B[i],"primal "+j+" "+label+" "+i);comparisons++}primal++;length=inv?2:3}
else if(kind==="d"){const pairs=tail.split(",").map(s=>s.split(":").map(Number));assert(pairs.every(([i,c])=>Number.isSafeInteger(i)&&i>=0&&i<W.length&&Number.isSafeInteger(c)));for(let i=0;i<P.length;i++)if(allowed(i)){assert(pairs.reduce((s,[r,c])=>s+c*A[r][i],0)>=0,"dual "+j+" "+label+" "+i);dualChecks++}assert(pairs.reduce((s,[r,c])=>s+c*B[r],0)<0);dual++;length=4}
else if(kind==="w"){const r=Number(tail),w=W[r];assert(v!==0&&w.length<=5);assert(B[r]<val(k,v===1?w.slice(0,-1):w.slice(1)));witnesses++;length="none"}
else throw Error("bad kind");
counts[label]??={};counts[label][length]=(counts[label][length]??0)+1;
}}
assert(JSON.stringify(counts.both)===JSON.stringify({2:1,3:74,4:16}));
assert(JSON.stringify(counts.left)===JSON.stringify({2:1,3:51,4:2,none:37}));
assert(JSON.stringify(counts.right)===JSON.stringify({2:1,3:51,4:2,none:37}));
return {patterns:P.length,permutations:W.length,primal,comparisons,dual,dualChecks,witnesses,counts}
}
const fs=require('fs'),path=require('path');console.log(JSON.stringify(verify(fs.readFileSync(path.join(__dirname,'q30_certificates.txt'),'utf8'),fs.readFileSync(path.join(__dirname,'minimum_anchor_lengths17.txt'),'utf8')),null,2));console.log('PASS');

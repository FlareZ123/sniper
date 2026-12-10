// Exact finite diagnostic for the general-g four-variable family.
'use strict';
const assert=require('node:assert/strict');
function* comps(n,k){
 if(n===1){yield [k];return;}
 for(let i=0;i<=k;i++)for(const r of comps(n-1,k-i))yield [i,...r];
}
function check(g,q){
 const d=g*q,U=[0,1,q-1,(g-1)*q],V=[q-1,(g-1)*q,0,1];
 assert(g>=2&&q>4*g-2&&q%g===1);
 const mod=x=>(x%d+d)%d;
 const F=(s,t)=>U.map((v,j)=>s*v+t*V[j]);
 const labels=w=>[mod(w[0]-(q-1)*w[3]),mod(w[2]-(q-1)*w[1])].join(',');
 const beta=Array(4).fill(g-1),E0=4*g-3;
 const shifts=[[0,-g],[g,0],[-g,0],[0,g]];
 const delta=[[-g,0,0,g],[0,-g,g,0],[0,g,-g,0],[g,0,0,-g]];
 let slackCases=0;
 for(let E=0;E<=E0;E++){
   const sets=Array.from({length:4},()=>new Map());
   for(let l=0;l<4;l++)for(const s of comps(3,E)){
     const w=s.slice();w.splice(l,0,-1);
     const k=labels(w);if(!sets[l].has(k))sets[l].set(k,[]);
     sets[l].get(k).push(w);slackCases++;
   }
   const common=[...sets[0].keys()].filter(k=>sets.every(S=>S.has(k)));
   if(E<E0)assert.equal(common.length,0);
   else {
     assert.deepEqual(common,[labels(beta)]);
     for(let l=0;l<4;l++)assert.deepEqual(sets[l].get(common[0]),[beta.map((v,h)=>v+delta[l][h])]);
     const ordinary=[...comps(4,E-1)].filter(w=>labels(w)===common[0]);
     assert.deepEqual(ordinary,[beta]);
   }
 }
 const reps=(s,t)=>{
   s=mod(s);t=mod(t);
   const i=s%q,j=t%q,z=(Math.floor(s/q)-Math.floor(t/q)+g)%g;
   return z===0?[[i,j]]:[[i+z*q,j],[i,j+(g-z)*q]];
 };
 let found=0,min=Infinity,max=0,cases=0;
 for(let i=0;i<q;i++)for(let j=0;j<q;j++)for(let z=0;z<g;z++){
   const ordinary=reps(i+z*q,j).map(h=>F(...h));
   const opts=shifts.map(([a,b],l)=>reps(i+z*q+a,j+b).map(h=>F(...h).map((v,h)=>v+delta[l][h])));
   for(const a of opts[0])for(const b of opts[1])for(const c of opts[2])for(const e of opts[3]){
     cases++;
     const B=a.map((v,h)=>Math.max(v,b[h],c[h],e[h]));
     if(ordinary.some(r=>r.every((v,h)=>v<=B[h]))) continue;
     assert(B.every(v=>v>=0));
     const k=B.reduce((a,b)=>a+b,0)/d;
     assert(Number.isInteger(k));
     assert(z>0&&i>=q-g&&j>=q-g&&k===i+j+g*q-2*g-1);
     assert(ordinary.every(r=>r.filter((v,h)=>v>B[h]).length===2));
     assert([a,b,c,e].every(r=>r.every((v,h)=>mod(B[h]-v)===0)));
     found++;min=Math.min(min,k);max=Math.max(max,k);
   }
 }
 assert.equal(found,g*g*(g-1));
 assert.equal(min,(g+2)*q-4*g-1);
 assert.equal(max,min+2*g-2);
 return {g,q,d,R:(g+1)*q-2,min,max,found,cases,slackCases};
}
let cases=0,slacks=0;
for(let g=2;g<=10;g++)for(let m of [4,5,7,10]){
 const r=check(g,m*g+1);
 cases+=r.cases;slacks+=r.slackCases;console.log(JSON.stringify(r));
}
console.log('PASS',cases,'envelope tuples',slacks,'signed slacks');

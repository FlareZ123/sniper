"use strict";
import { createHash } from "node:crypto";
/*
Complete exact exceptional-four-high thirteen-line certificate.
See exceptional-quartic-coupling-agent39.md. No search cutoff or external solver.
*/
const P=17,mod=n=>((n%P)+P)%P;
const assert=(ok,message="Assertion failed")=>{if(!ok)throw new Error(message);};
const inverse=Array(P).fill(0);
for(let a=1;a<P;a++)for(let b=1;b<P;b++)if(a*b%P===1)inverse[a]=b;
const MU=[1,4,13,16],fourth=Array.from({length:P},(_,a)=>a**4%P);
const binomial=[[1],[1,1],[1,2,1],[1,3,3,1],[1,4,6,4,1]];
function compare(A,B){for(let i=0;i<A.length;i++)if(A[i]!==B[i])return A[i]-B[i];return 0;}
const rowOrbits=new Map(),rowHistogram={};let rowCases=0,admissibleRows=0;
for(let a=2;a<P;a++)for(let b=a+1;b<P;b++)for(let c=b+1;c<P;c++){
 const A=[0,1,a,b,c],weights=A.map((x,i)=>inverse[A.reduce((v,y,j)=>i===j?v:mod(v*(x-y)),1)]);
 for(let C=1;C<P;C++){
  rowCases++;const n=weights.map(v=>v*C%P);
  for(let k=0;k<4;k++)assert(A.reduce((s,x,i)=>s+n[i]*x**k,0)%P===0,"Five-row moments");
  const total=n.reduce((x,y)=>x+y,0);rowHistogram[total]=(rowHistogram[total]||0)+1;
  if(total!==17)continue;admissibleRows++;let best=null;
  for(let u=1;u<P;u++)for(let v=0;v<P;v++){
   const candidate=A.map((x,i)=>[mod(u*x+v),n[i]]).sort((x,y)=>x[0]-y[0]).flat();
   if(best===null||compare(candidate,best)<0)best=candidate;
  }
  const key=best.join(",");
  if(!rowOrbits.has(key))rowOrbits.set(key,{A:best.filter((_,i)=>i%2===0),n:best.filter((_,i)=>i%2===1),count:0});
  rowOrbits.get(key).count++;
 }
}
assert(rowCases===7280&&admissibleRows===220&&rowOrbits.size===16,"Complete row-orbit census");
assert(JSON.stringify(rowHistogram)==='{"17":220,"34":3420,"51":3420,"68":220}',"Weight histogram");
function goodProjections(B,q){
 const good=[];
 for(let lambda=0;lambda<P;lambda++){
  const n=Array(P).fill(0);for(const[x,y]of B)n[(x+lambda*y)%P]++;
  if(n.every(v=>v===1)){good.push({lambda,heavy:0});continue;}
  const zeros=[],doubles=[];for(let z=0;z<P;z++){if(n[z]===0)zeros.push(z);if(n[z]===2)doubles.push(z);}
  if(zeros.length!==4)continue;let center;
  if(q===0){
   center=n.indexOf(5);
   if(center<0||n.filter(v=>v===5).length!==1||n.filter(v=>v===1).length!==12)continue;
  }else{
   if(doubles.length!==4||n.some(v=>v>2))continue;
   center=mod(13*zeros.reduce((s,z)=>s+z,0));
  }
  const a4=fourth[mod(zeros[0]-center)];
  if(a4===0||!zeros.every(z=>fourth[mod(z-center)]===a4))continue;
  if(q!==0&&!doubles.every(z=>fourth[mod(z-center)]===a4*q%P))continue;
  good.push({lambda,heavy:1});
 }
 return good;
}
function matchKey(c,m){return m[0]+17*m[1]+289*m[2]+4913*(c[0]+18*c[1]+324*c[2]+5832*c[3]);}
function localCensus(q){
 const fixedZeroFiber=q===0;let leftColumns,rightColumns;
 if(fixedZeroFiber){
  const X=Array.from({length:16},(_,i)=>i+1).filter(x=>!MU.includes(x));
  leftColumns=X.slice(0,6).map(x=>[x,1]);rightColumns=X.slice(6).map(x=>[x,1]);
 }else{
  const r=fourth.findIndex(v=>v===q),doubles=MU.map(x=>x*r%P).sort((a,b)=>a-b);
  const singles=Array.from({length:P},(_,x)=>x).filter(x=>!MU.includes(x)&&!doubles.includes(x));
  leftColumns=doubles.slice(0,2).map(x=>[x,2]).concat(singles.slice(0,4).map(x=>[x,1]));
  rightColumns=doubles.slice(2).map(x=>[x,2]).concat(singles.slice(4).map(x=>[x,1]));
 }
 let assignments=0,matched=0;const histogram={},survivors=[];
 for(const{A,n}of rowOrbits.values()){
  const target=n.map(v=>v-(fixedZeroFiber?1:0)),fixed=fixedZeroFiber?A.map(y=>[0,y]):[],left=new Map();
  function enumerate(columns,visit){
   const counts=Array(5).fill(0),points=[];
   function recurse(j,m1,m2,m3){
    if(j===columns.length){assignments++;visit(counts,[m1,m2,m3],points);return;}
    const[x,multiplicity]=columns[j];
    for(let i=0;i<5;i++){
     if(counts[i]>=target[i])continue;
     if(multiplicity===1){
      counts[i]++;points.push([x,A[i]]);
      recurse(j+1,(m1+x*A[i])%P,(m2+x*x*A[i])%P,(m3+x*A[i]*A[i])%P);
      points.pop();counts[i]--;
     }else for(let z=i+1;z<5;z++){
      if(counts[z]>=target[z])continue;
      counts[i]++;counts[z]++;points.push([x,A[i]],[x,A[z]]);
      const sy=A[i]+A[z],sy2=A[i]*A[i]+A[z]*A[z];
      recurse(j+1,(m1+x*sy)%P,(m2+x*x*sy)%P,(m3+x*sy2)%P);
      points.pop();points.pop();counts[i]--;counts[z]--;
     }
    }
   }
   recurse(0,0,0,0);
  }
  enumerate(leftColumns,(counts,moments,points)=>{
   const key=matchKey(counts,moments);if(!left.has(key))left.set(key,[]);left.get(key).push(points.slice());
  });
  enumerate(rightColumns,(counts,moments,points)=>{
   const need=target.map((v,i)=>v-counts[i]);if(need.some(v=>v<0))return;
   const hits=left.get(matchKey(need,moments.map(v=>mod(-v))));if(hits===undefined)return;
   for(const other of hits){
    matched++;const B=fixed.concat(other,points);
    assert(B.length===17&&new Set(B.map(p=>p.join(","))).size===17,"Literal distinct points");
    assert(A.every((a,i)=>B.filter(p=>p[1]===a).length===n[i]),"Literal row capacities");
    const good=goodProjections(B,q);
    assert(good.some(g=>g.lambda===0&&g.heavy===1),"Distinguished heavy projection");
    histogram[good.length]=(histogram[good.length]||0)+1;
    if(good.length>=4)survivors.push({B,good});
   }
  });
 }
 return{q,assignments,matched,histogram,survivors};
}
function pairInvariant(moments,G){
 let best=null,rows=[];
 for(const h of G.filter(g=>g.lambda!==0)){
  const lambda=h.lambda;
  const transformed=Array.from({length:5},(_,j)=>mod(moments.slice(0,j+1).reduce((s,v,r)=>s+binomial[j][r]*lambda**r*v,0)));
  for(let k=1;k<P;k++){
   const value=transformed.map((v,j)=>mod(v*k**j));value.push(h.heavy);
   const other=G.filter(g=>g.lambda!==0&&g.lambda!==lambda)
    .map(g=>[mod(g.lambda*inverse[mod(k*(lambda-g.lambda))]),g.heavy]).sort((a,b)=>a[0]-b[0]);
   value.push(...other.flat());const comparison=best===null?-1:compare(value,best);
   if(comparison<0){best=value;rows=[mod(-inverse[k])];}else if(comparison===0)rows.push(mod(-inverse[k]));
  }
 }
 return{key:best.join(","),rows};
}
function quarticPairs(census){
 const pairs=new Map();let choices=0;
 for(const{B,good:G}of census.survivors){
  const moments=Array.from({length:5},(_,j)=>mod(B.reduce((s,[x,y])=>s+x**(4-j)*y**j,0)*inverse[mod(census.q-1)]));
  assert(moments[0]===4,"Heavy width normalization");
  const anchor=G.findIndex(g=>g.lambda===0);
  for(let a=0;a<G.length;a++)for(let b=a+1;b<G.length;b++)for(let c=b+1;c<G.length;c++)for(let d=c+1;d<G.length;d++){
   if(![a,b,c,d].includes(anchor))continue;
   const selected=[G[a],G[b],G[c],G[d]];if(selected.every(g=>g.heavy===1))continue;
   choices++;const{key,rows}=pairInvariant(moments,selected);
   if(!pairs.has(key))pairs.set(key,{rows:new Set(),variants:0});
   const entry=pairs.get(key);entry.variants+=rows.length;for(const row of rows)entry.rows.add(row);
  }
 }
 return{choices,pairs};
}
const expected={
 0:{assignments:78660,matched:1003,survivors:77,choices:224,pairs:47,histogram:{1:590,2:268,3:68,4:44,5:25,6:8}},
 4:{assignments:1717428,matched:50240,survivors:974,choices:3332,pairs:393,histogram:{1:30834,2:15784,3:2648,4:716,5:102,6:88,8:60,12:8}},
 13:{assignments:1717428,matched:51598,survivors:1070,choices:2100,pairs:366,histogram:{1:31296,2:16312,3:2920,4:884,5:94,6:32,7:16,8:44}},
 16:{assignments:1717428,matched:50962,survivors:944,choices:1948,pairs:325,histogram:{1:32392,2:15436,3:2190,4:760,5:32,6:116,7:20,8:16}}
};
const summaries=[],allPairs=new Map(),digestData=[];
for(const q of[0,4,13,16]){
 const census=localCensus(q),e=expected[q];
 assert(census.assignments===e.assignments&&census.matched===e.matched&&census.survivors.length===e.survivors,"Complete local census");
 assert(JSON.stringify(census.histogram)===JSON.stringify(e.histogram),"Good-direction histogram");
 if(q===0)assert(census.survivors.every(({good})=>good.filter(g=>g.heavy).length<=3),"No four-heavy special slice");
 const{choices,pairs}=quarticPairs(census);
 assert(choices===e.choices&&pairs.size===e.pairs,"Quartic pair census");allPairs.set(q,pairs);
 summaries.push({q,half_assignments:census.assignments,moment_matches:census.matched,good_direction_histogram:census.histogram,
  local_survivors:census.survivors.length,four_direction_choices:choices,quartic_pair_types:pairs.size});
 digestData.push([q,[...pairs].sort((a,b)=>a[0].localeCompare(b[0])).map(([key,value])=>[key,[...value.rows].sort((a,b)=>a-b)])]);
}
let common=[...allPairs.get(0).keys()];const intersectionSizes=[];
for(const q of[4,13,16]){common=common.filter(key=>allPairs.get(q).has(key));intersectionSizes.push(common.length);}
common.sort();
assert(JSON.stringify(intersectionSizes)==="[9,4,2]","Successive intersections");
assert(JSON.stringify(common)===JSON.stringify(["4,1,2,10,0,0,4,1,8,0","4,1,2,10,0,0,8,0,11,0"]),"Exactly two global types");
const types=common.map(key=>{
 const byQ={};for(const q of[0,4,13,16]){const entry=allPairs.get(q).get(key);byQ[q]={variants:entry.variants,rows:[...entry.rows].sort((a,b)=>a-b)};}
 assert(byQ[4].rows.length===1,"Four q4 slices force same direction");
 return{invariant:key.split(",").map(Number),by_q:byQ};
});
assert(JSON.stringify(types.map(t=>[0,4,13,16].map(q=>t.by_q[q].rows)))==="[[[1],[15],[2,14],[15]],[[1],[16],[2],[15]]]","Complete allowed directions");
const decisionSha256=createHash("sha256").update(JSON.stringify(digestData)).digest("hex");
assert(decisionSha256==="1e760faf7ea2ff48653e203c73ba910521d53f221ffc0071598be8582b5ebbb0","Complete decision digest");
console.log(JSON.stringify({status:"PASS",field:P,normalized_row_cases:rowCases,row_weight_histogram:rowHistogram,
 admissible_row_cases:admissibleRows,weighted_affine_row_orbits:rowOrbits.size,local_censuses:summaries,
 successive_intersection_sizes:intersectionSizes,surviving_types:types,decision_sha256:decisionSha256},null,2));

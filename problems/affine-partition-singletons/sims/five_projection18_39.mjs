"use strict";
import { createHash } from "node:crypto";
/*
Exact eighteen-point/five-row/five-projection exclusion over F17.
See five-projection-five-row-agent39.md. Exhaustive, with no cutoff.
*/
const P=17, mod=n=>((n%P)+P)%P;
const assert=(ok,message="Assertion failed")=>{if(!ok)throw new Error(message);};
const inverse=Array(P).fill(0);
for(let a=1;a<P;a++)for(let b=1;b<P;b++)if(a*b%P===1)inverse[a]=b;
function lexRows(A,B){for(let i=0;i<5;i++)if(A[i][0]!==B[i][0])return A[i][0]-B[i][0];return 0;}
function rowMasses(A){return A.map((x,i)=>A.reduce((n,a,j)=>i===j?n:mod(n*(-a)*inverse[mod(x-a)]),1));}
function verifyMoments(A,n){for(let k=0;k<5;k++)assert(A.reduce((s,a,i)=>s+n[i]*a**k,0)%P===(k===0?1:0),"Lagrange row moments");}
const rowHistogram={},orbits=new Map();let rowSets=0,admissibleRows=0;
function generateRows(A,next){
 if(A.length<5){for(let a=next;a<P;a++)generateRows(A.concat(a),a+1);return;}
 rowSets++;const n=rowMasses(A);verifyMoments(A,n);
 assert(n.every(x=>x>=1&&x<=16),"Nonzero row residues");
 const total=n.reduce((x,y)=>x+y,0);rowHistogram[total]=(rowHistogram[total]||0)+1;
 if(total!==18)return;admissibleRows++;
 const variants=[];for(let u=1;u<P;u++)variants.push(A.map((x,i)=>[x*u%P,n[i]]).sort((x,y)=>x[0]-y[0]));
 variants.sort(lexRows);const canonical=variants[0],key=JSON.stringify(canonical);
 if(!orbits.has(key))orbits.set(key,{A:canonical.map(x=>x[0]),n:canonical.map(x=>x[1]),count:0});
 orbits.get(key).count++;
}
generateRows([],1);
assert(rowSets===4368&&admissibleRows===176&&orbits.size===11,"Complete row-orbit census");
assert(JSON.stringify(rowHistogram)==='{"18":176,"35":2208,"52":1872,"69":112}',"Complete row-mass histogram");
assert([...orbits.values()].reduce((s,x)=>s+x.count,0)===176,"Orbit coverage");
for(const orbit of orbits.values()){verifyMoments(orbit.A,orbit.n);assert(JSON.stringify(rowMasses(orbit.A))===JSON.stringify(orbit.n),"Masses preserved by scaling");}
function solve(A,counts,L){
 const points=[];
 for(let row=0;row<5;row++)for(let x=0;x<P;x++){
  const columns=L.map((lambda,j)=>j*P+(x+lambda*A[row])%P);columns.push(5*P+row);
  points.push({x,y:A[row],columns});
 }
 const capacity=Array.from({length:5*P},(_,i)=>i%P===0?2:1).concat(counts);
 const candidates=capacity.map(()=>[]);
 points.forEach((point,i)=>point.columns.forEach(c=>candidates[c].push(i)));
 const selected=[],used=Array(points.length).fill(false);let nodes=0,answer=null;
 function recurse(){
  nodes++;
  if(selected.length===18){assert(capacity.every(x=>x===0),"All exact capacities filled");answer=selected.map(i=>[points[i].x,points[i].y]);return true;}
  let best=null,bestScore=Infinity;
  for(let c=0;c<capacity.length;c++){
   if(capacity[c]===0)continue;
   const options=candidates[c].filter(i=>!used[i]&&points[i].columns.every(z=>capacity[z]>0));
   if(options.length<capacity[c])return false;
   const score=options.length*(capacity[c]===1?9:10);
   if(score<bestScore){bestScore=score;best=options;if(options.length===1)break;}
  }
  assert(best!==null,"Unfinished constraint exists");
  for(const i of best){
   used[i]=true;selected.push(i);for(const c of points[i].columns)capacity[c]--;
   if(recurse())return true;
   for(const c of points[i].columns)capacity[c]++;selected.pop();used[i]=false;
  }
  return false;
 }
 recurse();return{nodes,answer};
}
let cases=0,totalNodes=0,maxNodes=0;const decisions=[];
for(const orbit of orbits.values())for(let s=2;s<P;s++)for(let t=s+1;t<P;t++)for(let u=t+1;u<P;u++){
 const L=[0,1,s,t,u],result=solve(orbit.A,orbit.n,L);
 cases++;totalNodes+=result.nodes;maxNodes=Math.max(maxNodes,result.nodes);
 decisions.push([orbit.A,orbit.n,L,result.answer!==null]);
 assert(result.answer===null,"Unexpected feasible eighteen-point set: "+JSON.stringify({A:orbit.A,n:orbit.n,L,witness:result.answer}));
}
assert(cases===5005,"Complete local census");
assert(totalNodes===211598&&maxNodes===95,"Deterministic search transcript");
const decisionSha256=createHash("sha256").update(JSON.stringify(decisions),"utf8").digest("hex");
assert(decisionSha256==="8c685aa0df02e5d8c12cc67fa75760ebfc8d843bf40c46d68f64bcbe78428c70","Complete decision digest");
console.log(JSON.stringify({status:"PASS",field:P,row_sets:rowSets,row_mass_histogram:rowHistogram,
 admissible_row_sets:admissibleRows,scaling_orbits:orbits.size,direction_cases_per_orbit:455,
 cases,total_nodes:totalNodes,maximum_nodes:maxNodes,feasible_count:0,decision_sha256:decisionSha256,row_orbits:[...orbits.values()]},null,2));

#!/usr/bin/env node
/* Independent direct coefficient audit for the 49-leaf exact four-mask tree.
 * Agent10, 14 Dec 2026. Node 18+, built-in fs only, no Mathlib or LP solver.
 * Run from anywhere: node problems/cheeger-pareto-polytope/sims/review-four-mask-certificates-agent10.mjs
 * This is independent of the existing Python checker and checks original
 * decoded words against 135 real-coordinate coefficient inequalities.
 */
import fs from "node:fs";
const file = new URL("../formal/CheegerFourSharpDirector.lean", import.meta.url);
const src = fs.readFileSync(file, "utf8");
const vals = text => Array.from(text.matchAll(/-?\d+/g), x => +x[0]);
const cdMatch = src.match(/def cutDict : Array Nat := #\[([^\]]+)\]/);
const preMatch = src.match(/def preorder : List Int := \[([^\]]+)\]/);
const rowsMatch = src.match(/def packedRows : List String := \[([\s\S]*?)\n\]/);
if (!cdMatch || !preMatch || !rowsMatch) throw Error("Source format changed: fail closed");
const cuts = vals(cdMatch[1]), preorder = vals(preMatch[1]);
const packed = Array.from(rowsMatch[1].matchAll(/"([A-Za-z0-9+/]+)"/g),x=>x[1]);
const alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
function decode(word) {
  if(word.length%2)throw Error("Odd encoded certificate length");
  const x=[];
  for(let i=0;i<word.length;i+=2){
    let a=alphabet.indexOf(word[i]),b=alphabet.indexOf(word[i+1]);
    if(a<0||b<0)throw Error("Bad packed character");
    x.push(64*a+b);
  }
  if(x.length<6||(x.length-6)%2)throw Error("Malformed certificate");
  return {den:x[0],bound:x[1],z:x.slice(2,6),
    terms:Array.from({length:(x.length-6)/2},(_,i)=>{
      const key=x[6+2*i],pos=Math.floor(key/3);
      if(pos>=cuts.length)throw Error("Cut dictionary overrun");
      return {kind:key%3,cut:cuts[pos],weight:x[7+2*i]};
    })};
}
const certs=packed.map(decode),FULL=32767, nums=Array.from({length:15},(_,i)=>i+1);
const mk=f=>nums.reduce((s,a)=>f(a)?s|(1<<(a-1)):s,0);
const tight=Array.from({length:4},(_,i)=>mk(a=>Boolean(a&(1<<i))));
const knownCuts=[...tight];
for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)knownCuts.push(FULL-(tight[i]|tight[j]));
for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let k=j+1;k<4;k++)
  if(i!==j&&i!==k)knownCuts.push(tight[i]|(tight[j]&tight[k]));
knownCuts.push(mk(a=>[0,1,2,3].reduce((s,i)=>s+Number(Boolean(a&(1<<i))),0)>=3));
const known=s=>knownCuts.some(t=>(s&t)===s);
let node=0; const paths={},leafIDs=[];
function walk(path) {
  if(node>=preorder.length)throw Error("Truncated decision tree");
  let v=preorder[node++];
  if(v<0){
    const id=-v-1;
    if(paths[id])throw Error("Duplicate leaf id");
    paths[id]=path;leafIDs.push(id);return;
  }
  if(!(v>0&&v<FULL))throw Error("Invalid branch cut");
  walk([...path,v]);walk([...path,FULL-v]);
}
walk([]);
if(node!==preorder.length||packed.length!==49||leafIDs.length!==49||
   leafIDs.some((v,i)=>v!==48-i))throw Error("Tree coverage mismatch");
const vars=[...nums.map(a=>({type:"size",a})),
            ...nums.map(a=>({type:"mass",a}))];
for(let a=1;a<16;a++)for(let b=a+1;b<16;b++)vars.push({type:"edge",a,b});
if(vars.length!==135)throw Error("Variable census mismatch");
const has=(s,a)=>Boolean(s & (1<<(a-1)));
const boundary=(s,v)=>v.type==="edge"?Number(has(s,v.a)!==has(s,v.b)):0;
const size=(s,v)=>v.type==="size"?Number(has(s,v.a)):0;
const mass=(s,v)=>v.type==="mass"?Number(has(s,v.a)):0;
const M=v=>Number(v.type==="mass"),N=v=>Number(v.type==="size");
const row=(k,s,v)=>k===0?2*boundary(s,v)-2*size(s,v):
   k===1?2*boundary(s,v)-2*mass(s,v):N(v)-2*size(s,v);
const tightRow=(i,v)=>boundary(tight[i],v)-mass(tight[i],v);
let checks=0,strict=0,equal=0;
for(let id=0;id<49;id++){
  const c=certs[id],path=paths[id];
  if(!(c.den>0&&5*c.bound>=4*c.den))throw Error("Bad multiplier at leaf "+id);
  if(5*c.bound>4*c.den)strict++;else equal++;
  for(const t of c.terms){
    if(!(t.cut>0&&t.cut<FULL&&(known(t.cut)||path.includes(t.cut))))
      throw Error("Unjustified row at leaf "+id+" cut "+t.cut);
  }
  for(const v of vars){
    const lhs=2*c.den*M(v)-c.bound*N(v);
    let rhs=-2*c.z.reduce((s,z,i)=>s+z*tightRow(i,v),0);
    for(const t of c.terms)rhs+=t.weight*row(t.kind,t.cut,v);
    if(rhs>lhs)throw Error("Bad coefficient at leaf "+id+" variable "+JSON.stringify(v)+": "+rhs+" > "+lhs);
    checks++;
  }
}
if(strict!==36||equal!==13||checks!==6615||knownCuts.length!==23)
  throw Error("Certificate census mismatch");
console.log(JSON.stringify({status:"PASS",treeLeaves:49,strictLeaves:36,
  equalityLeaves:13,coefficientChecks:checks,variables:vars.length,
  knownAdmissibleCuts:knownCuts.length}));


/* The thirteen non-strict leaves require Agent57's exact additional duals.
 * An equality leaf has 5M=2N; original positive rows and positive residual
 * coefficients vanish, so dual equalities are legitimate over arbitrary reals.
 */
const dualFile=new URL("./cheeger-equality-duals-agent57.json",import.meta.url);
const duals=JSON.parse(fs.readFileSync(dualFile,"utf8"));
const survivors=[];
for(let id=0;id<49;id++)
  if(5*certs[id].bound===4*certs[id].den)survivors.push(id);
let dualCerts=0,dualChecks=0,empty=0,divisible=0;
for(const [id,type,left,right] of duals){
  const c=certs[id],path=paths[id];
  if(!survivors.includes(id))throw Error("Non-equality dual at leaf "+id);
  if(c.terms.some(t=>t.weight===0))throw Error("Zero-weight original row at leaf "+id);
  if(type==="empty")empty++;else if(type==="divisible")divisible++;
  else throw Error("Unknown dual objective");
  const residual=vars.map(v=>{
    const lhs=2*c.den*M(v)-c.bound*N(v);
    let rhs=-2*c.z.reduce((s,z,i)=>s+z*tightRow(i,v),0);
    for(const t of c.terms)rhs+=t.weight*row(t.kind,t.cut,v);
    return lhs-rhs;
  });
  for(const [which,dual] of [left,right].entries()){
    if(!dual)continue;
    dualCerts++;
    const [D,A,E]=dual;
    if(!(D>0))throw Error("Nonpositive dual denominator at "+id);
    for(const [kind,cut,weight] of A){
      if(!(weight>0&&kind>=0&&kind<3&&cut>0&&cut<FULL&&
         (known(cut)||path.some(p=>(p&cut)===cut))))
        throw Error("Unjustified dual row at leaf "+id+" cut "+cut);
    }
    for(const [j] of E)
      if(!(j>=0&&j<=c.terms.length+4))
        throw Error("Dual references nonexistent equality at leaf "+id);
    for(let k=0;k<vars.length;k++){
      if(residual[k]!==0)continue;
      const v=vars[k];
      const sizeOne=Number(v.type==="size"&&v.a===1);
      const H=type==="empty"?-N(v):
          which===0?15*sizeOne-2*N(v):2*N(v)-15*sizeOne;
      let rhs=0;
      for(const [kind,cut,weight] of A)rhs+=weight*row(kind,cut,v);
      for(const [j,weight] of E){
        if(j<4)rhs+=weight*tightRow(j,v);
        else if(j===c.terms.length+4)rhs+=weight*(5*M(v)-2*N(v));
        else{
          const tm=c.terms[j-4];
          rhs+=weight*row(tm.kind,tm.cut,v);
        }
      }
      if(D*H<rhs)throw Error("Incorrect dual at leaf "+id+
        " direction "+which+" coordinate "+k);
      dualChecks++;
    }
  }
}
if(dualCerts!==17||dualChecks!==938||survivors.length!==13||
   empty!==9||divisible!==4)
  throw Error("Exact dual census mismatch");
console.log(JSON.stringify({status:"PASS",additionalDuals:dualCerts,
  additionalChecks:dualChecks,emptyEliminations:empty,
  divisibleSurvivors:divisible,survivingLeaves:[41,44,46,48]}));

// Exact rational-span companion checker imports this already-audited model.
export {src,certs,FULL,nums,tight,knownCuts,known,paths,vars,row,tightRow,M,N,has,boundary,size,mass};

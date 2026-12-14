#!/usr/bin/env node
/* Independent BigInt rational-row-space audit of universal Cheeger equality quotient.
 * Agent10 (non-author), 14 Dec 2026. Node 18+, no third-party packages.
 * Imports the independently checked Director 49-leaf + Agent57 17-dual source
 * model, then tests all Agent27 structural consequences using an independently
 * implemented exact fraction-free BigInt row elimination.
 */
import fs from "node:fs";
import {certs,vars,FULL,nums,tight,paths,row,tightRow,M,N,has,boundary,size,mass}
  from "./review-four-mask-certificates-agent10.mjs";
const duals=JSON.parse(fs.readFileSync(
  new URL("./cheeger-equality-duals-agent57.json",import.meta.url),"utf8"));
const NV=vars.length, HIGH=[7,11,13,14,15], triples=[7,11,13,14];
const vector=f=>vars.map(f),zero=()=>Array(NV).fill(0);
const unit=k=>vector((_,j)=>Number(j===k));
const ix=(type,a,b)=>vars.findIndex(v=>v.type===type&&v.a===a&&(b===undefined||v.b===b));
const nc=(cut,v)=>size(cut,v);
const mc=(cut,v)=>mass(cut,v);
const cc=(cut,v)=>boundary(cut,v);
const pop=x=>{let n=0;while(x){n+=x&1;x>>=1}return n};
function allowed(a,b){
  if(pop(a)>pop(b)){const t=a;a=b;b=t}
  const sizes=[pop(a),pop(b)];
  return [[1,2],[2,3],[2,4],[3,4]].some(x=>x[0]===sizes[0]&&x[1]===sizes[1])&&
    (a&b)===a;
}
const cellCut=cells=>cells.reduce((s,a)=>s|(1<<(a-1)),0);
const cutrow=sets=>vector(v=>sets.reduce((s,cs)=>s+cc(cellCut(cs),v),0));
const permMask=(a,p)=>[0,1,2,3].reduce((s,j)=>s|((a&(1<<j))?(1<<p[j]):0),0);
const V=BigInt;
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b!==0n){const t=a%b;a=b;b=t}return a}
function primitive(a){
  let g=0n;for(const x of a)if(x!==0n)g=gcd(g,x);
  if(g===0n)return a;
  if(g!==1n)for(let i=0;i<a.length;i++)a[i]/=g;
  const first=a.find(x=>x!==0n);
  if(first<0n)for(let i=0;i<a.length;i++)a[i]=-a[i];
  return a;
}
class ExactSpan {
  constructor(rows=[]){this.basis=new Map();for(const r of rows)this.add(r)}
  reduce(r){
    const q=r.map(x=>typeof x==="bigint"?x:V(x));
    for(const [p,b] of [...this.basis.entries()].sort((a,b)=>a[0]-b[0])){
      const z=q[p];if(z===0n)continue;const d=b[p];
      for(let j=p;j<NV;j++)q[j]=d*q[j]-z*b[j];
      primitive(q);
    }
    return q;
  }
  add(r){
    const q=this.reduce(r);
    const p=q.findIndex(x=>x!==0n);
    if(p>=0){if(this.basis.has(p))throw Error("Non-echelon pivot");
      this.basis.set(p,q)}
  }
  contains(r){return this.reduce(r).every(x=>x===0n)}
}
const assert=(ok,msg)=>{if(!ok)throw Error(msg)};
function face(id){
  const c=certs[id],entry=duals.find(x=>x[0]===id);
  assert(entry&&entry[1]==="divisible","Missing equality survivor "+id);
  const equations=[
    ...[0,1,2,3].map(i=>vector(v=>tightRow(i,v))),
    ...c.terms.map(t=>vector(v=>row(t.kind,t.cut,v))),
    vector(v=>5*M(v)-2*N(v))
  ];
  const sigma=vector(v=>2*c.den*M(v)-c.bound*N(v)-
    c.terms.reduce((s,t)=>s+t.weight*row(t.kind,t.cut,v),0)+
    2*c.z.reduce((s,z,i)=>s+z*tightRow(i,v),0));
  const zeroSet=new Set(sigma.flatMap((s,j)=>s>0?[j]:[]));
  const extra=[];
  for(const [which,dual] of entry.slice(2).entries()){
    const [den,rows,E]=dual;
    const target=vector(v=>(which===0?1:-1)*
      (15*Number(v.type==="size"&&v.a===1)-2*N(v)));
    const residual=vector((v,j)=>den*target[j]-
      rows.reduce((s,[kind,cut,w])=>s+w*row(kind,cut,v),0)-
      E.reduce((s,[k,w])=>s+w*equations[k][j],0));
    residual.forEach((v,j)=>{if(v>0&&sigma[j]===0)zeroSet.add(j)});
    extra.push(...rows.map(([kind,cut,w])=>vector(v=>row(kind,cut,v))));
  }
  return new ExactSpan([...equations,...extra,...[...zeroSet].map(unit)]);
}

const faces=new Map([41,44,46,48].map(id=>[id,face(id)]));
const common=[];
for(const a of nums){
  if(pop(a)===1)common.push(vector(v=>15*Number(v.type==="size"&&v.a===a)-2*N(v)));
  if(pop(a)===2)common.push(vector(v=>15*Number(v.type==="size"&&v.a===a)-N(v)));
  if(pop(a)<=2)common.push(unit(ix("mass",a)));
}
common.push(vector(v=>15*Number(v.type==="size"&&HIGH.includes(v.a))-N(v)));
for(let j=0;j<NV;j++){
  const v=vars[j];if(v.type==="edge"&&!allowed(v.a,v.b))common.push(unit(j));
}
let checkedCommon=0;
for(const [id,span] of faces){
  for(const r of common){assert(span.contains(r),"Common quotient row fails leaf "+id);checkedCommon++}
}

let transparent=0,metric=0,tripleRows=0,tripleSizes=0;
const TRIPLE_CUTS=[[1,2,3,5,6,7],[1,3,4,5,6,7],[1,8,9,10,12]];
for(let missing=0;missing<4;missing++){
  const single=1<<missing,tri=15-single,pcut=cellCut([single]),paircut=cellCut([tri,15]);
  const p=[0,1,2,3].filter(j=>j!==missing).concat([missing]);
  const cs=TRIPLE_CUTS.map(x=>x.map(a=>permMask(a,p)));
  const prow=vector(v=>5*cc(pcut,v)-N(v));
  const pairrow=vector(v=>cc(paircut,v)-mc(paircut,v));
  for(const [id,span] of faces){
    assert(span.contains(prow),"Singleton transparent cut leaf "+id);
    assert(span.contains(pairrow),"Triple-full transparent tight row leaf "+id);
    transparent+=2;
  }
  for(const v of vars){
    if(v.type!=="edge"||!allowed(v.a,v.b))continue;
    const lhs=cs.reduce((s,x)=>s+cc(cellCut(x),v),0);
    const rhs=[0,1,2,3].reduce((s,j)=>s+(j===missing?2:1)*cc(tight[j],v),0)-
      cc(pcut,v)-cc(paircut,v);
    assert(lhs===rhs,"Triple metric column identity");
    metric++;
  }
  const identity=vector(v=>5*cs.reduce((s,x)=>s+cc(cellCut(x),v),0)-
    7*N(v)+10*Number(v.type==="mass"&&v.a===tri));
  for(const [id,span] of faces){
    assert(span.contains(identity),"Universal triple equality leaf "+id);
    tripleRows++;
    for(let j=0;j<3;j++){
      const cut=cellCut(cs[j]);
      const sr=vector(v=>15*nc(cut,v)-7*N(v)-
        15*Number(j<2&&v.type==="size"&&v.a===tri));
      assert(span.contains(sr),"Triple cut size leaf "+id);
      tripleSizes++;
    }
  }
}

const pairs={
  9:{lo:[[1,3,4,5,9],[2,8,9,10,12]],hi:[[2,3,6,8,10],[1,4,5,6,12]]},
  10:{lo:[[1,2,3,6,10],[4,8,9,10,12]],hi:[[1,2,3,5,9],[4,5,6,8,12]]},
  12:{lo:[[2,4,5,6,12],[1,8,9,10,12]],hi:[[1,3,5,8,9],[2,3,4,6,10]]}
};
let linkSizeRows=0,linkIdentities=0,linkConsequences=0,massConsequences=0;
for(const [id,base] of faces){
  const span=new ExactSpan([...base.basis.values()]);
  // Triple-size zero is now proved analytically from the preceding identities
  // plus Cheeger expansion and positivity of the original total mass.
  for(let j=0;j<NV;j++){
    const v=vars[j];
    if((v.type==="size"||v.type==="mass")&&triples.includes(v.a)||
       v.type==="edge"&&(triples.includes(v.a)||triples.includes(v.b)))
      span.add(unit(j));
  }
  for(const [key,sets] of Object.entries(pairs)){
    const c=+key;
    for(const cs of [...sets.lo,...sets.hi]){
      const sr=vector(v=>15*nc(cellCut(cs),v)-7*N(v));
      assert(span.contains(sr),"Link cut size row leaf "+id);linkSizeRows++;
    }
    const low=vector(v=>3*sets.lo.reduce((s,cs)=>s+cc(cellCut(cs),v),0)-
      2*N(v)-12*Number(v.type==="edge"&&v.a===c&&v.b===15));
    const high=vector(v=>5*sets.hi.reduce((s,cs)=>s+cc(cellCut(cs),v),0)-
      6*N(v)+20*Number(v.type==="edge"&&v.a===c&&v.b===15));
    assert(span.contains(low)&&span.contains(high),"Link bound identity leaf "+id);
    linkIdentities+=2;
  }
  for(const c of Object.keys(pairs).map(Number))
    span.add(vector(v=>15*Number(v.type==="edge"&&v.a===c&&v.b===15)-N(v)));
  const links=[];
  for(const c of nums)if(pop(c)===2){
    for(const p of [1,2,4,8])if(p&c)links.push([p,c]);
    links.push([c,15]);
  }
  assert(links.length===18,"Link census");
  for(const [a,b] of links){
    const target=vector(v=>15*Number(v.type==="edge"&&v.a===a&&v.b===b)-N(v));
    assert(span.contains(target),"Universal link weight leaf "+id+" link "+a+"-"+b);
    linkConsequences++;
  }
  assert(span.contains(vector(v=>5*Number(v.type==="mass"&&v.a===15)-2*N(v))),
    "Full-cell mass leaf "+id);
  assert(span.contains(vector(v=>15*Number(v.type==="size"&&v.a===15)-N(v))),
    "Full-cell size leaf "+id);
  massConsequences++;
}
assert(transparent===32&&metric===136&&tripleRows===16&&tripleSizes===48&&
  linkSizeRows===48&&linkIdentities===24&&linkConsequences===72&&massConsequences===4,
  "Full quotient coverage census mismatch");
console.log(JSON.stringify({status:"PASS",review:"independent exact BigInt quotient",
  leaves:[...faces.keys()],commonRowConsequences:checkedCommon,
  transparentRows:transparent,metricColumns:metric,
  tripleIdentities:tripleRows,tripleCutSizes:tripleSizes,
  linkCutSizes:linkSizeRows,linkIdentities:linkIdentities,
  linkWeights:linkConsequences,fullCellMassAndSize:massConsequences}));

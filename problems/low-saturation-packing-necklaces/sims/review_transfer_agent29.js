#!/usr/bin/env node
// Independent Agent29 exact transfer relation audit; no order cutoff.
function audit(){
const check=(x,msg="assertion failed")=>{if(!x)throw Error(msg)};
const key=xs=>xs.join(",");
function image(mask,R){let ans=0n;for(let i=0;mask;i++,mask>>=1n)if(mask&1n)ans|=R[i];return ans}
const compose=(A,B)=>A.map(a=>image(a,B));
const diagonal=A=>A.some((a,i)=>Boolean(a&(1n<<BigInt(i))));
const eq=(a,b)=>key(a)===key(b);
function closure(roots,gens,verify=()=>{}){
 let arr=[],seen=new Set();function add(a){let k=key(a);if(!seen.has(k)){arr.push(a);seen.add(k)}}
 roots.forEach(add);
 for(let i=0;i<arr.length;i++)for(let b of gens){let c=compose(arr[i],b);verify(c);add(c)}
 return arr;
}
function build(s,kind,extra=[]){
 const n=s.length,idx=Array.from({length:n},(_,i)=>i);
 function* op(d,t){
  if(t==="E")for(let a of idx){if(d[a]===s[a])yield s.map((r,i)=>i===a?0:Math.min(r,d[i]+1))}
  if(t==="T")for(let a of idx)for(let b of idx){if(a!==b&&d[a]===s[a]&&d[b]===s[b])yield s.map((r,i)=>i===a?0:i===b?1:Math.min(r,d[i]+1))}
  if(t==="Q")for(let a of idx)for(let b of idx)for(let c of idx){
   if(c===a||c===b||a===b&&s[a]>1||d[a]!==s[a]||d[b]!==s[b]||d[c]+2<=s[c])continue;
   yield s.map((r,i)=>i===c?0:i===a||i===b?1:Math.min(r,d[i]+2))
  }
 }
 const kinds=kind==="T"?["E","T"]:["E","T","Q"];
 const states=[],I=new Map();
 function add(d){const k=key(d);if(!I.has(k)){I.set(k,states.length);states.push(d)}}
 idx.forEach(a=>add(s.map((r,i)=>i===a?0:r)));extra.forEach(add);
 for(let i=0;i<states.length;i++)for(let t of kinds)for(let d of op(states[i],t))add(d);
 const bit=d=>1n<<BigInt(I.get(key(d)));
 const R=Object.fromEntries(kinds.map(t=>[t,states.map(d=>Array.from(op(d,t)).reduce((a,e)=>a|bit(e),0n))]));
 const mask=f=>states.reduce((m,d,i)=>f(d)?m|(1n<<BigInt(i)):m,0n);
 return {R,states,bit,mask,idx};
}
function powers(a,E){let D=[];while(!D.some(b=>eq(a,b))){D.push(a);a=compose(a,E)}return {D,start:D.findIndex(b=>eq(a,b))}}
let out=[];
for(let s of [[1,2,3,3],[1,2,2,4],[2,2,2,2,4],[1,2,3,4,5]]){
 const {R,states}=build(s,"T"),{D}=powers(compose(compose(R.T,R.E),R.E),R.E),C=closure(D,D);
 check(D.slice(1).every(diagonal));
 const pairs=D.flatMap(a=>D.map(b=>compose(a,b)));check(pairs.every(diagonal));closure(pairs,D,a=>check(diagonal(a)));
 out.push([s,states.length,D.length,C.length,C.filter(a=>!diagonal(a)).length])
}
check(JSON.stringify(out.map(x=>x.slice(1,4)))===JSON.stringify([[35,8,60],[33,7,40],[103,6,12],[228,11,133]]));
for(let s of [[1,2,3,4],[2,2,2,2,4]]){
 const {R,states,bit,mask,idx}=build(s,"Q"),{D,start}=powers(compose(compose(R.Q,R.E),R.E),R.E),C=closure(D,D);
 let I=0n;for(let a of idx)for(let b of idx)for(let c of idx)if(new Set([a,b,c]).size===3)I|=bit(s.map((r,i)=>i===a?0:i===b||i===c?1:r));
 const F=mask(d=>d.filter((x,i)=>x===s[i]).length>=2);
 let roots=new Set(),a=image(image(I,R.E),R.E);
 while(!roots.has(a)){roots.add(a);a=image(a,R.E)}
 let todo=Array.from(roots),S=new Set(todo);
 for(let i=0;i<todo.length;i++){check(Boolean(todo[i]&F));for(let b of D){let c=image(todo[i],b);if(!S.has(c)){S.add(c);todo.push(c)}}}
 if(s.length===5){check(states.length===103&&D.length===6&&start===5&&C.length===8&&S.size===1);check(!diagonal(D[0])&&!diagonal(D[1])&&D.slice(2).every(diagonal));
 for(let i=0;i<D.length;i++)for(let j=0;j<D.length;j++)check(diagonal(compose(D[i],D[j]))!==(i===0&&j===0));
 const abc=compose(compose(D[0],D[0]),D[0]);
 for(let a of D)for(let b of D)for(let c of D)check(eq(compose(compose(a,b),c),abc));check(diagonal(abc)&&D.every(a=>eq(compose(abc,a),abc)))}
 else check(C.every(diagonal));
 out.push([s,states.length,D.length,C.length,S.size])
}
const s=[2,2,2,2,3],q=[0,1,2].map(j=>s.map((r,i)=>i===j?0:i===3?2:1));
const {R,states,bit,mask}=build(s,"T",q),{D,start}=powers(R.E,R.E);
check(states.length===82&&D.length===6&&start===5);
const A=D.map(a=>compose(a,R.T)),roots=new Set(q.flatMap(d=>A.slice(1).map(a=>image(bit(d),a))));
const F=[0,1,2].map(j=>mask(d=>d[j]===0&&d[4]===3&&[0,1,2].every(i=>i===j||d[i]===2)));
let todo=Array.from(roots),S=new Set(todo);
for(let i=0;i<todo.length;i++){for(let a of D.slice(1))for(let f of F)check(Boolean(image(todo[i],a)&f));for(let a of A){let z=image(todo[i],a);if(!S.has(z)){S.add(z);todo.push(z)}}}
const G=D.map(a=>compose(R.T,a)),C=closure(G,G,a=>check(diagonal(a)));
check(roots.size===8&&S.size===15&&C.length===12&&!diagonal(G[0])&&G.slice(1).every(diagonal));
out.push(["branching",states.length,D.length,roots.size,S.size,C.length]);return out;
}
console.log(JSON.stringify(audit()));

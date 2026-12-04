#!/usr/bin/env node
// Agent29 boundary extension; restricted hypotheses, NOT full conjecture.
function audit(){
const P=[1,2,3,4],C=[0,...P],T=[];
for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)T.push([0,[P[i],P[j]]]);
for(let a of P)for(let b of P)if(a!==b)T.push([a,[a,b]]);
const S=C.flatMap(a=>C.filter(b=>b!==a).map(b=>[a,b])),I=new Map(S.map((s,i)=>[s.join(","),i]));
function local([a,v,b],branches){
 if(v===a||v===b||a===b&&a!==0&&a!==-1)return false;
 const F=new Set([a,v,b].filter(x=>x>0)),L=[];
 for(let [c,A] of branches){
  if(v&&c){if(v===c)return false;}
  else{let x=P.filter(p=>!F.has(p)&&!A.includes(p));if(!x.length)return false;L.push(x)}
 }
 return L.length<2||new Set(L.flat()).size>=2
}
const bit=i=>1<<i;
const R=T.map(t=>S.map(([a,v])=>C.reduce((m,b)=>v!==b&&local([a,v,b],[t])?m|bit(I.get([v,b].join(","))):m,0)));
let starts=new Set(),ends=new Set();
for(let i=0;i<T.length;i++)for(let j=i;j<T.length;j++){
 if(T[i][0]===0&&T[j][0]===0)continue;
 starts.add(S.reduce((m,[a,b],k)=>local([-1,a,b],[T[i],T[j]])?m|bit(k):m,0));
 ends.add(S.reduce((m,[a,b],k)=>local([a,b,-1],[T[i],T[j]])?m|bit(k):m,0))
}
let todo=Array.from(starts),seen=new Set(todo);
for(let i=0;i<todo.length;i++){
 let s=todo[i];for(let e of ends)if(!(s&e))throw Error("extension failed");
 for(let r of R){let t=r.reduce((m,a,i)=>s&bit(i)?m|a:m,0);if(!seen.has(t)){seen.add(t);todo.push(t)}}
}
const result=[S.length,T.length,starts.size,ends.size,seen.size];
if(result.join(",")!=="20,18,64,64,327")throw Error(result.join(","));
return result;
}
console.log(audit());

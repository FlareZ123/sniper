// Exact tests of majority-translation rigidity and sparse block completion.
// Run: node polarity_majority_agent10.js
"use strict";
function assert(b,m){if(!b)throw Error(m);}
let seed=20261202;
function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function* perms(a){if(a.length===0){yield [];return;}for(let i=0;i<a.length;i++)for(const p of perms(a.filter((_,j)=>j!==i)))yield [a[i],...p];}
const range=n=>Array.from({length:n},(_,i)=>i);
const inv=p=>{const a=[];p.forEach((v,i)=>a[v]=i);return a;};
function valid(B){const q=B.length;for(let i=0;i<q;i++)for(let j=0;j<q;j++){
  if(new Set(B[i][j]).size!==q)return false;
  for(let u=0;u<q;u++)if(B[j][i][B[i][j][u]]!==u)return false;
}
for(let i=0;i<q;i++)for(let k=i+1;k<q;k++)for(let u=0;u<q;u++)
  if(new Set(range(q).map(l=>B[l][k][B[i][l][u]])).size!==q)return false;
return true;}
function prime(p){return {q:p,add:(x,y)=>(x+y)%p,neg:x=>(p-x)%p,mul:(x,y)=>x*y%p,bar:x=>x};}
function square(p){const q=p*p,mod=x=>(x%p+p)%p;let d=2;while(range(p).some(x=>x*x%p===d))d++;
  return {q,add:(x,y)=>mod(x%p+y%p)+p*mod(Math.floor(x/p)+Math.floor(y/p)),
    neg:x=>mod(-x%p)+p*mod(-Math.floor(x/p)),
    mul:(x,y)=>{const a=x%p,b=Math.floor(x/p),c=y%p,e=Math.floor(y/p);return mod(a*c+d*b*e)+p*mod(a*e+b*c);},
    bar:x=>x%p+p*mod(-Math.floor(x/p))};}
function model(F,unitary){const q=F.q;return range(q).map(i=>range(q).map(j=>range(q).map(u=>F.add(F.mul(unitary?F.bar(i):i,j),F.neg(unitary?F.bar(u):u)))));}
function relabel(B,p){const q=B.length,ip=p.map(inv);return range(q).map(i=>range(q).map(j=>range(q).map(u=>p[j][B[i][j][ip[i][u]]])));}
function shuffle(q){const a=range(q);for(let i=q-1;i>0;i--){let j=rng(i+1);[a[i],a[j]]=[a[j],a[i]];}return a;}
function goodRows(B,F){const q=F.q;return range(q).filter(i=>range(q).every(j=>{
  const c=F.add(B[i][j][0],F.neg(B[i][0][0]));
  return range(q).every(u=>B[i][j][u]===F.add(B[i][0][u],c));}));}
function normalize(B,F,G){const q=F.q,zero=G[0],f=B[zero][zero],p=range(q).map(j=>{const t=F.add(f[0],F.neg(B[zero][j][0]));return range(q).map(u=>F.add(u,t));});
  let C=relabel(B,p);for(let j=0;j<q;j++)assert(C[zero][j].every((v,u)=>v===f[u]),"pivot normalization");
  const fixed=range(q).find(u=>f[u]===u);assert(fixed!==undefined,"odd involution");
  C=relabel(C,range(q).map(()=>range(q).map(u=>F.add(u,F.neg(fixed)))));
  const L=C[zero][zero];
  assert(range(q).every(u=>range(q).every(v=>L[F.add(u,v)]===F.add(L[u],L[v]))),"additive");
  assert(range(q).every(u=>L[L[u]]===u),"involution");
  for(let i=0;i<q;i++)for(let j=0;j<q;j++)assert(range(q).every(u=>C[i][j][u]===F.add(L[u],C[i][j][0])),"common affine part");
  const h=L.filter((v,u)=>v===u).length;
  assert(B.reduce((a,row,i)=>a+row[i].filter((v,u)=>v===u).length,1)===1+q*h,"absolute count");
  for(let i=0;i<q;i++)for(let k=i+1;k<q;k++)assert(new Set(range(q).map(l=>F.add(C[i][l][0],F.neg(C[k][l][0])))).size===q,"GH differences");
}
let relabelChecks=0,majorityChecks=0;
for(const [F,u] of [[prime(3),false],[prime(5),false],[prime(7),false],[square(3),false],[square(3),true],[square(5),true]]){
  const B=model(F,u),q=F.q;assert(valid(B),"base");
  for(let t=0;t<100;t++){
    const p=range(q).map(()=>{const s=rng(q);return t%2===0?range(q).map(x=>F.add(x,s)):shuffle(q);});
    const C=relabel(B,p);assert(valid(C),"relabel");
    const G=goodRows(C,F);if(G.length>q/2){normalize(C,F,G);majorityChecks++;}
    relabelChecks++;
  }
}
function sparseZero(B,G,S,choices){const q=B.length;for(const k of G){const v=Array(q).fill(0);for(let i=0;i<S.length;i++)if(choices[i]){const [a,b]=choices[i];v[B[S[i]][k][a]]++;v[B[S[i]][k][b]]--;}if(v.some(Boolean))return false;}return true;}
let sparseChecks=0;
for(const F of [prime(3),prime(5),prime(7),square(3),square(5)]){
  const B=model(F,false),q=F.q,s=(q-1)/2,S=range(s),G=range(q).slice(s),opts=[null];
  for(let a=0;a<q;a++)for(let b=0;b<q;b++)if(a!==b)opts.push([a,b]);
  if(q<=7){function rec(a){if(a.length===s){if(a.some(Boolean)){assert(!sparseZero(B,G,S,a),"sparse nullspace");sparseChecks++;}return;}for(const x of opts)rec([...a,x]);}rec([]);}
  else for(let j=0;j<10000;j++){const a=S.map(()=>opts[rng(opts.length)]);if(a.some(Boolean)){assert(!sparseZero(B,G,S,a),"sampled sparse nullspace");sparseChecks++;}}
}
// Enumerate all normalized q=3 arrays: offpivot maps are identities, pivot diagonal any involution.
const P=[...perms(range(3))],I=P.filter(p=>p.every((v,u)=>p[v]===u)),id=range(3),arrays=[];
for(const a of I)for(const b of I)for(const c of I)for(const d of P){
  const B=[[a,id,id],[id,b,d],[id,inv(d),c]];if(valid(B))arrays.push(B);
}
let completionPairs=0,submajorityPairs=0;
for(let i=0;i<arrays.length;i++)for(let j=i+1;j<arrays.length;j++){
  const g=range(3).filter(k=>JSON.stringify(arrays[i][k])===JSON.stringify(arrays[j][k])).length;
  assert(g<=1,"majority completion uniqueness");completionPairs++;if(g===1)submajorityPairs++;
}
console.log(JSON.stringify({relabelChecks,majorityChecks,sparseChecks,normalizedQ3Arrays:arrays.length,completionPairs,submajorityPairs},null,2));

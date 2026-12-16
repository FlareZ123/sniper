import fs from 'node:fs';
import assert from 'node:assert/strict';
import {fileURLToPath} from 'node:url';
const file=process.argv[2]||fileURLToPath(new URL('./strong-total-small-certs-agent27.json',import.meta.url));
const D=JSON.parse(fs.readFileSync(file,'utf8'));
const pairs=n=>{let e=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)e.push([i,j]);return e};
const perms=a=>a.length===0?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[x,...p]));
const bits=x=>{let a=[];while(x){let b=x&-x;a.push(31-Math.clz32(b));x^=b}return a};
const seteq=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
function verify(d){
 const {n,k,G,V,M,E,Z,kind,mask}=d, P=pairs(n), FULL=(1<<k)-1;
 assert(seteq(G.map(x=>x.join(',')),bits(mask).map(i=>P[i].join(','))));
 assert(V.length===n&&M.length===n&&Z.length===G.length);
 assert(V.every(v=>Number.isInteger(v)&&0<=v&&v<k));
 assert(new Set(M.map(a=>a.join(','))).size===n);
 if(kind==='injective'){
  assert(new Set(V).size===n);
  assert(k===(n%2===0||G.length>=(n-1)/2?n+1:n+2));
 }else{assert(kind==='unrestricted'&&n===5&&G.length===1&&k===6)}
 let A=V.map(v=>1<<v),Gset=new Set(G.map(e=>e.join(','))),S=new Map(),j=0;
 for(let [u,v] of P){
  let a=E[j++],b=a;
  if(Gset.has([u,v].join(','))){b=E[j++];assert(a!==b);S.set([u,v].join(','),[a,b])}
  else assert(V[u]!==V[v]);
  assert([a,b].every(c=>Number.isInteger(c)&&0<=c&&c<k));
  assert(!(A[u]>>a&1)&&!(A[v]>>b&1));
  A[u]|=1<<a;A[v]|=1<<b;
 }
 assert(j===E.length);
 for(let u=0;u<n;u++){assert(bits(A[u]).length===n);assert(seteq(bits(FULL^A[u]),M[u]))}
 for(let i=0;i<G.length;i++){
  const [u,v]=G[i],[a,b]=S.get(G[i].join(',')),z=Z[i];
  assert(Number.isInteger(z)&&0<=z&&z<k&&![a,b,V[u],V[v]].includes(z));
  A.push((1<<a)|(1<<b)|(1<<z));
 }
 assert(new Set(A).size===A.length);
}
for(const d of D)verify(d);
for(const n of [4,5,6]){
 const P=pairs(n),I=new Map(P.map((e,i)=>[e.join(','),i]));
 const Q=perms(Array.from({length:n},(_,i)=>i)).map(p=>P.map(([i,j])=>1<<I.get([p[i],p[j]].sort((a,b)=>a-b).join(','))));
 const seen=new Set(),C=D.filter(d=>d.n===n&&d.kind==='injective');
 for(const d of C){assert(!seen.has(d.mask));let S=bits(d.mask);for(const q of Q)seen.add(S.reduce((s,i)=>s|q[i],0))}
 assert(seen.size===1<<P.length);
 console.log('n='+n+' representatives='+C.length+' labelled graphs covered='+seen.size);
}
assert(D.filter(d=>d.kind==='unrestricted').length===1);
assert(D.length===202);
const cycles=[[3,[0,1,2],5,[0,1,2,0,3,4]],[4,[0,2,3],4,[0,1,2,0,3,2,1,3]],[5,[0,2,4],5,[0,1,2,0,1,3,0,2,3,4]],[6,[0,2,4],5,[0,1,2,0,1,3,0,2,3,1,2,4]]];
for(const [l,originals,k,a] of cycles){
 assert(a.length===2*l&&a.every(c=>0<=c&&c<k));
 for(let j=0;j<a.length;j++)assert(new Set([a[j],a[(j+1)%a.length],a[(j+2)%a.length]]).size===3);
 let P=Array.from({length:l},(_,i)=>[a[(2*i-1+a.length)%a.length],a[2*i],a[2*i+1]].sort((x,y)=>x-y).join(','));
 assert(new Set(P).size===l);
 assert(new Set(originals.map(i=>a[2*i])).size===3);
}
console.log('PASS 202 central graph certificates, all graph orbits n=4..6, plus four small cycles.');

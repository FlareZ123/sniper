// Exact independent untrimmed graph proof, Node standard library only.
const fs=require('fs'), path=require('path'), assert=require('assert');
const f=[2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2];
function build(file,N,a,b,expected) {
 const rows=fs.readFileSync(path.join(__dirname,file),'utf8').trim().split(/\n/).map(s=>s.trim().split(/\s+/).map(Number));
 assert(rows.length===expected);
 const C=Array.from({length:N+1},()=>[]);
 let maxl=0;
 for(const [n,...v] of rows){
  assert(n===v.length && n>0 && n<=N && v.some(x=>x!==0));
  assert(v.every(x=>Number.isSafeInteger(x)&&Math.abs(x)<=100000));
  maxl=Math.max(maxl,v.reduce((s,t)=>s+Math.abs(t),0));
  let p=Array(n+12).fill(0);
  for(let i=0;i<n;i++)for(let j=0;j<13;j++)p[i+j]+=v[i]*f[j];
  let B=p.reduce((s,t)=>s+Math.abs(t),0);
  assert(B>0 && Number.isSafeInteger(b*5*maxl) && Number.isSafeInteger(a*B));
  C[n].push([v,B],[[...v].reverse(),B]);
 }
 function enumeration(trim=false){
  let L=new Set(['']),counts=[];
  for(let n=1;n<=N;n++){
   let next=new Set();
   for(let w of L)for(let k=0;k<6;k++){
    let z=w+k;if(!L.has(z.slice(1)))continue;
    let ok=true;for(let [v,B] of C[n]){
     let dot=0;for(let j=0;j<n;j++)dot+=(2*(z.charCodeAt(j)-48)-5)*v[j];
     if(b*Math.abs(dot)>a*B){ok=false;break}
    }
    if(ok)next.add(z);
   }
   if(trim&&n>1)for(;;){
    let P=new Set(),S=new Set();for(let w of next){P.add(w.slice(0,-1));S.add(w.slice(1))}
    let z=new Set();for(let w of next)if(S.has(w.slice(0,-1))&&P.has(w.slice(1)))z.add(w);
    if(z.size===next.size)break;next=z;
   }
   L=next;counts.push(L.size);
  }
  console.log(trim?'trimmed':'untrimmed',counts.join(' '));return L;
 }
 let L=enumeration();if(N===50){assert(enumeration(true).size===0);assert(maxl===1425524)}
 let A=new Map(),Rev=new Map(),V=new Set();
 for(let w of L){let u=w.slice(0,-1),v=w.slice(1);V.add(u);V.add(v);if(!A.has(u))A.set(u,[]);A.get(u).push(v);if(!Rev.has(v))Rev.set(v,[]);Rev.get(v).push(u)}
 return {L,A,Rev,V};
}
function topo(G,phase=[]){
 const P=new Set(phase),{A,Rev,V}=G,deg=new Map();
 for(let u of V)if(!P.has(u))deg.set(u,(Rev.get(u)||[]).filter(v=>!P.has(v)).length);
 const q=[...deg].filter(([u,d])=>d===0).map(([u])=>u),dp=new Map(q.map(u=>[u,0])),toCycle=phase.map(()=>0);
 let longest=0;
 for(let i=0;i<q.length;i++){let u=q[i];for(let v of A.get(u)||[]){
  let z=dp.get(u)+1;
  if(P.has(v)){let j=phase.indexOf(v);toCycle[j]=Math.max(toCycle[j],z);continue}
  if((dp.get(v)??-1)<z){dp.set(v,z);longest=Math.max(longest,z)}
  deg.set(v,deg.get(v)-1);if(deg.get(v)===0)q.push(v);
 }}
 assert(q.length===deg.size);
 let revdp=new Map(),fromCycle=phase.map(()=>0);
 for(let i=q.length-1;i>=0;i--){let u=q[i];revdp.set(u,Math.max(0,...(A.get(u)||[]).filter(v=>!P.has(v)).map(v=>1+revdp.get(v))))}
 for(let i=0;i<phase.length;i++)for(let v of A.get(phase[i])||[])if(!P.has(v))fromCycle[i]=Math.max(fromCycle[i],1+revdp.get(v));
 let reach=new Set();for(let u of phase)for(let v of A.get(u)||[])if(!P.has(v))reach.add(v);
 for(let u of q)if(reach.has(u))for(let v of A.get(u)||[]){assert(!P.has(v),'cycle return');reach.add(v)}
 console.log('graph vertices',V.size,'edges',G.L.size,'outside longest',longest,'entry',toCycle,'exit',fromCycle);
 return {longest,toCycle,fromCycle};
}
let G=build('noninteger-counterexample-agent8.cuts.txt',50,1,3,1165);
assert(G.V.size===24960&&G.L.size===25348);
assert(topo(G).longest===135);
G=build('noninteger-finite-agent42.cuts.txt',70,509,1483,1941);
assert(G.V.size===82652&&G.L.size===84684);
let h=[-3,-1,1,1,-1,-3,-1,1,1,-1,-3,-1,1],s=h.concat(h.map(x=>-x)).map(x=>(x+5)/2).join('');
let phase=Array.from({length:26},(_,i)=>s.repeat(4).slice(i,i+69));assert(new Set(phase).size===26);
for(let i=0;i<26;i++){let v=(G.A.get(phase[i])||[]).filter(v=>phase.includes(v));assert(v.length===1&&v[0]===phase[(i+1)%26])}
const t=topo(G,phase);assert(t.longest===151&&Math.max(...t.toCycle)===2&&Math.max(...t.fromCycle)===2);
console.log('PASS: fixed cuts prove ordinary N<=196 and exact circular N<=232');

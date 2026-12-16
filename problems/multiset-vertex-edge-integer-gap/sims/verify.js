// Node.js, no dependencies. Exact rooted gadget certificates, and sanity
// checks of the explicit global resolving sets. The lower bound and general
// upper bound for the spine construction are proved in the manuscript.
const assert=require('node:assert/strict');
const gadgets=[
 {name:'H+',n:10,r:3,E:[[0,1],[0,2],[0,3],[0,5],[1,6],[2,4],[2,6],[3,8],[4,5],[4,8],[5,7],[6,8],[8,9]],v:[0,1,6],e:[1,7],vc:[0,0,0,26],ec:[0,0,1]},
 {name:'H-',n:5,r:0,E:[[0,1],[0,2],[0,4],[1,2],[2,3]],v:[1],e:[3,4],vc:[0,3],ec:[0,0,1]}
];
function matrix(n,E){
 const A=Array.from({length:n},()=>[]);
 for(const [u,v] of E){A[u].push(v);A[v].push(u);}
 return Array.from({length:n},(_,s)=>{
  const d=Array(n).fill(-1),q=[s];d[s]=0;
  for(let i=0;i<q.length;i++)for(const u of A[q[i]])if(d[u]<0){d[u]=d[q[i]]+1;q.push(u);}
  assert(d.every(x=>x>=0));return d;
 });
}
function resolves(d,E,S,edge,root=null){
 const objs=edge?E:d.map((_,i)=>i);
 const dist=(o,s)=>edge?Math.min(d[o[0]][s],d[o[1]][s]):d[o][s];
 const keys=objs.map(o=>[root===null?null:dist(o,root),S.map(s=>dist(o,s)).sort((a,b)=>a-b)].map(JSON.stringify).join('|'));
 return new Set(keys).size===objs.length;
}
for(const H of gadgets){
 const d=matrix(H.n,H.E),V=d.map((_,i)=>i).filter(i=>i!==H.r);
 for(const edge of [false,true]){
  const expected=edge?H.ec:H.vc,counts=Array(expected.length).fill(0);
  for(let mask=0;mask<2**V.length;mask++){
   const S=V.filter((_,i)=>mask&(1<<i));
   if(S.length<counts.length&&resolves(d,H.E,S,edge,H.r))counts[S.length]++;
  }
  assert.deepEqual(counts,expected);
  assert(resolves(d,H.E,edge?H.e:H.v,edge,H.r));
  console.log(H.name,edge?'edge':'vertex',counts);
 }
}
for(const H of gadgets)for(let t=1;t<=8;t++){
 const D=4,C=t+D,L=5*C+5;
 let n=2*L+1,E=Array.from({length:n-1},(_,i)=>[i,i+1]);
 let v=[],e=[];
 for(let i=1;i<=t;i++){
  const map=Array.from({length:H.n},(_,j)=>j===H.r?L+i:n++);
  E.push(...H.E.map(([a,b])=>[map[a],map[b]]));
  v.push(...H.v.map(j=>map[j]));e.push(...H.e.map(j=>map[j]));
 }
 for(const root of [0,2*L]){
  const a=n++,b=n++;E.push([root,a],[root,b]);v.push(a);e.push(a);
 }
 const d=matrix(n,E);
 assert(resolves(d,E,v,false));assert(resolves(d,E,e,true));
 assert.equal(v.length,t*H.v.length+2);assert.equal(e.length,t*H.e.length+2);
 console.log('global',H.name,'copies',t,'n',n,'sizes',v.length,e.length);
}
console.log('PASS');

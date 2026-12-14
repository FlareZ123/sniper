// Exact F3 permutation-module augmentation filtration, Director 2026-12-14.
// Run with node ternary_coset_affine_director.js. No dependencies.
"use strict";
function span(vs) {
  const basis = [];
  for (let v of vs) {
    v = v.map(x => (x + 30) % 3);
    for (const r of basis) {
      const f = v[r.p];
      if (f) for (let i=0;i<9;i++) v[i] = (v[i]-f*r.v[i]+9)%3;
    }
    const p = v.findIndex(x=>x);
    if (p<0) continue;
    const f = v[p]; v = v.map(x=>x*f%3);
    for (const r of basis) {
      const f = r.v[p];
      if (f) r.v = r.v.map((x,i)=>(x-f*v[i]+9)%3);
    }
    basis.push({p,v}); basis.sort((x,y)=>x.p-y.p);
  }
  return basis.map(r=>r.v);
}
const ident=Array.from({length:9},(_,i)=>Array.from({length:9},(_,j)=>+(i===j)));
const x=Array.from({length:9},(_,i)=>((Math.floor(i/3)+1)%3)*3+i%3);
const trans=a=>Array.from({length:9},(_,i)=>Math.floor(i/3)*3+(i%3+a[Math.floor(i/3)]+3)%3);
const y=trans([0,1,-1]), w=trans([1,0,0]), z=trans([1,1,1]);
function delta(v,p) {
  const r=v.map(x=>(3-x)%3);
  for(let i=0;i<9;i++) r[p[i]]=(r[p[i]]+v[i])%3;
  return r;
}
for (const [label,gs,expected] of [
  ["regular C3^2",[x,z],[9,8,6,3,1,0]],
  ["extraspecial P1",[x,y],[9,8,7,5,4,2,1,0]],
  ["full wreath",[x,w],[9,8,7,6,5,4,3,2,1,0]]
]) {
  let V=ident, dims=[9];
  for(let j=1;j<=10&&V.length;j++) {
    V=span(V.flatMap(v=>gs.map(g=>delta(v,g))));
    dims.push(V.length);
  }
  if(JSON.stringify(dims)!==JSON.stringify(expected)) throw new Error(label+": "+dims);
  console.log(label+": "+dims.join(","));
}

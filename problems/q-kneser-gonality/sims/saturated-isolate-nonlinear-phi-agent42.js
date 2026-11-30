"use strict";
// Agent42, 2026-11-30. Exact nonlinear edge-correspondence certificate.
// Source: https://arxiv.org/pdf/2504.03033, pp. 2-3.
// Column masks; bit i is coordinate a_(i+1). No external dependencies.
const L = [
  [1,2,4,8,16,32,64],
  [2,4,3,24,8,120,40],
  [4,3,6,112,56,96,32],
  [8,32,48,99,71,50,108],
  [16,64,88,68,35,110,90],
  [32,16,112,91,54,121,81],
  [64,24,56,53,107,80,41]
];
function assert(ok, message) { if (!ok) throw new Error(message); }
function apply(cols, x) {
  return cols.reduce((v,c,i) => v ^ (((x >>> i) & 1) ? c : 0), 0);
}
function parity(x) {
  let p=0;
  while (x) { p ^= 1; x &= x-1; }
  return p;
}
function rank(cols) {
  const piv=[];
  let n=0;
  for (let x of cols) {
    while (x) {
      const b=31-Math.clz32(x);
      if (piv[b]===undefined) { piv[b]=x; n++; break; }
      x ^= piv[b];
    }
  }
  return n;
}
// Opposite multiplication: column i of R_j is column j of L_i.
const R = Array.from({length:7}, (_,j) => L.map(m => m[j]));
const maps = Array.from({length:16}, (_,t) =>
  Array.from({length:7}, (_,j) =>
    R.reduce((v,m,i) => v ^ ((((t << 3) >>> i) & 1) ? m[j] : 0), 0)));
const phi=Array(16).fill(-1);
phi[0]=0;
const records=[];
for (let t=1;t<16;t++) {
  const M=maps[t];
  assert(rank(M)===7, "Singular nonzero slice matrix");
  assert(M.slice(0,3).every(x => (x & 7)===0), "Nonzero high block");
  const A=M.slice(0,3).map(x => x >>> 3);
  const C=M.slice(3).map(x => x & 7);
  const B=M.slice(3).map(x => x >>> 3);
  assert(rank(A)===3 && rank(C)===3, "Wrong off-diagonal ranks");
  const ws=[], ls=[];
  for (let u=1;u<16;u++) {
    if (apply(C,u)===0) ws.push(u);
    if (A.every(v => parity(u & v)===0)) ls.push(u);
  }
  assert(ws.length===1 && ls.length===1, "Nonunique edge coordinate");
  const w=ws[0], lambda=ls[0];
  assert(phi[w]===-1, "Repeated kernel point");
  phi[w]=lambda;
  const bit=parity(lambda & apply(B,w));
  assert(bit===1, "Failed saturated-slice edge bit");
  records.push({t,w,lambda,bit});
}
assert(new Set(phi).size===16, "Not a point bijection");
// The additive parameterization makes every edge i,j use t=i XOR j.
for (let i=0;i<16;i++) for (let j=i+1;j<16;j++)
  assert(maps[i].every((x,k) => (x ^ maps[j][k])===maps[i^j][k]),
         "Parameter additivity failed");
const expected=[0,14,9,7,1,12,13,10,3,5,8,11,2,6,15,4];
assert(phi.every((x,i) => x===expected[i]), "Unexpected point map");
assert((phi[1] ^ phi[4]) !== phi[5], "Expected nonlinear witness missing");
console.log(JSON.stringify({
  status:"PASS",
  slice_size:16,
  nonzero_slice_matrices_checked:15,
  pairwise_difference_identities_checked:120,
  phi,
  nonlinear_witness:{u:1,v:4,phi_u:phi[1],phi_v:phi[4],
    phi_u_xor_phi_v:phi[1]^phi[4],phi_u_xor_v:phi[5]},
  edge_records:records
},null,2));

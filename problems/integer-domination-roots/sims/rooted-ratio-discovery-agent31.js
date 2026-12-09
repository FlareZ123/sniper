#!/usr/bin/env node
"use strict";
/*
Agent31 original pure-JavaScript rooted-ratio discovery machinery.
Recovered original simplex and dual-simplex functions; exported deterministic
driver follows the executed cold-start branch-and-bound used for the -8 witness.
Search uses floating point; acceptance uses exact integer prime valuations and
BigInt graph-state enumeration. No external solver package is required.
*/
function solveLP(A,b,c,eps=1e-8,maxPivots=10000) {
 const m=b.length,n=c.length;
 const B=Array.from({length:m},(_,i)=>n+i),N=Array.from({length:n+1},(_,j)=>j);
 const D=Array.from({length:m+2},()=>new Float64Array(n+2));
 for(let i=0;i<m;i++){D[i].set(A[i]);D[i][n]=-1;D[i][n+1]=b[i];}
 for(let j=0;j<n;j++)D[m][j]=-c[j];
 N[n]=-1;D[m+1][n]=1;let pivots=0;
 function pivot(r,s){
  const inv=1/D[r][s],row=D[r];
  for(let i=0;i<m+2;i++)if(i!==r){const k=D[i][s]*inv;if(k!==0){for(let j=0;j<n+2;j++)if(j!==s)D[i][j]-=row[j]*k;}D[i][s]*=-inv;}
  for(let j=0;j<n+2;j++)if(j!==s)row[j]*=inv;row[s]=inv;
  const t=B[r];B[r]=N[s];N[s]=t;pivots++;
 }
 function simplex(phase){
  const obj=phase===1?m+1:m;
  while(pivots<maxPivots){
   let s=-1;
   for(let j=0;j<=n;j++){if(phase===2&&N[j]===-1)continue;if(s<0||D[obj][j]<D[obj][s]-eps||(Math.abs(D[obj][j]-D[obj][s])<=eps&&N[j]<N[s]))s=j;}
   if(D[obj][s]>=-eps)return true;
   let r=-1;
   for(let i=0;i<m;i++){if(D[i][s]<=eps)continue;if(r<0){r=i;continue;}const a=D[i][n+1]/D[i][s],bb=D[r][n+1]/D[r][s];if(a<bb-eps||(Math.abs(a-bb)<=eps&&B[i]<B[r]))r=i;}
   if(r<0)return false;pivot(r,s);
  }throw new Error("Pivot limit");
 }
 let r=0;for(let i=1;i<m;i++)if(D[i][n+1]<D[r][n+1])r=i;
 if(m&&D[r][n+1]<-eps){
  pivot(r,n);if(!simplex(1)||D[m+1][n+1]<-eps)return{status:"infeasible",pivots};
  if(Math.abs(D[m+1][n+1])>eps)return{status:"infeasible",pivots};
  const ai=B.indexOf(-1);if(ai>=0){let s=0;for(let j=1;j<=n;j++)if(D[ai][j]<D[ai][s]-eps||(Math.abs(D[ai][j]-D[ai][s])<=eps&&N[j]<N[s]))s=j;if(Math.abs(D[ai][s])>eps)pivot(ai,s);}
 }
 if(!simplex(2))return{status:"unbounded",pivots};
 const x=new Float64Array(n);for(let i=0;i<m;i++)if(B[i]>=0&&B[i]<n)x[B[i]]=D[i][n+1];
 return{status:"optimal",value:D[m][n+1],x:Array.from(x),pivots};
}

function solveLPWithTableau(A,b,c,eps=1e-8,maxPivots=10000) {
 const m=b.length,n=c.length;
 const B=Array.from({length:m},(_,i)=>n+i),N=Array.from({length:n+1},(_,j)=>j);
 const D=Array.from({length:m+2},()=>new Float64Array(n+2));
 for(let i=0;i<m;i++){D[i].set(A[i]);D[i][n]=-1;D[i][n+1]=b[i];}
 for(let j=0;j<n;j++)D[m][j]=-c[j];
 N[n]=-1;D[m+1][n]=1;let pivots=0;
 function pivot(r,s){
  const inv=1/D[r][s],row=D[r];
  for(let i=0;i<m+2;i++)if(i!==r){const k=D[i][s]*inv;if(k!==0){for(let j=0;j<n+2;j++)if(j!==s)D[i][j]-=row[j]*k;}D[i][s]*=-inv;}
  for(let j=0;j<n+2;j++)if(j!==s)row[j]*=inv;row[s]=inv;
  const t=B[r];B[r]=N[s];N[s]=t;pivots++;
 }
 function simplex(phase){
  const obj=phase===1?m+1:m;
  while(pivots<maxPivots){
   let s=-1;
   for(let j=0;j<=n;j++){if(phase===2&&N[j]===-1)continue;if(s<0||D[obj][j]<D[obj][s]-eps||(Math.abs(D[obj][j]-D[obj][s])<=eps&&N[j]<N[s]))s=j;}
   if(D[obj][s]>=-eps)return true;
   let r=-1;
   for(let i=0;i<m;i++){if(D[i][s]<=eps)continue;if(r<0){r=i;continue;}const a=D[i][n+1]/D[i][s],bb=D[r][n+1]/D[r][s];if(a<bb-eps||(Math.abs(a-bb)<=eps&&B[i]<B[r]))r=i;}
   if(r<0)return false;pivot(r,s);
  }throw new Error("Pivot limit");
 }
 let r=0;for(let i=1;i<m;i++)if(D[i][n+1]<D[r][n+1])r=i;
 if(m&&D[r][n+1]<-eps){
  pivot(r,n);if(!simplex(1)||D[m+1][n+1]<-eps)return{status:"infeasible",pivots};
  if(Math.abs(D[m+1][n+1])>eps)return{status:"infeasible",pivots};
  const ai=B.indexOf(-1);if(ai>=0){let s=0;for(let j=1;j<=n;j++)if(D[ai][j]<D[ai][s]-eps||(Math.abs(D[ai][j]-D[ai][s])<=eps&&N[j]<N[s]))s=j;if(Math.abs(D[ai][s])>eps)pivot(ai,s);}
 }
 if(!simplex(2))return{status:"unbounded",pivots};
 const x=new Float64Array(n);for(let i=0;i<m;i++)if(B[i]>=0&&B[i]<n)x[B[i]]=D[i][n+1];
 return{status:"optimal",value:D[m][n+1],x:Array.from(x),pivots,tableau:{m,n,B,N,D:D.slice(0,m+1).map(row=>Array.from(row)),nextId:n+m+1}};
}

function dualReoptimize(tableau,eps=1e-7) {
 const {m,n,B,N,D}=tableau;let pivots=0;
 while(true){
  let r=-1;for(let i=0;i<m;i++)if(D[i][n+1]<-eps&&(r<0||D[i][n+1]<D[r][n+1]))r=i;
  if(r<0)break;
  let s=-1;
  for(let j=0;j<=n;j++){
   if(N[j]===-1||D[r][j]>=-eps)continue;
   if(s<0){s=j;continue;}
   const q=-D[m][j]/D[r][j],qq=-D[m][s]/D[r][s];
   if(q<qq-eps||(Math.abs(q-qq)<=eps&&N[j]<N[s]))s=j;
  }
  if(s<0)return{status:"infeasible",pivots};
  const inv=1/D[r][s],rr=D[r];
  for(let i=0;i<=m;i++)if(i!==r){const k=D[i][s]*inv;if(k!==0)for(let j=0;j<n+2;j++)if(j!==s)D[i][j]-=rr[j]*k;D[i][s]*=-inv;}
  for(let j=0;j<n+2;j++)if(j!==s)rr[j]*=inv;rr[s]=inv;
  [B[r],N[s]]=[N[s],B[r]];pivots++;
  if(pivots>10000)return{status:"limit",pivots};
 }
 const x=Array(n).fill(0);for(let i=0;i<m;i++)if(B[i]>=0&&B[i]<n)x[B[i]]=D[i][n+1];
 return{status:"optimal",cost:-D[m][n+1],x,pivots};
}

function childTableau(tableau, variable, sign, bound) {
 const {m,n,B,N,D,nextId}=tableau,bi=B.indexOf(variable);
 if(bi<0)throw new Error("Branched on nonbasic variable");
 const nr=Float64Array.from(D[bi],v=>-sign*v);
 nr[n+1]=sign*bound-sign*D[bi][n+1];
 const nd=D.slice(0,m).map(r=>Float64Array.from(r));nd.push(nr,Float64Array.from(D[m]));
 return{m:m+1,n,B:[...B,nextId],N:N.slice(),D:nd,nextId:nextId+1};
}


function factorInteger(value) {
  if (!Number.isSafeInteger(value) || value < 1)
    throw new Error("Prime factoring requires a positive safe integer");
  const out = {};
  for (let p = 2; p*p <= value; p += p === 2 ? 1 : 2) {
    while (value % p === 0) {
      out[p] = (out[p] || 0) + 1;
      value /= p;
    }
  }
  if (value > 1) out[value] = (out[value] || 0) + 1;
  return out;
}
function valuationColumn(numerator, denominator) {
  const out = factorInteger(numerator);
  for (const [p,e] of Object.entries(factorInteger(denominator)))
    out[p] = (out[p] || 0) - e;
  for (const p of Object.keys(out)) if (out[p] === 0) delete out[p];
  return out;
}
function exactBranchStates(branch, m) {
  const {n,root,edges} = branch;
  if (!Number.isInteger(n) || n < 1 || n > 20 ||
      !Number.isInteger(root) || root < 0 || root >= n)
    throw new Error("Exact selected-set checker supports branch orders 1..20");
  const closed = Array.from({length:n}, (_,i) => 1 << i);
  const seen = new Set();
  for (const [a,b] of edges) {
    if (!Number.isInteger(a) || !Number.isInteger(b) ||
        a < 0 || b < 0 || a >= n || b >= n || a === b)
      throw new Error("Invalid branch edge");
    const key = Math.min(a,b) + "," + Math.max(a,b);
    if (seen.has(key)) throw new Error("Parallel branch edge");
    seen.add(key); closed[a] |= 1 << b; closed[b] |= 1 << a;
  }
  let reach = 1, old = 0;
  while (reach !== old) {
    old = reach;
    for (let v = 0; v < n; ++v) if (reach & (1 << v)) reach |= closed[v];
  }
  const full = (1 << n) - 1;
  if (reach !== full) throw new Error("Disconnected branch");
  let A = 0n, B = 0n, C = 0n;
  for (let S = 0; S <= full; ++S) {
    let covered = 0, size = 0;
    for (let v = 0; v < n; ++v) if (S & (1 << v)) {
      covered |= closed[v]; ++size;
    }
    const weight = (-BigInt(m)) ** BigInt(size);
    if (covered === full) {
      if (S & (1 << root)) A += weight;
      else B += weight;
    } else if (covered === (full ^ (1 << root))) C += weight;
  }
  return {A,B,C,D:A+B,T:A+B+C};
}
function acceptCertificate(model, counts, columns, primes, target) {
  if (counts.some(v => !Number.isSafeInteger(v) || v < 0)) return null;
  for (const p of primes) {
    let sum = 0;
    for (let i = 0; i < counts.length; ++i) sum += counts[i]*(columns[i][p] || 0);
    if (sum !== (target[p] || 0)) return null;
  }
  const m = model.m;
  let productD = -BigInt(m), productT = 1n-BigInt(m), productB = 0n;
  let vertices = 2, edges = 1, branches = 1;
  const used = [];
  for (let i = 0; i < counts.length; ++i) if (counts[i]) {
    const branch = model.rows[i], state = exactBranchStates(branch,m);
    if (state.T === 0n ||
        state.D*BigInt(branch.den) !== state.T*BigInt(branch.num))
      throw new Error("Wrong input ratio at row " + i);
    productD *= state.D ** BigInt(counts[i]);
    productT *= state.T ** BigInt(counts[i]);
    productB *= state.B ** BigInt(counts[i]);
    vertices += counts[i]*branch.n;
    edges += counts[i]*(branch.edges.length+1);
    branches += counts[i];
    used.push({row:i,multiplicity:counts[i],n:branch.n,root:branch.root,
      edges:branch.edges,
      states:Object.fromEntries(Object.entries(state).map(([k,v]) => [k,String(v)]))});
  }
  if (-BigInt(m)*productT+productD-productB !== 0n)
    throw new Error("Exact hub polynomial identity failed");
  return {target:-m,vertices,edges,branches,connected:true,simple:true,
    fixedSingletonLeaves:1,additionalBranches:used,dominationValue:"0"};
}
function searchPrimeBalance(model, options={}) {
  if (!Number.isSafeInteger(model.m) || model.m < 3) throw new Error("m must be an integer >=3");
  const rows = model.rows;
  const columns = rows.map(r => valuationColumn(r.num,r.den));
  const target = factorInteger(model.m-1);
  const primes = [...new Set([...Object.keys(target),...columns.flatMap(Object.keys)])]
    .sort((a,b) => Number(a)-Number(b));
  const A = [], b = [];
  for (const p of primes) {
    const row = columns.map(c => c[p] || 0);
    A.push(row,row.map(v => -v));
    b.push(target[p] || 0,-(target[p] || 0));
  }
  const objective = rows.map(r => -r.n);
  const priority = model.branchPriority || [];
  const maxMillis = options.maxMillis === undefined ? 25000 : options.maxMillis;
  const maxNodes = options.maxNodes === undefined ? 10000 : options.maxNodes;
  const maxCost = options.maxCost === undefined ? 2500 : options.maxCost;
  const stack = [{bounds:[],depth:0}], start = Date.now();
  let nodes = 0, reportedInfeasible = 0;
  while (stack.length && Date.now()-start < maxMillis && nodes < maxNodes) {
    const node = stack.pop(), aa = A.slice(), bb = b.slice();
    for (const [variable,direction,value] of node.bounds) {
      const row = Array(rows.length).fill(0); row[variable] = direction;
      aa.push(row); bb.push(direction*value);
    }
    const sol = solveLP(aa,bb,objective,1e-7,3000); ++nodes;
    if (sol.status !== "optimal") { ++reportedInfeasible; continue; }
    if (-sol.value > maxCost) continue;
    const fractional = [];
    for (let i = 0; i < sol.x.length; ++i) {
      const f = Math.abs(sol.x[i]-Math.round(sol.x[i]));
      if (f > 1e-5) fractional.push([i,f]);
    }
    if (!fractional.length) {
      const counts = sol.x.map(Math.round);
      const certificate = acceptCertificate(model,counts,columns,primes,target);
      if (certificate) return {status:"exact_certificate",nodes,
        elapsedMillis:Date.now()-start,counts,certificate};
      continue;
    }
    let which = priority.find(i => fractional.some(([j]) => i === j));
    if (which === undefined) which = fractional.sort((a,b) => b[1]-a[1])[0][0];
    const value = sol.x[which], low = Math.floor(value), high = Math.ceil(value);
    const down = {bounds:[...node.bounds,[which,1,low]],depth:node.depth+1};
    const up = {bounds:[...node.bounds,[which,-1,high]],depth:node.depth+1};
    if (value-low < 0.5) stack.push(up,down); else stack.push(down,up);
  }
  return {status:stack.length ? "budget_exhausted" : "no_certificate_reported",
    nodes,reportedInfeasible,remainingNodes:stack.length,elapsedMillis:Date.now()-start,
    limitation:"Floating-point search status is not an exact impossibility certificate."};
}
const api = {solveLP,solveLPWithTableau,dualReoptimize,childTableau,
  valuationColumn,exactBranchStates,acceptCertificate,searchPrimeBalance};
if (typeof module !== "undefined" && module.exports) module.exports = api;
if (typeof require !== "undefined" && typeof module !== "undefined" && require.main === module) {
  const fs = require("node:fs");
  const inputPath = process.argv[2];
  if (!inputPath) throw new Error("Usage: node rooted-ratio-discovery-agent31.js MODEL.json");
  const model = JSON.parse(fs.readFileSync(inputPath,"utf8"));
  const result = searchPrimeBalance(model,model.searchOptions || {});
  console.log(JSON.stringify(result,null,2));
}


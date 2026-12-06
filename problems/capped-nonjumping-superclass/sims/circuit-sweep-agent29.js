
"use strict";
// Exact finite diagnostic for the suffix-circuit and independent boundary bits.
// node circuit-sweep-agent29.js
function assert(x, m) { if (!x) throw Error(m); }
function good(A) {
 const n=A.length, p=A[0].length;
 for(let a=0;a<n;a++) for(let b=a+1;b<n;b++) {
  let swapped=false;
  for(let j=0;j<p;j++) {
   if(A[a][j]===1&&A[b][j]===0) swapped=true;
   if(swapped&&A[a][j]===0&&A[b][j]===1) return false;
  }
 }
 return true;
}
function sweep(A) {
 const n=A.length, p=A[0].length, perm=Array.from({length:n},(_,i)=>i);
 const masks=perm.map(i=>1n<<BigInt(i)), zero=masks.length; masks.push(0n);
 const gates=Array(n+1).fill(null), outputs=[], seen=new Set(), ss=Array(n+1); ss[n]=zero;
 function add(a,b) { if(a===zero) return b; if(b===zero) return a;
  assert((masks[a]&masks[b])===0n,"overlap");
  let v=masks.length; masks.push(masks[a]|masks[b]); gates.push([a,b]); return v;
 }
 for(let k=n-1;k>=0;k--) ss[k]=add(perm[k],ss[k+1]);
 let swaps=0;
 for(let j=0;j<p;j++) {
  let z=0;
  for(let i=0;i<n;i++) if(A[perm[i]][j]===0) {
   for(let k=i;k>z;k--) {
    const a=perm[k-1], b=perm[k], key=a+","+b;
    assert(a<b&&!seen.has(key),"repeat or backward swap"); seen.add(key); swaps++;
    perm[k-1]=b; perm[k]=a; ss[k]=add(a,ss[k+1]);
   }
   z++;
  }
  let target=0n; for(let i=0;i<n;i++) if(A[i][j]) target|=1n<<BigInt(i);
  assert(masks[ss[z]]===target,"wrong suffix"); outputs.push(ss[z]);
 }
 assert(swaps<=n*(n-1)/2 && gates.length-(n+1)<=n-1+swaps,"size");
 // Reverse the DAG, preserving distinct output ports and multiplicity.
 const reverse=Array(gates.length).fill(0n);
 for(let j=0;j<p;j++) if(outputs[j]!==zero) reverse[outputs[j]]|=1n<<BigInt(j);
 for(let v=gates.length-1;v>=n+1;v--) if(gates[v]) for(let u of gates[v]) {
  assert((reverse[u]&reverse[v])===0n,"ambiguous reversed paths"); reverse[u]|=reverse[v];
 }
 for(let i=0;i<n;i++) {
  let target=0n;for(let j=0;j<p;j++) if(A[i][j]) target|=1n<<BigInt(j);
  assert(target===reverse[i],"transpose wrong");
 }
}
function hierarchical(A) {
 const n=A.length,p=A[0].length;
 let roots=[]; for(let j=0;j<p;j++){let v=0n;for(let i=0;i<n;i++)if(A[i][j])v|=1n<<BigInt(i);roots.push(v);}
 let work=0;
 function build(lo,hi,requests) {
  let k=hi-lo, rs=[...new Set(requests)];
  assert(rs.length<=k+1+k*(k-1)/2,"too many suffix sets");
  if(k<=1)return;
  let mid=Math.floor((lo+hi)/2), mask=((1n<<BigInt(mid))-1n)^((1n<<BigInt(lo))-1n);
  let L=rs.map(x=>x&mask),R=rs.map(x=>x^ (x&mask));
  for(let i=0;i<rs.length;i++)assert((L[i]&R[i])===0n&&(L[i]|R[i])===rs[i],"split wrong");
  work+=2*rs.length;build(lo,mid,L);build(mid,hi,R);
 }
 build(0,n,roots);assert(work<=12*n*n,"hierarchical size");
}
let matrices=0;
for(let n=1;n<=4;n++)for(let p=1;p<=4;p++)if(n*p<=16)
 for(let m=0;m<2**(n*p);m++) {
  const A=Array.from({length:n},(_,i)=>Array.from({length:p},(_,j)=>(m>>(i*p+j))&1));
  if(good(A)){sweep(A);hierarchical(A);matrices++;}
 }
let seed=1234567; function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let boundaryTrials=0;
for(let t=1;t<=5;t++)for(let trial=0;trial<100;trial++){
 let lines=[],pts=[];
 for(let a=t;a>=1;a--)for(let b=1;b<=t*t;b++)lines.push([a,b]);
 for(let x=1;x<=t;x++)for(let y=1;y<=2*t*t;y++)pts.push([x,y]);
 let ties=0,A=lines.map(([a,b])=>pts.map(([x,y])=>{if(a*x+b===y){ties++;return rnd(2);}return +(a*x+b>y);}));
 assert(ties===t**4 && good(A),"boundary freedom failed");boundaryTrials++;
 if(t<=3){sweep(A);hierarchical(A);}
}
console.log("PASS",matrices,"exhaustive diagonal-free matrices;",boundaryTrials,"boundary assignments");

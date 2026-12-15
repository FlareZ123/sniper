// Exact finite regression for weighted stationary MSTD upper proof.
// No floating point is used in the combinatorial and rational comparisons.
const assert=require("node:assert/strict");
const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n};
let envelope=0, edges=0, products=0, moments=0, variance=0;
for(let n=2;n<=7;n++){
 const lim=1<<n;
 for(const cross of [false,true]){
  const mid=Math.floor(n/2);
  const f=Array.from({length:lim},(_,U)=>{
   const seen=new Set();
   for(let a=0;a<n;a++)if(U>>a&1)for(let b=a;b<n;b++)if(U>>b&1){
    if(cross&&!(a<mid&&b>=mid))continue;
    if(a+b<n)seen.add(a+b);
   }
   return n-seen.size;
  });
  for(let ell=1;ell<=n;ell++){
   const L=Math.max(2*ell,Math.ceil(n/ell));
   const g=[],h=[];
   for(let U=0;U<lim;U++){
    let lo=0,hi=n;
    for(let V=0;V<lim;V++)if(pop(V)<=ell){
     const d=pop(U^V);
     lo=Math.max(lo,f[V]-L*d); hi=Math.min(hi,f[V]+ell*d);
     assert(f[U]-f[V]<=pop(V&~U)*pop(V));
     assert(f[V]-f[U]<=pop(U&~V)*pop(U));
    }
    assert(lo<=f[U]&&f[U]<=hi);
    if(pop(U)<=ell){assert.equal(lo,f[U]);assert.equal(hi,f[U]);}
    g.push(lo);h.push(hi);envelope++;
   }
   for(let U=0;U<lim;U++)for(let a=0;a<n;a++){
    assert(Math.abs(g[U]-g[U^(1<<a)])<=L);
    assert(Math.abs(h[U]-h[U^(1<<a)])<=ell);edges++;
   }
  }
 }
}
// All arithmetic below is integer-scaled. One-hot law rows use denominator 6.
// Arbitrary adaptive kernels, comparing same-direction threshold-product events.
function tuples(k,n,fn,a=[]){if(a.length===n){fn(a);return}for(let x=0;x<k;x++)tuples(k,n,fn,[...a,x])}
for(let k of [2,3])for(let n=1;n<=4;n++)for(let seed=0;seed<12;seed++){
 const rows=k===2?[[1,5],[2,4],[3,3],[4,2],[5,1]]:[[1,1,4],[1,2,3],[1,3,2],[2,1,3],[2,2,2],[2,3,1],[3,1,2],[3,2,1],[4,1,1]];
 const u=k===2?5:4,l=1;
 const path=[];
 tuples(k,n,x=>{
  let p=1,h=seed;
  for(let j=0;j<n;j++){const row=rows[h%rows.length];p*=row[x[j]];h=(h*17+x[j]+j+1)%997}
  path.push([x,p]);
 });
 assert.equal(path.reduce((s,x)=>s+x[1],0),6**n);
 tuples(n+1,k,th=>{
  for(let inc of [false,true]){
   let actual=0;
   for(let [x,p] of path){
    const cnt=Array(k).fill(0);for(let z of x)cnt[z]++;
    if(cnt.every((v,i)=>inc?v>=th[i]:v<=th[i]))actual+=p;
   }
   let rhs=1n;
   for(let i=0;i<k;i++){
    let z=0;
    for(let U=0;U<1<<n;U++){
     let c=pop(U),q=inc?u:l;
     if(inc?c>=th[i]:c<=th[i])z+=q**c*(6-q)**(n-c);
    }
    rhs*=BigInt(z);
   }
   assert(BigInt(actual)*6n**BigInt(n*(k-1))<=rhs);products++;
  }
 });
}
// Matching factorial count: exact close endpoint tuples versus a uniform combinatorial bound.
for(let N=4;N<=30;N+=2)for(let s=0;s<N/2;s++)for(let cross of [false,true]){
 const E=[];
 if(cross){for(let x=0;x<=s;x++)E.push([x,x+N-s])}
 else{for(let x=0;x<s-x;x++)E.push([x,s-x])}
 assert.equal(new Set(E.flat()).size,2*E.length);
 for(let L=1;L<=5;L++)for(let r=1;r<=3;r++){
  let bad=0,total=0;
  tuples(E.length,r,idx=>{
   if(new Set(idx).size!==r)return;
   total++;const pts=idx.flatMap(i=>E[i]);
   if(pts.some((v,i)=>pts.slice(i+1).some(z=>Math.abs(v-z)<L)))bad++;
  });
  let m=E.length;
  assert(bad<=4*r*r*L*(m+1)**(r-1));
  assert.equal(total,r>m?0:Array.from({length:r},(_,j)=>m-j).reduce((a,b)=>a*b,1));moments++;
 }
}
// Deterministic variance-convolution gates, integer weights and geometric factors.
for(let n=1;n<=7;n++)tuples(3,n,x=>{
 // m_j=x_j/2, rho=1/2; q_j=sum m_{j+d}/2^(d-1).
 // scale all by 2^n to avoid rational operations.
 const D=2**n,m=x.map(z=>z*D/2);
 const q=x.map((_,j)=>x.slice(j+1).reduce((s,z,d)=>s+z*2**(n-d-1),0));
 assert(q.every(z=>z<=2*D));
 assert(q.reduce((a,b)=>a+b,0)<=2*m.reduce((a,b)=>a+b,0));
 assert(q.every(z=>z*z<=2*D*z));variance++;
});
assert(51200*16<1000000);
console.log("PASS",{envelope,edges,products,moments,variance});

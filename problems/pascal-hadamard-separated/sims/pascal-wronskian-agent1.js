"use strict";
// Node.js, no packages. Exact coefficient certificates, not a point sample.
function requireTrue(c, msg) { if (!c) throw Error(msg); }
function binomialRows(k) {
  return Array.from({length:k},(_,i)=>{
    let a=[1n]; for(let j=1;j<=i;j++) a.push(a[j-1]*BigInt(i-j+1)/BigInt(j)); return a;
  });
}
function packed(k) {
  const n=k-1,K=n*(n+1)/2,C=BigInt(n)*BigInt(k+1)**BigInt(k-1);
  let bound=C**BigInt(K); for(let i=2;i<=n;i++)bound*=BigInt(i);
  const bits=BigInt(bound.toString(2).length+2),base=1n<<bits,mask=base-1n,
        X=1n<<(bits*BigInt(K+1)),r=1n+base;
  const xs=Array.from({length:n},(_,j)=>X+BigInt(k-j));
  const us=xs.map((_,j)=>xs.reduce((a,b,h)=>h===j?a:a*b,1n));
  const choose=binomialRows(k);
  let f=[1n];for(let h=1;h<k;h++)f.push(f[h-1]*(r-BigInt(h-1)));
  let B=Array(k).fill(0n); B[0]=1n; let cols=[];
  for(let u of us){
    let a=f.map((p,h)=>p*u**BigInt(h));
    B=B.map((_,i)=>choose[i].reduce((s,c,h)=>s+c*B[i-h]*a[h],0n));
    cols.push(B.slice(1));
  }
  let dp=[1n];
  for(let m=1;m<(1<<n);m++){
    let pc=0;for(let x=m;x;x&=x-1)pc++;
    let s=0n,sg=1n;
    for(let j=n-1;j>=0;j--)if(m>>j&1){s+=sg*dp[m^(1<<j)]*cols[j][pc-1];sg=-sg;}
    dp[m]=s;
  }
  let d=dp.at(-1),count=0,neg=0,min=null,constant=d&mask;
  if(constant>=base/2n)constant-=base;
  for(let i=0;i<=(k-2)*K;i++)for(let j=0;j<=K;j++){
    let v=d&mask;if(v>=base/2n)v-=base;d=(d-v)>>bits;
    if(v!==0n){count++;if(min===null||v<min)min=v;if(v<0n)neg++;}
  }
  requireTrue(d===0n,"degree bound");
  requireTrue(constant>0n,"constant sign");
  requireTrue(neg===0,"negative coefficient");
  return {count,min:String(min),bits:String(bits)};
}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
function det(A){
  let n=A.length,s=1n,p=1n;
  for(let k=0;k<n-1;k++){
    if(A[k][k]===0n){let t=k+1;while(t<n&&A[t][k]===0n)t++;if(t===n)return 0n;[A[k],A[t]]=[A[t],A[k]];s=-s;}
    let q=A[k][k];
    for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){
      let z=A[i][j]*q-A[i][k]*A[k][j];requireTrue(z%p===0n,"Bareiss division"); A[i][j]=z/p;
    }
    for(let i=k+1;i<n;i++)A[i][k]=0n;p=q;
  }
  return s*A[n-1][n-1];
}
function rationalWronskian(k,x,p,q) {
  let D=1n;for(let t=x-k+2;t<=x;t++){let d=BigInt(t);D=D*d/gcd(D,d);}
  let B=Array(k).fill(0n);B[0]=1n;let A=[B],C=binomialRows(k);
  let f=[1n];for(let h=1;h<k;h++)f.push(f[h-1]*BigInt(p-q*(h-1)));
  for(let j=1;j<k;j++){
    let v=D/BigInt(x-j+1),a=f.map((u,h)=>u*v**BigInt(h));
    B=B.map((_,i)=>C[i].reduce((s,c,h)=>s+c*B[i-h]*a[h],0n));A.push(B);
  }
  return {D,d:det(A)}; // transpose of the row-scaled derivative matrix
}
const expected=[
  [2,2,"1"],[3,16,"2"],[4,91,"12"],[5,341,"288"],
  [6,976,"34560"],[7,2332,"24883200"],[8,4901,"125411328000"],[9,9361,"5056584744960000"]
];
let count=0;
for(const [k,c,m] of expected){
  let a=packed(k);requireTrue(a.count===c&&a.min===m,"census mismatch");
  count+=a.count;console.log(k,a);
}
requireTrue(count===18020,"total count");
let {D,d}=rationalWronskian(20,20,3,2);
requireTrue(D===232792560n&&d<0n&&String(-d).length===1615&&d%1000000007n===-459707458n,"negative witness");
console.log("PASS",count,"positive nonzero coefficients; order-20 Wronskian negative");

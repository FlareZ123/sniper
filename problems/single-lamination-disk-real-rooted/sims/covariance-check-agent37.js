// Agent 37, exact covariance/bridge principal-minor verification.
// Run: node covariance-check-agent37.js
function checkCovariances() {
  let rng = 1729;
  const rand = () => { rng = (Math.imul(1664525,rng)+1013904223)>>>0; return BigInt(1+(rng%13)); };
  function det(mat) {
    const n=mat.length;if(n===0)return 1n;
    const a=mat.map(r=>r.slice());let prev=1n;
    for(let k=0;k<n-1;k++){
      const pivot=a[k][k];if(pivot<=0n)throw Error("nonpositive pivot");
      for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){
        const num=a[i][j]*pivot-a[i][k]*a[k][j];
        if(num%prev!==0n)throw Error("nonexact division");
        a[i][j]=num/prev;
      }
      for(let i=k+1;i<n;i++)a[i][k]=0n;
      prev=pivot;
    }
    return a[n-1][n-1];
  }
  let cases=0,coeffs=0;
  for(let trial=0;trial<120;trial++){
    const n=1+trial%9,b0=rand(),a0=rand();
    const alpha=Array.from({length:n},rand),beta=Array.from({length:n},rand);
    // A, B are coefficient vectors indexed by subsets.
    let A=[a0],B=[b0],t=[a0];
    for(let j=0;j<n;j++){
      const len=1<<j;
      B=B.concat(A.map(x=>x*beta[j]));
      A=A.concat(Array(len).fill(0n)).map((x,i)=>x+alpha[j]*B[i]);
      t.push(t[j]+b0*alpha[j]);
      const T=t[j+1];
      for(let s=0;s<(1<<(j+1));s++){
        const ids=Array.from({length:j+1},(_,i)=>i).filter(i=>(s>>i)&1);
        const m=ids.length;
        const prod=ids.reduce((p,i)=>p*beta[i],1n);
        const K=ids.map(i=>ids.map(k=>t[Math.min(i,k)]));
        // t_i=b0*S_i; unweighted bridge covariance numerator is T*K-t_i*t_j.
        const H=ids.map(i=>ids.map(k=>T*t[Math.min(i,k)]-t[i]*t[k]));
        if(B[s]*b0**BigInt(m)!==b0*prod*det(K))throw Error("B determinant mismatch");
        if(A[s]*(b0*T)**BigInt(m)!==T*prod*det(H))throw Error("A determinant mismatch");
        if(A[s]<=0n||B[s]<=0n)throw Error("missing positive coefficient");
        coeffs+=2;
      }
      cases++;
    }
  }
  // Extremal staircase: B_d(q)=sum binom(d+k,2k) q^k.
  function binom(n,k){let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return r;}
  let A=[1n],B=[1n];
  for(let d=1;d<=100;d++){
    const a=A.concat(0n); const b=B.concat(0n);
    B=b.map((x,k)=>x+(k?a[k-1]:0n));
    A=a.map((x,k)=>x+B[k]);
    for(let k=0;k<=d;k++)if(B[k]!==binom(d+k,2*k))throw Error("staircase mismatch");
  }
  return {cases,coefficients:coeffs,staircases:100};
}
console.log(checkCovariances());

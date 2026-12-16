// Constructive rational covariance certificate for a new exterior triple.
// Run with Node.js. Uses BigInt only; no numerical eigenvalue computation.
// The example is c(4)=-2/5, c(6)=1/2, c(9)=2/5, all other c(n>1)=0.
// It is distinct from the separate 8- and 12-variable certificates.

"use strict";
function assert(ok, message) { if (!ok) throw new Error(message); }

function quadraticNormSquared(A,B,C) {
  const S=A+C, D=A-C, ac=A*C;
  const abs=x=>x<0n?-x:x;
  if (ac<0n && abs(B*S)<=-4n*ac) {
    const den=-4n*ac;
    return {num:(D*D+B*B)*den+B*B*S*S,den};
  }
  return {num:(abs(S)+abs(B))**2n,den:1n};
}

// Positive leading principal determinants certify positive definiteness.
// Fraction-free symmetric Bareiss elimination keeps every operation integral.
function certifyPositiveDefinite(matrix) {
  const a=matrix.map(row=>row.slice());
  let previous=1n;
  const pivots=[];
  for(let k=0;k<a.length;k++){
    const pivot=a[k][k];
    assert(pivot>0n,"Nonpositive leading principal determinant at "+k);
    pivots.push(pivot);
    if(k+1===a.length)break;
    for(let i=k+1;i<a.length;i++){
      for(let j=i;j<a.length;j++){
        const numerator=pivot*a[i][j]-a[i][k]*a[k][j];
        assert(numerator%previous===0n,"Bareiss division was not exact");
        const value=numerator/previous;
        a[i][j]=value;a[j][i]=value;
      }
    }
    for(let i=k+1;i<a.length;i++){a[i][k]=0n;a[k][i]=0n;}
    previous=pivot;
  }
  return pivots;
}

function buildCertificate(data) {
  const [a,b,c]=data.values;
  const den=data.denominator;
  const [A,B,C]=data.polynomial;
  const r=data.radiusNumerator,s=data.radiusDenominator;
  assert(den>0n && r>0n && s>0n,"Denominators and radius must be positive");
  const norm=quadraticNormSquared(A,B,C);
  assert(r*r*norm.den>s*s*norm.num,"Radius does not exceed polynomial norm");
  const L=a*A+b*B+c*C;
  assert(2n*s*L>r*den,"Polynomial does not strictly separate this triple");

  let N=3;
  function counts(n){
    const t=BigInt(n);
    return (a*A+c*C)*t*(t-2n)+b*B*(t-1n)**2n;
  }
  while(2n*s*counts(N)<=r*den*BigInt(N)**2n)N++;
  const dimension=N*N,K=N-1,scale=r**BigInt(K);
  const index=(i,j)=>i*N+j;
  const Q=Array.from({length:dimension},()=>Array(dimension).fill(0n));
  for(let i=0;i<dimension;i++)Q[i][i]=scale;

  const coefficients=[s*C,s*B,s*A];
  let power=[1n];
  for(let k=1;k<=K;k++){
    const next=Array(power.length+2).fill(0n);
    for(let i=0;i<power.length;i++)
      for(let j=0;j<3;j++)next[i+j]+=power[i]*coefficients[j];
    power=next;
    const factor=(k%2?-1n:1n)*r**BigInt(K-k);
    for(let e=0;e<power.length;e++){
      const f=2*k-e;
      if(e>=N || f>=N)continue;
      for(let i=0;i+e<N;i++)for(let j=0;j+f<N;j++){
        const row=index(i,j),col=index(i+e,j+f);
        const value=factor*power[e];
        Q[row][col]+=value;Q[col][row]+=value;
      }
    }
  }

  // M=s P(S_2,S_3), so T=M/r. Store its columns sparsely.
  const Mcols=Array.from({length:dimension},()=>[]);
  for(let e=0;e<3;e++){
    const f=2-e,value=coefficients[e];
    for(let i=0;i+e<N;i++)for(let j=0;j+f<N;j++)
      Mcols[index(i+e,j+f)].push([index(i,j),value]);
  }
  const Bcols=Mcols.map((column,j)=>[[j,r],...column]);
  const G=Array.from({length:dimension},()=>Array(dimension).fill(0n));
  for(let i=0;i<dimension;i++)for(let j=0;j<dimension;j++){
    let value=i===j?r*r:0n;
    for(const [k,x] of Mcols[i])for(const [l,y] of Mcols[j])
      if(k===l)value-=x*y;
    G[i][j]=value;
  }
  const pivots=certifyPositiveDefinite(G);

  // Exact congruence: (rI+M)^T Q (rI+M)=scale*(r^2 I-M^T M).
  for(let i=0;i<dimension;i++)for(let j=0;j<dimension;j++){
    let value=0n;
    for(const [k,x] of Bcols[i])for(const [l,y] of Bcols[j])
      value+=x*Q[k][l]*y;
    assert(value===scale*G[i][j],"Congruence identity failed");
  }

  let trace=0n,incomparablePairs=0;
  for(let i=0;i<dimension;i++)for(let j=0;j<dimension;j++){
    const di=Math.floor(j/N)-Math.floor(i/N);
    const dj=j%N-i%N;
    if(di*dj<0){
      assert(Q[i][j]===0n,"Unspecified covariance did not cancel");
      incomparablePairs++;
      continue;
    }
    const e=Math.abs(di),f=Math.abs(dj);
    const cov=e===0&&f===0?den:e===2&&f===0?a:e===1&&f===1?b:e===0&&f===2?c:0n;
    trace+=cov*Q[i][j];
  }
  const expected=den*BigInt(N)**2n*scale-2n*s*counts(N)*r**BigInt(K-1);
  assert(trace===expected,"Prescribed trace identity failed");
  assert(trace<0n,"Certificate does not contradict covariance positivity");
  return {N,dimension,scale,trace,pivots,incomparablePairs,Q};
}

const data={
  values:[-4n,5n,4n],denominator:10n,
  polynomial:[-2n,5n,2n],
  radiusNumerator:45n,radiusDenominator:7n
};
const certificate=buildCertificate(data);
assert(certificate.N===9,"Unexpected box size");
assert(certificate.trace===-62n*45n**7n,"Unexpected trace");
console.log(JSON.stringify({
  triple:["-2/5","1/2","2/5"],
  polynomial:"-2 z_2^2 + 5 z_2 z_3 + 2 z_3^2",
  radius:"45/7",
  boxSide:certificate.N,
  variables:certificate.dimension,
  variableIndices:"2^i 3^j, 0 <= i,j < 9",
  integerDualScale:certificate.scale.toString(),
  prescribedTraceTimes10:certificate.trace.toString(),
  normalizedDualTrace:"-31/225",
  incomparableOrderedPairsCancelled:certificate.incomparablePairs,
  positiveLeadingPrincipalDeterminants:certificate.pivots.length,
  largestDeterminantDecimalDigits:certificate.pivots.at(-1).toString().length
},null,2));

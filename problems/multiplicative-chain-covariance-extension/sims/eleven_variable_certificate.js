// Exact eleven-variable obstruction for c(4)=c(6)=1/2.
// Run: node eleven_variable_certificate.js
"use strict";
const indices=[3n,18n,72n,108n,432n,648n,2592n,3888n,15552n,93312n,559872n];
const A=[-185n,370n,-240n,-315n,500n,0n,-448n,192n,192n,-128n,64n];
const B=[-80n,160n,180n,-420n,0n,500n,-336n,-256n,444n,-296n,148n];
let twiceA=0n,twiceB=0n;
const unknown=[];
for(let i=0;i<indices.length;i++)for(let j=0;j<indices.length;j++){
  const lo=indices[i]<indices[j]?indices[i]:indices[j];
  const hi=indices[i]<indices[j]?indices[j]:indices[i];
  if(hi%lo!==0n){
    if(i<j){
      const coefficient=2n*(A[i]*A[j]+B[i]*B[j]);
      if(coefficient!==0n)throw new Error("Uncancelled covariance at "+i+","+j);
      unknown.push([i,j]);
    }
  }else{
    const ratio=hi/lo;
    const twiceCov=ratio===1n?2n:ratio===4n||ratio===6n?1n:0n;
    twiceA+=twiceCov*A[i]*A[j];
    twiceB+=twiceCov*B[i]*B[j];
  }
}
if(twiceA!==31284n || twiceB!==-38784n || twiceA+twiceB!==-7500n)
  throw new Error("Wrong variance certificate");
console.log(JSON.stringify({
  indices:indices.map(String),
  firstCoefficients:A.map(String),
  secondCoefficients:B.map(String),
  twiceConstantVariances:[String(twiceA),String(twiceB)],
  sumVariances:String((twiceA+twiceB)/2n),
  unspecifiedCovariancesCancelled:unknown
},null,2));

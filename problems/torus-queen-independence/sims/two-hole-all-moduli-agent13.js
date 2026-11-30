// Exact finite sanity checks, not a substitute for the symbolic proof.
// Run: node two-hole-all-moduli-agent13.js
"use strict";
const counts={axis:0,rect:0,face:0};
function eq(x,y,n){
  const m=z=>((z%n)+n)%n;
  return x.map(m).sort((a,b)=>a-b).join(",")===y.map(m).sort((a,b)=>a-b).join(",");
}
function check(ok,msg){if(!ok)throw Error(msg);}
for(let n=2;n<=30;n++){
 for(let a=1;a<n;a++)for(let b=1;b<n;b++)for(let c=1;c<n;c++){
   const diag=(a,b,c,s)=>{
     const x=[-b,a],y=[0,b-s*c],z=[0,a-s*c];
     return eq([x[0]+y[0],x[1]+y[1]],z,n)||eq([x[0]+y[1],x[1]+y[0]],z,n);
   };
   const checks=[diag(a,b,c,1),diag(a,b,c,-1),diag(-a,c,b,1),diag(-a,c,b,-1),diag(-b,c,a,1),diag(-b,c,a,-1)];
   check(!checks.every(Boolean),"axis counterexample "+[n,a,b,c]);
   counts.axis++;
 }
 for(let a=0;a<n;a++)for(let b=0;b<n;b++)for(let s of [1,-1,2,-2]){
   check(eq([0,a+s*b],[a,s*b],n)===(a===0||(s*b)%n===0),"rect");
   counts.rect++;
 }
 for(let a=0;a<n;a++)for(let b=0;b<n;b++)for(let c=0;c<n;c++){
   const A=((a-b)%n+n)%n;
   if(A===0||c===0||2*c%n!==0)continue;
   const fKnown=b===0||2*b%n!==0,gKnown=a===0||2*a%n!==0;
   check(fKnown||gKnown,"face partner");
   check(!eq([0,A-c],[A,-c],n)&&!eq([0,A+c],[A,c],n),"face compare");
   counts.face++;
 }
}
console.log(counts);
// Expected { axis: 189225, rect: 37816, face: 4720 }.

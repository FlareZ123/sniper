#!/usr/bin/env node
"use strict";
function trim(a){while(a.length>1&&a[a.length-1]===0n)a.pop();return a}
function add(a,b){const c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);return trim(c)}
function sub(a,b){return add(a,b.map(v=>-v))}
function mul(a,b){const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}
function choose(n,k){if(k<0||k>n)return 0n;let c=1n;for(let i=1;i<=k;i++)c=c*BigInt(n+1-i)/BigInt(i);return c}
function equal(a,b){return JSON.stringify(trim([...a]).map(String))===JSON.stringify(trim([...b]).map(String))}
function assert(v,msg){if(!v)throw new Error(msg)}
function balanced(r){const s=r+2,q=Math.floor(s/3),j=s%3;return [0,1,2].map(i=>q+(i<j?1:0))}
function comparator(r){const abc=balanced(r);let E=[1n],O=[1n];for(const n of abc){const e=Array(n+1).fill(0n),o=Array(n+1).fill(0n);for(let j=0;j<=n;j++)(j%2?o:e)[j]=choose(n,j);E=mul(E,trim(e));O=mul(O,trim(o));}return add(E,O)}
function quotientExact(a,b){let rem=[...a],q=Array(Math.max(1,a.length-b.length+1)).fill(0n);for(let i=a.length-b.length;i>=0;i--){const lead=rem[i+b.length-1],den=b[b.length-1];assert(lead%den===0n,"noninteger quotient");q[i]=lead/den;for(let j=0;j<b.length;j++)rem[i+j]-=q[i]*b[j];}assert(rem.every(v=>v===0n),"nonzero division remainder");return trim(q)}
const Q=comparator(6);
const B=[1n,0n,1n,10n,11n,4n,3n,2n],A=[1n,0n,0n,12n,14n,0n,0n,4n,1n];
const certificates=[];
for(const P of[B,A]){
 const R=quotientExact(sub(P.map(x=>2n*x),Q),[1n,-2n,1n]);
 const c=R.map((_,k)=>R.slice(0,k+1).reduce((s,z,j)=>s+z*choose(R.length-1-j,k-j),0n));
 assert(c.every(x=>x>=0n)&&c[0]>0n,"nonspanning mass-one certificate");
 certificates.push(c.map(String));
}
assert(JSON.stringify(certificates)===JSON.stringify([["1","7","16","12","0","0"],["1","8","21","20","8","16","16"]]),"certificate values");
for(let M=2n;M<=11n;M++){
 assert(-M*M+13n*M-16n===6n+(M-2n)*(11n-M),"mass polynomial identity");
 assert((M-2n)*(11n-M)>=0n,"mass interval lower bound");
}
assert(32n*9n-88n===200n,"uniform margin numerator");
assert(7n*3n===(7n-4n)*7n,"exponential majorant");
console.log(JSON.stringify({nonspanningMassOneCertificates:certificates,massAtLeastTwoMargin:"200/63",interval:"exp(-1/7)<=x<1",status:"PASS"}));


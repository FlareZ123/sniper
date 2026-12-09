// Exact arithmetic certificate for one-triple high-list strip (Node.js).
const assert=require("node:assert/strict");
function bin(n,r){if(r<0||r>n)return 0n;let p=1n;for(let i=1;i<=r;i++)p=p*BigInt(n-i+1)/BigInt(i);return p}
function c(m,b){return bin(m-1,b)+3n*bin(m-1,b-1)+bin(m-1,b-2)}
function P(m,s){let t=0n;for(let b=0;b<=m+1;b++){const q=m+b;if(q>s)break;let f=1n;for(let i=0;i<q;i++)f*=BigInt(s-i);t+=c(m,b)*f}return t}
function gcd(a,b){return b?gcd(b,a%b):a}
function frac(a,b){const g=gcd(a,b);return (a/g)+"/"+(b/g)}
let linear=0,enhanced=0,exceptions=[];
for(let m=2;m<=11;m++)for(let k=Math.max(m+3,2*m-2);k<=2*m+2;k++){
 const X=P(m,k-1),Y=P(m,k-2),h=BigInt(k-2),n=BigInt(2*m+1),km=BigInt(k-1);
 assert(Y>0n);
 if(h*X<=(h+n*BigInt(k))*Y){linear++;continue}
 exceptions.push([m,k]);
 const D=2n*h**BigInt(m+1),A=(h+1n)**BigInt(m)*(2n*h+1n),B=(h+2n)**BigInt(m)*(2n*h+2n);
 const T=2n*km*A+B-2n*km*D,S=2n*km*(h+1n)**BigInt(m)+2n*(h+2n)**BigInt(m),Sd=D/2n;
 const L=2n*X*h+4n*km*km*Y,Ld=Y*km*h;
 assert(X*D<=Y*T);assert(S*Ld<=L*Sd);enhanced++;
 console.log({m,k,R:frac(X,Y),T:frac(T,D),S:frac(S,Sd),twoL:frac(L,Ld)});
}
assert.deepEqual(exceptions,[[4,7],[5,8],[6,10]]);
assert.deepEqual(Array.from({length:7},(_,i)=>Number(c(12,i))),[1,14,89,341,880,1617,2178]);
for(let r=0;r<=4;r++)assert(c(12,r+2)>=2n*c(12,r));
console.log({linear,enhanced,induction:5,status:"PASS"});

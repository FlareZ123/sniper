// Exact all-grid central-boundary certificate; Node.js 20+.
function check(){
const A=(x,msg)=>{if(!x)throw Error(msg)};
function row(n){let a=[1n];for(let i=1;i<=n;i++)a.push(a[i-1]*BigInt(n-i+1)/BigInt(i));return a}
function poly(d,h){let e=[1n], b=row(d), sums=Array(d+1).fill(0n);
 for(let c=-h;c<d-h;c++){e.push(0n);for(let i=e.length-1;i>0;i--)e[i]+=BigInt(c)*e[i-1]}
 for(let j=0;j<h;j++){let p=1n,w=(j%2?-1n:1n)*b[j],a=BigInt(h-j);for(let i=d;i>=0;i--){sums[i]+=w*p;p*=a}}
 return e.map((v,i)=>v*sums[i])
}
function fact(d){let f=1n;for(let i=2;i<=d;i++)f*=BigInt(i);return f}
let cases=0,coeffs=0, brute=0;
for(let d=4;d<=256;d++){let c=d%2?3:2,h=(d-c)/2;
 const P=poly(d,h), bin=row(d), den=2n**BigInt(d);
 let D=P.map(x=>-den*x);D[0]+=fact(d)*bin.slice(0,h).reduce((a,b)=>a+b,0n);
 let Q=[];for(let x of D)Q.push(x+2n*(Q.at(-1)||0n));A(Q.pop()===0n,"factor "+d);
 while(Q.length>1&&Q.at(-1)===0n)Q.pop();
 const K=Q.length-1, r=Array.from({length:K+1},(_,i)=>row(i)), scaled=Q.map((x,i)=>x*3n**BigInt(K-i));
 for(let k=0;k<=K;k++){let s=0n;for(let i=0;i<=k;i++)s+=scaled[i]*r[K-i][k-i];A(s>0n,`Bernstein ${d},${k}`);coeffs++}
 cases++;
 // independent digit convolution confirms polynomial normalization
 if(d<=20)for(let t=2;t<=12;t++){
 let a=[1n];for(let i=0;i<d;i++){let b=Array(a.length+t-1).fill(0n);for(let j=0;j<a.length;j++)for(let k=0;k<t;k++)b[j+k]+=a[j];a=b}
 let count=a.slice(0,h*(t-1)).reduce((x,y)=>x+y,0n), ev=0n;
 for(let i=0;i<=d;i++)ev+=P[i]*BigInt(t)**BigInt(d-i);
 A(ev===fact(d)*count,`literal ${d},${t}`);brute++;
 }
}
// (5 sqrt(3/8) (1-5/256))^2>9; (7 sqrt(3/8) (1-25/512))^2>16
A(75n*251n**2n>72n*256n**2n,"even cutoff");
A(147n*487n**2n>128n*512n**2n,"odd cutoff");
return {cases,coeffs,brute,scalar:2};
}
console.log(JSON.stringify(check()));

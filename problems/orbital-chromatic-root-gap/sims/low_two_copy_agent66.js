// Agent66: exact rational sign brackets for the two-copy even involution construction.
// Modular gcd of monic reduced chromatic polynomials certifies no common zero except 0,1.
// Run node low_two_copy_agent66.js
function lowOrbitalCheck(){
 const q=65521;function mod(x){return (x%q+q)%q}function inv(x){let a=x,b=q,u=1,v=0;while(b){let k=Math.floor(a/b);[a,b]=[b,a-k*b];[u,v]=[v,u-k*v]}if(a!==1)throw Error("inverse");return mod(u)}function trim(a){while(a.length&&a.at(-1)===0)a.pop();return a}function mul(a,b){if(!a.length||!b.length)return [];let c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return trim(c)}function pow(a,n){let c=[1];while(n){if(n%2)c=mul(c,a);n=Math.floor(n/2);if(n)a=mul(a,a)}return c}function add(a,b,z){let c=Array(Math.max(a.length,b.length)).fill(0);for(let i=0;i<c.length;i++)c[i]=mod((a[i]||0)+z*(b[i]||0));return trim(c)}function rem(a,b){a=a.slice();if(!b.length)throw Error("zero divisor");let z=inv(b.at(-1));while(a.length>=b.length){let k=a.length-b.length,w=mod(a.at(-1)*z);for(let j=0;j<b.length;j++)a[k+j]=mod(a[k+j]-w*b[j]);trim(a)}return a}function gcd(a,b){while(b.length){[a,b]=[b,rem(a,b)]}return a}
 function stir(k){let s=Array(k+1).fill(0n);s[0]=1n;for(let i=1;i<=k;i++){let t=Array(k+1).fill(0n);for(let j=1;j<=i;j++)t[j]=s[j-1]+BigInt(j)*s[j];s=t}return s}
 function F(k,n){let s=stir(k),p=[1],f=[];for(let j=1;j<=k;j++){p=mul(p,[mod(1-j),1]);f=add(f,mul(p,pow([mod(-j),1],n)),Number(s[j]%BigInt(q)))}return f}
 function reduced(k,n){let f=F(k,n);if(f[0])throw Error("not divisible x");let a=f.slice(1);let b=Array(a.length-1);b[b.length-1]=a.at(-1);for(let j=b.length-2;j>=0;j--)b[j]=mod(a[j+1]+b[j+1]);if(mod(a[0]+b[0]))throw Error("not divisible x-1");return b}
 function fnum(k,n,p,d){let s=stir(k),fall=1n,z=0n;for(let j=1;j<=k;j++){fall*=p-BigInt(j-1)*d;z+=s[j]*fall*(p-BigInt(j)*d)**BigInt(n)*d**BigInt(k-j)}return z}
 function signs(m,n,k,p,d){p=BigInt(p);d=BigInt(d);let f=fnum(m,n,p,d),g=fnum(m-1,n,p,d),y=p-d;let a=y*g,b=f-d*g;let f1=(y*y-y*d+d*d)**BigInt(k),den=p*y*d**BigInt(m+n-1+2*k);
 let A=y*b*f1,B=(d*a+(p-2n*d)*b)*f1;let O=d*A*A+y*B*B+den*(d*A+y*B);return O>0n?1:O<0n?-1:0}
 const cases=[[1009,1011,1000],[109,111,100],[119,121,100],[149,151,100],[179,181,100],[1989,1991,1000]];
 let out=[];
 for(let [lo,hi,d] of cases){
  let t=(lo+hi)/(2*d),y=t-1,z=2-t,f=y*y-y+1,m=5;
  let r=Math.log(m-t)/-Math.log(f);while(Math.abs(-1/(m-t)+r*(2*y-1)/f)<0.12){m++;r=Math.log(m-t)/-Math.log(f);if(m>100)throw Error("m")}
  let C=0;for(let i=2;i<m;i++)C+=Math.log(i-t);let beta=y/(y+z*z);
  let found=false;
  for(let n=(m%2===0?21:20);n<=600;n+=2){
    let k=Math.round((n*Math.log(m-t)+C-Math.log(beta))/-Math.log(f));if(k<=0)continue;
    let s0=signs(m,n,k,lo,d),s1=signs(m,n,k,hi,d);
    if(s0*s1!==-1)continue;
    let g=gcd(reduced(m,n),reduced(m-1,n));if(g.length!==1)continue;
    out.push({lo:`${lo}/${d}`,hi:`${hi}/${d}`,m,n,k,order:2*(m+n+2*k-1)+2,signs:[s0,s1],modular_gcd_degree:0});found=true;break
  }
  if(!found)throw Error("no bracket "+t)
 }
 return {modulus:q,brackets:out};
}
console.log(JSON.stringify(lowOrbitalCheck(),null,2));

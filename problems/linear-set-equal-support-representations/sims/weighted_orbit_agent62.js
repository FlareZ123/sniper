'use strict';
// Exact diagnostics for separating weights and all subfield fixed counts.
// Node.js, no packages. Field elements use base-p polynomial encoding.
const assert = require('node:assert/strict');
function field(p,n) {
  const size=p**n;
  if (!Number.isSafeInteger(size) || size>1000000) throw Error('diagnostic field too large');
  const mod=x=>((x%p)+p)%p;
  const digits=(x,len=n)=>Array.from({length:len},()=>{const a=x%p;x=Math.floor(x/p);return a;});
  const enc=a=>a.reduceRight((s,c)=>s*p+c,0);
  const add=(x,y)=>enc(digits(x).map((a,i)=>mod(a+digits(y)[i])));
  const trim=a=>{while(a.length&&a.at(-1)===0)a.pop();return a;};
  const rem=(x,y)=>{x=trim(x.slice());while(x.length>=y.length&&x.length){const d=x.length-y.length;let c=0;while(mod(c*y.at(-1))!==x.at(-1))c++;for(let j=0;j<y.length;j++)x[j+d]=mod(x[j+d]-c*y[j]);trim(x);}return x;};
  const gcd=(x,y)=>{x=trim(x.slice());y=trim(y.slice());while(y.length){const z=rem(x,y);x=y;y=z;}return x;};
  let f;
  const mul=(x,y)=>{let a=digits(x),b=digits(y),c=Array(2*n-1).fill(0);for(let i=0;i<n;i++)for(let j=0;j<n;j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);for(let i=2*n-2;i>=n;i--){const z=c[i];if(z)for(let j=0;j<n;j++)c[i-n+j]=mod(c[i-n+j]-z*f[j]);}return enc(c.slice(0,n));};
  const pow=(x,k)=>{let y=1;while(k){if(k%2)y=mul(y,x);k=Math.floor(k/2);if(k)x=mul(x,x);}return y;};
  if(n===1)f=[0,1];else for(let c=1;c<size;c++){if(c%p===0)continue;f=[...digits(c),1];let x=p,ok=true;for(let i=1;i<=Math.floor(n/2);i++){x=pow(x,p);const d=digits(x);d[1]=mod(d[1]-1);if(gcd(f,d).length!==1){ok=false;break;}}if(ok)break;f=undefined;}
  assert(f,'irreducible modulus');
  const trace=(x,a,b)=>{let s=0;for(let i=0;i<b;i++){s=add(s,x);x=pow(x,p**a);}return s;};
  const inv=x=>{assert(x);return pow(x,size-2);};
  return {size,add,mul,pow,inv,trace};
}
const cache=new Map();
function count(p,a,b) {
  const key=[p,a,b].join(',');if(b===1)return 0n;if(cache.has(key))return cache.get(key);
  const F=field(p,a),Q=BigInt(F.size),zero=()=>Array(p).fill(0n);
  const scale=(x,k)=>x.map(v=>v*k), add=(x,y)=>x.map((v,i)=>v+y[i]);
  const mul=(x,y)=>{let z=zero();for(let i=0;i<p;i++)for(let j=0;j<p;j++)z[(i+j)%p]+=x[i]*y[j];return z;};
  let total=zero();const inverses=Array.from({length:F.size},(_,x)=>x?F.inv(x):0);
  for(let c=1;c<F.size;c++){
    const k=zero();for(let x=1;x<F.size;x++){const t=F.trace(F.add(x,F.mul(c,inverses[x])),1,a);assert(t<p);k[t]++;}
    let x=zero(),y=k;x[0]=-2n;
    for(let j=2;j<=b;j++)[x,y]=[y,add(scale(mul(k,y),-1n),scale(x,-Q))];
    total=add(total,y);
  }
  assert(total.slice(1).every(v=>v===total[1]),'integer cyclotomic reduction');
  const value=total[0]-total[1];const numerator=Q-1n+value;assert.equal(numerator%(Q*Q),0n);
  const answer=Q**BigInt(b-2)-numerator/(Q*Q);
  cache.set(key,answer);return answer;
}
const gcd=(a,b)=>b?gcd(b,a%b):a;
const divs=n=>Array.from({length:n},(_,i)=>i+1).filter(d=>n%d===0);
function fixed(p,a,b,e) {const g=gcd(a,e),k=e/g;assert.equal(b%k,0);return (b/k)%p===0?0n:count(p,g,k);}
function direct(p,a,b){const F=field(p,a*b),weights=new Set();for(let v=1;v<F.size;v++)if(F.trace(v,a,b)===0&&F.trace(F.inv(v),a,b)!==0)weights.add(F.pow(v,p**a-1));return {F,weights};}
function verify(p,a,b){const {F,weights}=direct(p,a,b);assert.equal(count(p,a,b),BigInt(weights.size));let hist=[];const exact=new Map();for(const e of divs(a*b)){const f=BigInt([...weights].filter(u=>F.pow(u,p**e)===u).length);assert.equal(f,fixed(p,a,b,e));const N=f-divs(e).filter(d=>d!==e).reduce((s,d)=>s+exact.get(d),0n);assert(N>=0n&&N%BigInt(e)===0n);exact.set(e,N);if(N)hist.push(e+':'+N/BigInt(e));}return p+' '+a+' '+b+' | '+weights.size+' | '+hist.join(',');}
if(require.main===module){const cases=[[2,1,1],[2,1,3],[2,1,5],[2,1,7],[2,1,9],[2,2,3],[2,2,5],[2,2,7],[2,3,3],[2,3,5],[2,4,3],[3,1,3],[3,1,5],[3,1,9],[3,2,3],[3,2,5],[5,1,3],[5,1,5],[7,1,3]];for(const c of cases)console.log(verify(...c));console.log('PASS',cases.length,'fields');}
module.exports={count,fixed,verify};

'use strict';
// Exact graph-equation rank diagnostic, independent of residue derivation.
const assert=require('node:assert/strict');
const gcd=(a,b)=>b?gcd(b,a%b):a;
function field(p,n){
  const size=p**n;assert(Number.isSafeInteger(size));const mod=x=>((x%p)+p)%p;
  const digits=(x,len=n)=>{let a=Array(len);for(let i=0;i<len;i++){a[i]=x%p;x=Math.floor(x/p);}return a;};
  const enc=a=>a.reduceRight((s,c)=>s*p+c,0), basis=Array.from({length:n},(_,i)=>p**i);
  const add=(x,y)=>{const a=digits(x),b=digits(y);return enc(a.map((v,i)=>mod(v+b[i])));};
  const neg=x=>enc(digits(x).map(v=>mod(-v)));
  const trim=a=>{while(a.length&&a.at(-1)===0)a.pop();return a;};
  const rem=(x,y)=>{x=trim(x.slice());while(x.length>=y.length&&x.length){const d=x.length-y.length;let c=0;while(mod(c*y.at(-1))!==x.at(-1))c++;for(let j=0;j<y.length;j++)x[j+d]=mod(x[j+d]-c*y[j]);trim(x);}return x;};
  const pgcd=(x,y)=>{x=trim(x.slice());y=trim(y.slice());while(y.length){const z=rem(x,y);x=y;y=z;}return x;};
  let f;const mul=(x,y)=>{const a=digits(x),b=digits(y),c=Array(2*n-1).fill(0);for(let i=0;i<n;i++)if(a[i])for(let j=0;j<n;j++)if(b[j])c[i+j]=mod(c[i+j]+a[i]*b[j]);for(let i=2*n-2;i>=n;i--){const z=c[i];if(z)for(let j=0;j<n;j++)c[i-n+j]=mod(c[i-n+j]-z*f[j]);}return enc(c.slice(0,n));};
  const pow=(x,k)=>{let y=1;while(k){if(k%2)y=mul(y,x);k=Math.floor(k/2);if(k)x=mul(x,x);}return y;};
  if(n===1)f=[0,1];else for(let c=1;c<size;c++){if(c%p===0)continue;f=[...digits(c),1];let x=p,ok=true;for(let i=1;i<=Math.floor(n/2);i++){x=pow(x,p);const d=digits(x);d[1]=mod(d[1]-1);if(pgcd(f,d).length!==1){ok=false;break;}}if(ok)break;f=undefined;}
  assert(f,'irreducible modulus');
  const inv=x=>{assert(x);return pow(x,size-2);},div=(x,y)=>mul(x,inv(y));
  const trace=(x,Q,b)=>{let s=0;for(let i=0;i<b;i++){s=add(s,x);x=pow(x,Q);}return s;};
  let m=size-1,pr=[];for(let d=2;d*d<=m;d++)if(m%d===0){pr.push(d);while(m%d===0)m/=d;}if(m>1)pr.push(m);
  let gen=1;while(gen<size&&!pr.every(d=>pow(gen,(size-1)/d)!==1))gen++;assert(gen<size);
  return {p,n,size,mod,digits,enc,basis,add,neg,mul,pow,inv,div,trace,gen};
}
function rank(columns,p){const mod=x=>((x%p)+p)%p, piv=new Map();for(const col of columns){const a=col.slice();for(let j=0;j<a.length;j++)if(a[j]){if(piv.has(j)){const u=piv.get(j),c=a[j];for(let k=j;k<a.length;k++)a[k]=mod(a[k]-c*u[k]);}else{let c=1;while(mod(c*a[j])!==1)c++;for(let k=j;k<a.length;k++)a[k]=mod(c*a[k]);piv.set(j,a);break;}}}return piv.size;}
function graph(F,q,Q,b,c,s,eps){
  const images=F.basis.map(x=>F.add(F.mul(c,F.pow(x,eps===1?Q:Q**(b-1))),F.pow(F.trace(x,Q,b),q**s)));
  const matrix=images.map(x=>F.digits(x)); // exact basis columns
  const apply=x=>{let u=F.digits(x),v=Array(F.n).fill(0);for(let i=0;i<F.n;i++)if(u[i])for(let j=0;j<F.n;j++)v[j]=F.mod(v[j]+u[i]*matrix[i][j]);return F.enc(v);};
  return {images,apply};
}
function fullrank(F,src,dst){const columns=[];for(let j=0;j<F.n;j++){const v=F.basis[j],A=[],B=[],G=[],D=[];for(let i=0;i<F.n;i++){const x=F.mul(v,F.basis[i]),y=F.mul(v,src.images[i]);A.push(...F.digits(dst.apply(x)));B.push(...F.digits(dst.apply(y)));G.push(...F.digits(F.neg(x)));D.push(...F.digits(F.neg(y)));}columns.push(A,B,G,D);}return rank(columns,F.p);}
function run(p,f,r,b){const q=p**f,Q=q**r,F=field(p,f*r*b),jg=F.pow(F.gen,(F.size-1)/(Q-1));const J=Array.from({length:Q-1},(_,i)=>F.pow(jg,i));const norm=x=>F.pow(x,(Q-1)/(q-1));let pairs=0,eq=0;
  const normReps=J.slice(0,q-1), steps=Array.from({length:r-1},(_,i)=>i+1).filter(s=>gcd(s,r)===1);
  const signs=[1,-1];for(const c of normReps)for(const d of normReps)for(const w of steps)for(const eta of signs){const s=1,C=norm(c),E=norm(d),src=graph(F,q,Q,b,c,s,1),dst=graph(F,q,Q,b,d,w,eta);let type=0;
    if(w===s&&eta===1&&C===E)type=1;
    if(w===s&&eta===-1&&b%p===0&&E===F.mul(F.pow(F.mod(-1),r),C))type=2;
    if(w===r-s&&eta===-1&&b===3&&p!==3&&F.mul(C,E)===F.pow(3%p,r))type=3;
    assert.equal(4*F.n-fullrank(F,src,dst),type?f:0,JSON.stringify({p,f,r,b,c,d,w,eta,type}));pairs++;
    if(type){let a,z,g,h;if(type===1){a=J.find(x=>F.mul(d,x)===F.mul(c,F.pow(x,q**s)));z=g=0;h=F.pow(a,q**s);}
      if(type===2){z=J.find(x=>F.neg(F.mul(d,x))===F.pow(F.mul(c,x),q**s));a=h=0;g=F.mul(F.mul(c,d),z);}
      if(type===3){let k=J.find(x=>F.mul(F.pow(x,q**s),F.mul(c,d))===F.mul(3%p,x));a=F.neg(F.div(k,d));z=F.div(k,F.mul(c,d));g=F.mul(2%p,k);h=F.div(k,c);}
      assert(F.add(F.mul(a,h),F.neg(F.mul(z,g)))!==0);for(let i=0;i<F.n;i++){const x=F.basis[i],y=src.images[i];assert.equal(dst.apply(F.add(F.mul(a,x),F.mul(z,y))),F.add(F.mul(g,x),F.mul(h,y)));}eq++;
    }
  }return [p,f,r,b,pairs,eq].join(' ');
}
if(require.main===module){let cases=[[2,1,3,3],[2,1,3,4],[2,1,3,5],[2,1,3,6],[2,1,5,3],[3,1,3,3],[3,1,3,4],[3,1,4,3],[3,1,3,6],[5,1,3,3],[5,1,3,4],[2,2,3,3],[2,2,3,4],[2,2,4,3]];for(const c of cases)console.log(run(...c));console.log('PASS',cases.length,'fields');}
module.exports={run};

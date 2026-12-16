// Exact diagnostics for A76 uniform saturated-endpoint omitted-pattern recurrence.
// Runtime Node.js or plain JS. No solver or tests are premises of the theorem.
function binom(n,k){if(k<0)return 0n;if(n>=0&&k>n)return 0n;if(n<0)return(k%2?-1n:1n)*binom(-n+k-1,k);let v=1n;for(let i=1;i<=k;i++)v=v*BigInt(n-i+1)/BigInt(i);return v}
function add(a,b){let c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);return c}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function scale(a,t){return a.map(x=>x*BigInt(t))}
function oneplus(k){return Array.from({length:k+1},(_,i)=>binom(k,i))}
let seed=761218n;function rand(n){seed=(1664525n*seed+1013904223n)&4294967295n;return Number(seed%BigInt(n))}
let checked=0,coeffs=0,range=0,positive=0,negative=0;
for(let trial=0;trial<800;trial++){
 let delta=rand(7),h=rand(20),nmax=rand(36),R=h+nmax+1+rand(120);
 if(delta===0)h=0;
 let T=h===0?1+rand(2*(h+nmax+1)*Math.max(delta,1)):1+rand(delta);
 if(trial%4===0)R=100000+rand(100000);
 if(trial%5===0){R=1000+rand(4000);nmax=80+rand(41)}
 let P=add(oneplus(delta),[0n,1n]),D=mul([1n,1n],P);
 let E=add(scale([0n,...P],T),mul([1n,BigInt(1-delta)],add(scale(oneplus(delta),h),[0n,BigInt(h-R)])));
 let J=h===0?[0n]:scale(mul([1n,BigInt(1-delta)],oneplus(delta-T)),h);
 const choose0=binom(R,h);let A=[];
 for(let n=0;n<=nmax;n++){
  let exact=0n;for(let q=0;q<=n;q++)exact+=binom(R,h+q)*binom(-T-q*delta,n-q);
  A.push(exact);
  let lhs=0n;
  for(let ell=0;ell<=n;ell++)lhs+=(BigInt(n-ell)*(D[ell]||0n)+(E[ell]||0n))*A[n-ell];
  if(lhs!==choose0*(J[n]||0n))throw Error("ODE mismatch");
  coeffs++;if(exact>=0n)positive++;else negative++;
  const K=Math.max(1,delta,Math.ceil(T/Math.max(1,2*(h+nmax))));const M=(10*K+20)*2**(K+2);
  if(h+nmax<=R/(32*M)&&T<=2*K*(h+nmax)){
    range++;if(exact<=0n)throw Error("positive range failure");
    if(n&&2n*BigInt(h+n)*A[n]<BigInt(R)*A[n-1])throw Error("ratio failure");
  }
 }
 checked++
}
console.log(JSON.stringify({seed:"761218",checked,coeffs,positive,negative,range}));
const pairs=[[0,0],[0,1],[0,7],[0,13],[0,14],[3,0],[3,2],[3,4],[3,6],[8,0],[8,2],[8,4],[8,6],[11,0],[11,1],[11,2]];
for(let t=2;t<=6;t++){
 const f=Array(15*t).fill(0n);for(let [i,j] of pairs)for(let u=0;u<t;u++){let a=t*(i+j)+u;if(a!==2)f[a]++}
 let p=[1n],violations=[];
 for(let r=1;r<=12;r++){p=mul(p,f);let total=0n,viol=0;for(let a=0;a<p.length;a++){total+=p[a];if(binom(a+r,r)<total)viol++}violations.push(viol);if((r===1)!==(viol>0))throw Error("Shor diagnostic")}
 console.log(JSON.stringify({t,count:f.reduce((a,b)=>a+b,0n).toString(),violations}))
}

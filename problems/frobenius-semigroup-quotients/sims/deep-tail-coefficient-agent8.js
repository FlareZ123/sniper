// Exact integer arithmetic model and illustrative limiting-coefficient checks. Node.js, no dependencies.
function gcd(a,b){while(b){[a,b]=[b,a%b]}return Math.abs(a)}

function mod(a,m){return ((a%m)+m)%m}

function inv(a,m){if(m===1)return 0;let r=m,s=mod(a,m),u=0,v=1;while(s){const k=Math.floor(r/s);[r,s]=[s,r-k*s];[u,v]=[v,u-k*v]}if(r!==1)throw Error("nonunit");return mod(u,m)}

function sieve(U){let phi=Array.from({length:U+1},(_,i)=>i),pr=[];for(let p=2;p<=U;p++)if(phi[p]===p){pr.push(p);for(let n=p;n<=U;n+=p)phi[n]-=phi[n]/p}return {phi,pr}}

function model(p,U,phi){let T=0,D=0;for(let x=1;x<U;x++){const d=gcd(x,Number(p%BigInt(x))),q=x/d;if(q===1){T+=2*phi[x]*Math.floor((U-1)/x);D+=phi[x];continue}const c=mod(-inv(Number((p/BigInt(d))%BigInt(q)),q),q),w=phi[x]/phi[q];let z=0;for(let u=1;u<q;u++){if(gcd(u,q)!==1)continue;const K=mod(c*u*u,q),den=x*q,lo=Math.floor((-(q-K)*U-x*u)/den)+1,hi=Math.ceil((K*U-x*q-x*u)/den)-1;z+=Math.max(0,hi-lo+1)}T+=w*z}return {T,rho:2*D/U**2}}

function Bavg(q){if(q===1)return Math.PI**2/3;let units=[],pr=sieve(q).pr.filter(l=>q%l===0),ss=0,s1=0,sumSq=0,mix=0;for(let a=1;a<q;a++)if(gcd(a,q)===1){units.push(a);ss+=a*a;s1+=1/a**2;mix+=sumSq/a**2;sumSq+=a*a}const h=units.length,A=ss/(q*q*h),outer=q*q/h*(Math.PI**2/6*pr.reduce((s,l)=>s*(1-1/l**2),1)-s1);return 2*A*outer+(h+2*mix)/(h*h)}

function make(U,pr,valuation){let p=1n;for(let l of pr){let a=valuation(l);if(a===Infinity){a=0;let x=l;while(x<=U){a++;x*=l}}p*=BigInt(l)**BigInt(a)}return p}

function eta(q,valuation){let a=q,z=1;for(let l=2;l<=a;l++){if(a%l)continue;let b=0;while(a%l===0){b++;a/=l}let v=valuation(l);if(v===Infinity)return 0;z*=(1-1/l)*l**(-v-b)/(1+(1-l**(-v))/l)}return z}

function coefficient(rho,valuation,Q=500){let h=Math.PI**2/3-1;for(let q=2;q<=Q;q++){const w=eta(q,valuation);if(w)h+=w*(Bavg(q)-1)}return 3/Math.PI**2+rho*h/2}

function run(){const out=[];let checks=0;for(let q=2;q<=500;q++){const phi=sieve(q).phi[q],om=sieve(q).pr.filter(l=>q%l===0).length,b=Bavg(q);if(Math.abs(b-1)>2**om/phi+1e-8)throw Error("BV bound");checks++}
for(let U of [100,300,1000]){const {phi,pr}=sieve(U);const policies=[["all",l=>Infinity],["missing 2",l=>l===2?0:Infinity],["missing 2,3",l=>l<=3?0:Infinity],["v2=1",l=>l===2?1:Infinity],["small primes only",l=>l<=Math.sqrt(U)?Infinity:0]];for(let [name,v] of policies){let p=make(U,pr,v);let o=model(p,U,phi);const vv=name==="small primes only"?(l=>Infinity):v;out.push({U,name,T:o.T,rho:o.rho,coefficient:o.T/U**2,predicted:coefficient(o.rho,vv)})}const p=make(U,pr,l=>Infinity)+1n;const o=model(p,U,phi);out.push({U,name:"coprime profile",T:o.T,rho:o.rho,coefficient:o.T/U**2,predicted:3/Math.PI**2})}
return {checks,out}}

console.log(JSON.stringify(run(),null,2));

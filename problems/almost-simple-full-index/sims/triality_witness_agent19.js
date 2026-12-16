// Arithmetic regression for Agent19 triality witnesses; no group enumeration.
function assert(b,m){if(!b)throw Error(m)}
function mod(a,n){return (a%n+n)%n}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function spec(a,N){const nat=a.flatMap(t=>[mod(2*t,N),mod(-2*t,N)]).sort((a,b)=>a-b);const spin=[[],[]];for(let mask=0;mask<16;mask++){let s=0,k=0;for(let i=0;i<4;i++){const bit=(mask>>i)&1;k+=bit;s+=(bit?-1:1)*a[i]}spin[k%2].push(mod(s,N))}return [nat,...spin.map(z=>z.sort((a,b)=>a-b))]}
function eq(a,b){return a.join()==b.join()}
let mixed=0,even=0,odd=0,phi=0,coupled=0,small=0;
for(let q=2;q<=500;q++){
const N=(q*q+1)/(q%2?2:1);const [a,b,c]=spec([1,q,1,q],N);
assert(eq(a,c)&&!a.includes(0)&&b.includes(0),"mixed "+q);mixed++;
const h=q%3==2?q*q+q+1:q*q-q+1;
assert(gcd(h,q*q+1)==1&&gcd(h,3)==1,"phi "+q);phi++;
if(q%2==0&&q>=4){
const L=q**3+1,H=q*q-q+1;const [nat,s1,s2]=spec([1,q,q*q,2*H],L);
assert(new Set(nat).size==8&&!nat.includes(0),"even regular "+q);
for(let t=1;t<=q/2;t++){assert(!s1.includes(2*t)&&!s2.includes(2*t),"even bound "+q)}
even++;
}
if(q%2==1&&q>=5){
const k=q==9?4:2;const [nat,s1,s2]=spec([1,q,k,k*q],N);
assert(new Set(nat).size==8&&!nat.includes(0)&&!eq(nat,s1)&&!eq(nat,s2),"odd regular "+q);
if(q>=11)for(let t=1;t<=q/3;t++){assert(!s1.includes(2*t)&&!s2.includes(2*t),"odd bound "+q)}
odd++;
}
}
for(const [q,k] of [[5,2],[7,2],[9,4]]){const N=(q*q+1)/2;const s=spec([1,q,k,k*q],N);if(q==9){const field=s[0].map(t=>mod(3*t,N)).sort((a,b)=>a-b);assert(s.every(v=>!eq(v,field)),"q9 field");console.log("q9 field",field.join(","))}console.log(q,s.map(v=>v.join(",")));small++}
for(const [a,N] of [[[1,2,4,0],9],[[3,6,5,0],15],[[1,2,0,0],5]]){const s=spec(a,N);assert(s[0].includes(0)&&s.slice(1).every(v=>!v.includes(0)),"small fixed plane");small++}
for(let Q=2;Q<=200;Q++){const n=BigInt(Q),P=n**4n-n*n+1n;for(let d of [3n,9n,27n]){let q=1n;for(let i=0n;i<d;i++)q=q*n%P;assert((q*q+1n)%P==0n,"coupled");coupled++}}
console.log({mixed,even,odd,phi,coupled,small});

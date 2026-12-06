// Exact finite diagnostic for the degree-uniform angular gap (not the proof).
// node check_angular_gap_critic.js
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a||1n}
function q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return[a/g,b/g]}
const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]), neg=a=>q(-a[0],a[1]), sub=(a,b)=>add(a,neg(b)), mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]), div=(a,b)=>q(a[0]*b[1],a[1]*b[0]), cmp=(a,b)=>a[0]*b[1]-b[0]*a[1];
let count=0,minRatio=Infinity,worst;
for(let n=3;n<=29;n+=2)for(let den=2;den<=10;den++)for(let num=1;num<den;num++){
 if(gcd(BigInt(num),BigInt(den))!==1n)continue;
 const u=q(num,den),a=add(q(1),u),d=sub(q(1),u),bound=div(cmp(u,d)<=0n?u:d,q(4096));const p=[q(1)],B=[q(1)];
 for(let j=1;j<=n;j++){p.push(div(mul(p[j-1],sub(q(j-1),a)),q(j)));B.push(div(mul(B[j-1],add(a,q(j-1))),q(j)))}
 const c=p.map((pj,j)=>div(mul(pj,B[n-j]),B[n]));const kb=[q(0)];
 for(let k=1;k<n;k++){let s=q(0);for(let j=1;j+k<=n;j++)s=sub(s,mul(c[j],c[j+k]));kb[k]=mul(q(k),s)}
 for(const x of [q(-3),q(-2),q(-3,2),q(-1),q(-3,4),q(-1,2),q(0),q(1,2),q(1),q(2),q(3)]){
  let D0=q(0),D1=q(2),E0=q(1),E1=q(-2),sum=mul(kb[2],D1);
  // D_j=(U_j(x)-U_j(-1))/(x+1), evaluated also at x=-1.
  for(let j=2;j<=n-2;j++){const D2=sub(add(mul(mul(q(2),x),D1),mul(q(2),E1)),D0),E2=sub(mul(q(-2),E1),E0);sum=add(sum,mul(kb[j+1],D2));[D0,D1]=[D1,D2];[E0,E1]=[E1,E2]}
  if(cmp(sum,bound)<0n)throw Error("counterexample "+JSON.stringify({n,num,den,x:x.map(String)}));
  const R=div(sum,bound),v=Number(R[0])/Number(R[1]);if(v<minRatio){minRatio=v;worst={n,num,den,x:x.map(String)}}count++;
 }
}
const integral=add(sub(q(1,192),q(5,1024)),q(1,1280));
if(cmp(integral,q(17,15360))!==0n)throw Error("integral arithmetic");
if(count!==4774)throw Error("unexpected sample count");
console.log(JSON.stringify({count,minRatio,worst,checkIntegral:integral.map(String)},null,2));

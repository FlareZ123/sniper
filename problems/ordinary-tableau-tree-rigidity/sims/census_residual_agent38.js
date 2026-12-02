// Agent38: independent exact checks of odd-content detection.
const assert=(x,msg)=>{if(!x)throw Error(msg)};
function* partitions(n,m=n){if(!n){yield [];return}for(let a=Math.min(n,m);a>=1;a--)for(const b of partitions(n-a,a))yield [a,...b]}
const rank=a=>a.reduce((s,x)=>s+x,0);
function frob(a,b){const d=a.length,rows=a.map((x,i)=>x+i+1);for(let r=d;r<=Math.max(...b.map((x,i)=>x+i));r++)rows.push(b.filter((x,i)=>x+i>=r).length);return rows}
function odd(l,k){let z=0n;for(let i=0;i<l.length;i++)for(let j=0;j<l[i];j++)z+=BigInt(j-i)**BigInt(k);return z}
function* choose(a,k,i=0,pre=[]){if(!k){yield pre;return}for(let j=i;j<=a.length-k;j++)yield* choose(a,k-1,j+1,[...pre,a[j]])}
function fall(a,b){if(b>a)return 0n;let x=1n;for(let i=0;i<b;i++)x*=BigInt(a-i);return x}
function det(A){A=A.map(r=>r.slice());let s=1n,p=1n;for(let k=0;k<A.length-1;k++){if(!A[k][k]){let t=k+1;while(t<A.length&&!A[t][k])t++;if(t===A.length)return 0n;[A[k],A[t]]=[A[t],A[k]];s=-s}for(let i=k+1;i<A.length;i++)for(let j=k+1;j<A.length;j++){let v=A[i][j]*A[k][k]-A[i][k]*A[k][j];assert(v%p===0n,"Bareiss");A[i][j]=v/p}p=A[k][k];for(let i=k+1;i<A.length;i++)A[i][k]=0n}return s*A[A.length-1][A.length-1]}
const memo=new Map();
function g(l,m){const key=l.join(",")+";"+m;if(memo.has(key))return memo.get(key);let h=l.length,a=l.map((x,i)=>x+h-i-1),delta=1n;for(let i=0;i<h;i++)for(let j=i+1;j<h;j++)delta*=BigInt(a[i]-a[j]);let sum=0n;for(const v of partitions(m)){if(v.length>h||v.some((x,i)=>x>l[i]))continue;const b=a.map((_,i)=>(v[i]||0)+h-i-1);const D=det(a.map(x=>b.map(y=>fall(x,y))));assert(D%delta===0n,"shifted determinant integral");sum+=D/delta}memo.set(key,sum);return sum}
function normalize(l,s){let v=Array.from({length:s},(_,i)=>odd(l,2*i+1));const first=v.find(x=>x);if(first<0n){const t=Array.from({length:l[0]},(_,i)=>l.filter(x=>x>i).length);return {l:t,v:v.map(x=>-x)}}return {l,v}}

// Residual identity after eliminating the next even content moment.
function test(A,B,C,D){const s=A.length+C.length,desc=a=>a.slice().sort((x,y)=>y-x);
const x=normalize(frob(desc([...A,...C]),desc([...B,...D])),s),y=normalize(frob(desc([...A,...D]),desc([...B,...C])),s);let ki=0;while(!x.v[ki]&&!y.v[ki])ki++;assert(x.v[ki]===y.v[ki],"same first odd");let ji=ki+1;while(x.v[ji]===y.v[ji])ji++;
const k=2*ki+1,j=2*ji+1,a=BigInt(k+1),b=BigInt(j+1),m=k+j+3,n=BigInt(rank(x.l)),H=(a+b)/2n,M=x.v[ki]*(x.v[ji]-y.v[ji]),E=g(x.l,m)-g(y.l,m);
let expect=-(a*a*b*(a+4n*b+4n)/2n)*M;
if(j===k+2){const eta=-a*n+a*(a+1n)**2n*(a+2n)/24n;expect+=b/2n*(x.v[ji]**2n-y.v[ji]**2n)+b*eta*M}
const actual=g(x.l,m+1)-g(y.l,m+1)-(n-BigInt(m)-BigInt(m)*H)*E;
assert(actual===expect,"residual");console.log(JSON.stringify({n:n.toString(),k,j,m,actual:actual.toString(),expected:expect.toString(),first:E.toString()}))}
test([0],[2],[1,5],[3,4]);
test([0],[1],[4,12,14],[7,9,15]);
test([0,6],[3,5],[4,12,14],[7,9,15]);

// Independent complete small-rank check needed only for n<12.
const downMemo=new Map([["",[1n]]]);
function dv(l){const key=l.join(",");if(downMemo.has(key))return downMemo.get(key);let z=[1n,...Array(rank(l)).fill(0n)];for(let i=0;i<l.length;i++)if(l[i]>(l[i+1]||0)){const t=l.slice();t[i]--;if(!t[i])t.pop();const v=dv(t);for(let j=0;j<v.length;j++)z[j+1]+=v[j]}downMemo.set(key,z);return z}
let small=0;for(let n=0;n<12;n++){const seen=new Map();for(const l of partitions(n)){const sig=dv(l).join(","),t=Array.from({length:l[0]||0},(_,i)=>l.filter(x=>x>i).length),a=l.join(","),b=t.join(","),rep=a<b?a:b;assert(!seen.has(sig)||seen.get(sig)===rep,"small collision");seen.set(sig,rep);small++}}
console.log(JSON.stringify({smallRanks:"0..11",shapes:small}));

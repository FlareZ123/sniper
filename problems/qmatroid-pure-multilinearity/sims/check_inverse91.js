// Independent exact verification of A31's 99 binary witnesses.
// node check_inverse91.js au_inverse31_odd_witnesses.txt
function degree(a){return a===0n?-1:a.toString(2).length-1}
function divide(a,b){if(b===0n)throw Error("zero divisor");let q=0n;for(let i=degree(a)-degree(b);i>=0;i=degree(a)-degree(b)){const s=BigInt(i);q^=1n<<s;a^=b<<s}return [q,a]}
function quotient(a,b){const [q,r]=divide(a,b);if(r!==0n)throw Error("nonexact quotient");return q}
function remainder(a,b){return divide(a,b)[1]}
function gcd(a,b){while(b)[a,b]=[b,remainder(a,b)];return a}
function square(a){let s=0n;for(let i=0n;a;a>>=1n,i++)if(a&1n)s|=1n<<(2n*i);return s}
function derivative(a){let d=0n;for(let i=1n;a>>i;i+=2n)if((a>>i)&1n)d|=1n<<(i-1n);return d}
function sqrt(a){let s=0n;for(let i=0n;a;a>>=1n,i++){if(a&1n){if(i&1n)throw Error("not square");s|=1n<<(i/2n)}}return s}
function primes(n){const p=[];for(let i=2;i*i<=n;i++){if(n%i===0){p.push(i);while(n%i===0)n/=i}}if(n>1)p.push(n);return p}
function irreducible(p){const m=degree(p);if(m<1)return false;const x=remainder(2n,p),tests=new Set(primes(m).map(l=>m/l));let z=x;for(let i=1;i<=m;i++){z=remainder(square(z),p);if(tests.has(i)&&gcd(p,z^x)!==1n)return false}return z===x}
function squarefree(f,scale=1){if(f===1n)return [];let c=gcd(f,derivative(f)),w=quotient(f,c),i=1;const out=[];while(w!==1n){const y=gcd(w,c),z=quotient(w,y);if(z!==1n)out.push([z,i*scale]);w=y;c=quotient(c,y);i++}if(c!==1n)out.push(...squarefree(sqrt(c),2*scale));return out}
function distinctDegrees(f){let z=2n;const degrees=[];for(let i=1;degree(f)>=2*i;i++){z=remainder(square(z),f);const g=gcd(f,z^2n);if(g===1n)continue;const n=degree(g);if(n%i!==0)throw Error("nonintegral degree count");for(let j=0;j<n/i;j++)degrees.push(i);f=quotient(f,g);if(f!==1n)z=remainder(z,f)}if(f!==1n)degrees.push(degree(f));return degrees}
function factorDegrees(f){const out=[];for(const [g,m] of squarefree(f))for(const d of distinctDegrees(g))out.push([d,m]);if(out.reduce((s,[d,m])=>s+d*m,0)!==degree(f))throw Error("degree mismatch");return out}
function pairs(f,d){const n=degree(f),factors=factorDegrees(f);let dp=[1n];for(const [h,m] of factors){const nxt=Array(dp.length+h*m).fill(0n);for(let j=0;j<dp.length;j++)for(let k=0;k<=m;k++)nxt[j+k*h]+=dp[j];dp=nxt}let total=0n;for(let j=Math.max(0,n-d+1);j<=Math.min(d-1,n);j++)total+=dp[j];const diag=(n%2===0&&n/2<d&&factors.every(([_,m])=>m%2===0))?1n:0n;if(total<diag||(total-diag)%2n)throw Error("bad divisor symmetry");return (total-diag)/2n}
function run(input){const rows=input.split(/\n/).filter(l=>l.trim()&&!l.startsWith("#"));let all=0,translates=0;const distributions={};for(const line of rows){const [M,P,A]=line.trim().split(/\s+/),m=Number(M),p=BigInt(P),a=BigInt(A),d=(m+3)/2;if(m!==7+2*all||degree(p)!==m||a===0n||degree(a)>=m||!irreducible(p))throw Error("bad input "+line);const counts=[a,a^p,a^(p<<1n),a^p^(p<<1n)].map(f=>pairs(f,d));if(counts.reduce((x,y)=>x+y,0n)!==1n)throw Error("bad witness "+line+" "+counts);const key=counts.map(String).join(",");distributions[key]=(distributions[key]||0)+1;all++;translates+=4}if(all!==99)throw Error("missing rows");return {all,translates,distributions}}
if(typeof require!=='undefined'&&require.main===module) console.log(JSON.stringify(run(require('fs').readFileSync(process.argv[2],'utf8'))));

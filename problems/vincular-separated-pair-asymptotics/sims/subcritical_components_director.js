// Exact diagnostics for two coefficient inequalities; Node.js, no dependencies.
const N=64,K=24;
const A=Array.from({length:K+1},()=>Array(N+1).fill(0n));A[0][0]=1n;
for(let s=1;s<=K;s++){A[s][0]=1n;for(let n=1;n<=N;n++){const v=A[s][n-1]*BigInt(2*(2*(n-1)+s));if(v%BigInt(n))throw Error("nonintegral");A[s][n]=v/BigInt(n)}}
let mixed=0,ratios=0;
for(let a=1;a<=K;a++)for(let b=1;b<=K;b++)for(let n=0;n<=N;n++){let v=0n;for(let j=0;j<=n;j++)v+=(j%2?-1n:1n)*A[a][n-j]*A[b][j];if(v<0n)v=-v;if(v>2n*A[Math.max(a,b)][n])throw Error(`mixed ${a},${b},${n}`);mixed++}
for(let s=1;s<K;s++)for(let n=1;n<=N;n++){if(BigInt(n)*A[s][n]**2n>BigInt(s+1)*A[s+1][n]**2n)throw Error(`ratio ${s},${n}`);ratios++}
console.log({mixed,ratios,status:"PASS"});

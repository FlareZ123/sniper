// Exact compact graph construction; Node.js, no dependencies.
// A block [k,s] denotes one complete k-partite graph with k parts of size s.
// Add the reported number of isolates, then complement.  All counts and
// sign brackets use BigInt; the displayed vertex fractions alone are rounded.
function binom(n,k){if(k<0||k>n)return 0n;let v=1n;for(let i=1;i<=k;i++)v=v*BigInt(n-i+1)/BigInt(i);return v}

function rootFloor(T,k){if(T<0n)throw Error("negative root argument");if(T<2n)return T;let lo=0n,hi=1n<<BigInt(Math.ceil(T.toString(2).length/k)+1);while(hi-lo>1n){let m=(hi+lo)>>1n;if(m**BigInt(k)<=T)lo=m;else hi=m}return lo}

function multiply(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}

function liftEven(f){let a=Array(2*f.length-1).fill(0n);f.forEach((v,j)=>a[2*j]=v);return a}

function realize(c){let n=c[1],r=c.length-1,counts=Array(c.length).fill(0n),blocks=[],residuals=[];counts[0]=1n;for(let k=r;k>=2;k--){let T=c[k]-counts[k];if(T<0n)throw Error("negative rank "+k+" residual "+T);residuals.push([k,T]);while(T){let s=rootFloor(T,k);blocks.push([k,s]);T-=s**BigInt(k);for(let j=1;j<=k;j++)counts[j]+=binom(k,j)*s**BigInt(j)}}let isolates=n-counts[1];if(isolates<0n)throw Error("vertex budget exceeded by "+(-isolates));counts[1]+=isolates;for(let j=0;j<=r;j++)if(counts[j]!==c[j])throw Error("coefficient mismatch "+j);return{blocks,isolates,counts,residuals}}

function constants(d){let r=2*d+3,C=Array(d+1).fill(0n),max=1n;for(let j=d-1;j>=1;j--){let k=2*j+2,H=0n;for(let l=k+1;l<=2*d;l++)H+=2n*max*(binom(l,k)+binom(l,k-1));C[j]=4n*H+max+(BigInt(8*k)**BigInt(k))+1n;max=C[j]}return {C,Q:1024n*BigInt(r+1)**3n*(1n+max)}}

function general(d,n){let {C,Q}=constants(d);let f=[1n];for(let j=1;j<d;j++)f.push(C[j]*n**BigInt(2*j)/Q**BigInt(2*j+1));f.push(1n);let u=n*n/Q;let c=multiply(liftEven(f),[1n,n,u,1n]);return{f,c,construction:realize(c),Q}}

function sharp7(n,lambdaNum,lambdaDen,epsNum,epsDen){let Ln=4n*lambdaDen*epsDen+epsNum*lambdaNum,Ld=lambdaNum*epsDen;let s=n*Ld/Ln;let a=lambdaNum*s*s/lambdaDen,u=lambdaDen*s*s/lambdaNum;let f=[1n,a,1n],c=multiply(liftEven(f),[1n,n,u,1n]);return{f,c,s,construction:realize(c)}}

function rootBracket(f){let d=f.length-1,A=f[d-1];if(A<2n)throw Error("A too small");function ev(p,q){let v=0n;for(let j=0;j<=d;j++)v+=f[j]*(-p)**BigInt(j)*q**BigInt(d-j);return v}let l=ev(99n*A,100n),h=ev(101n*A,100n);if(l*h>=0n)throw Error("root not bracketed");return [99n*A,101n*A,100n]}

function summarize(name,v){let {construction,f,c}=v,n=c[1],b=rootBracket(f);return {case:name,n:n.toString(),degree:c.length-1,blocks:construction.blocks.length,vertexFraction:Number((n-construction.isolates)*1000000n/n)/1e6,rootSquareBracket:{scale:f[f.length-2].toString(),multipliers:["99/100","101/100"]},checked:b.length===3}}

function main(){let reports=[];for(let d=2;d<=6;d++)reports.push(summarize("general d="+d,general(d,10n**120n)));reports.push(summarize("sharp7 lambda=1715/10000",sharp7(10n**60n,1715n,10000n,1n,1000000n)));let fixed=[1n,288n,451n,992n,1345n,672n,448n,128n],p=multiply([1n,0n,3n,0n,1n],[1n,288n,448n,128n]);if(p.some((v,i)=>v!==fixed[i]))throw Error("fixed quartic factor mismatch");return reports}

console.log(JSON.stringify(main(),null,2));

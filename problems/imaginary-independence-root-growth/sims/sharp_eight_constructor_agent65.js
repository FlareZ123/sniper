// Exact alpha-eight construction; Node.js BigInt, no dependencies.
// A block [k,s] is a complete k-partite graph with k parts of size s.
// Take disjoint union, add isolates, then complement. All checks are integer.
function binom(n,k){if(k<0||k>n)return 0n;let v=1n;for(let i=1;i<=k;i++)v=v*BigInt(n-i+1)/BigInt(i);return v}

function rootFloor(T,k){if(T<0n)throw Error("negative root argument");if(T<2n)return T;let lo=0n,hi=1n<<BigInt(Math.ceil(T.toString(2).length/k)+1);while(hi-lo>1n){let m=(hi+lo)>>1n;if(m**BigInt(k)<=T)lo=m;else hi=m}return lo}

function multiply(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}

function realize(c){let n=c[1],r=c.length-1,counts=Array(c.length).fill(0n),blocks=[],residuals=[];counts[0]=1n;for(let k=r;k>=2;k--){let T=c[k]-counts[k];if(T<0n)throw Error("negative rank "+k+" residual "+T);residuals.push([k,T]);while(T){let s=rootFloor(T,k);blocks.push([k,s]);T-=s**BigInt(k);for(let j=1;j<=k;j++)counts[j]+=binom(k,j)*s**BigInt(j)}}let isolates=n-counts[1];if(isolates<0n)throw Error("vertex budget exceeded by "+(-isolates));counts[1]+=isolates;for(let j=0;j<=r;j++)if(counts[j]!==c[j])throw Error("coefficient mismatch "+j);return{blocks,isolates,counts,residuals}}

function sharp8(n,P,Q,T,S){let Lnum=(10n*P*T**3n*S**3n+4n*P*S**3n+P*T**3n-Q*T**3n*S**3n)*Q,Lden=P*P*T**3n*S**3n;let s=n*Lden/Lnum,a=P*s*s/Q,u=(5n*T**4n+1n)*Q*s*s/(T**4n*P),v=Q*s**3n/P,w=s;let c=multiply([1n,0n,a,0n,1n],[1n,n,u,v,w]);return{a,c,s,construction:realize(c)}}

function main(){let reports=[];for(let [n,P,Q,T,S] of [[10n**20n,527n,1000n,100n,100n],[10n**60n,52786n,100000n,1000n,1000n],[10n**100n,52786404n,100000000n,100000n,100000n]]){let {a,c,construction}=sharp8(n,P,Q,T,S);if(c.length!==9||c[8]<=0n)throw Error("wrong degree");let ev=(p,q)=>q*q-a*p*q+p*p;if(ev(99n*a,100n)*ev(101n*a,100n)>=0n)throw Error("large negative z-root not bracketed");reports.push({n:n.toString(),lambda:P+"/"+Q,tau:"1/"+T,sigma:"1/"+S,blocks:construction.blocks.length,vertexFraction:Number((n-construction.isolates)*1000000n/n)/1e6,approxRootRatio:Math.sqrt(Number(a*10n**18n/(n*n))/1e18),exactCoefficientAndSignCheck:"PASS"})}return reports}

console.log(JSON.stringify(main(),null,2));

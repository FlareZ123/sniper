// Exact degree-nine shared-triangle construction and rational bracket checks.
// Node.js BigInt, no dependencies. The base is a complete six-partite core
// with equal part size s, plus a complete tripartite reservoir with parts Y
// sharing the first three core classes, no edges outside these two pieces.
// Remaining blocks are disjoint balanced complete multipartite graphs.
function gcd(a,b){if(a<0n)a=-a;while(b){let t=a%b;a=b;b=t}return a}

function Q(n,d=1n){n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero denominator");if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]}

function add(a,b){return Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1])}

function sub(a,b){return Q(a[0]*b[1]-b[0]*a[1],a[1]*b[1])}

function mul(a,b){return Q(a[0]*b[0],a[1]*b[1])}

function div(a,b){return Q(a[0]*b[1],a[1]*b[0])}

function pow(a,k){return Q(a[0]**BigInt(k),a[1]**BigInt(k))}

function floor(a){if(a[0]<0n)throw Error("negative floor unsupported");return a[0]/a[1]}

function binom(n,k){if(k<0||k>n)return 0n;let v=1n;for(let i=1;i<=k;i++)v=v*BigInt(n-i+1)/BigInt(i);return v}

function rootFloor(T,k){if(T<0n)throw Error("negative root argument");if(T<2n)return T;let lo=0n,hi=1n<<BigInt(Math.ceil(T.toString(2).length/k)+1);while(hi-lo>1n){let m=(hi+lo)>>1n;if(m**BigInt(k)<=T)lo=m;else hi=m}return lo}

function multiply(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}

function realize(c,base){let n=c[1],r=c.length-1,counts=base.slice(),blocks=[],residuals=[];for(let k=r;k>=2;k--){let T=c[k]-counts[k];if(T<0n)throw Error("negative rank "+k+" residual "+T);residuals.push([k,T]);while(T){let s=rootFloor(T,k);blocks.push([k,s]);T-=s**BigInt(k);for(let j=1;j<=k;j++)counts[j]+=binom(k,j)*s**BigInt(j)}}let isolates=n-counts[1];if(isolates<0n)throw Error("vertex budget exceeded by "+(-isolates));counts[1]+=isolates;for(let j=0;j<=r;j++)if(counts[j]!==c[j])throw Error("coefficient mismatch "+j);return{blocks,isolates,counts,residuals}}

function construct9(n,L,h,precision){let B6=add(Q(1),pow(h,6)),B5=add(Q(6),mul(Q(7),pow(h,5))),B4=add(Q(15),mul(Q(21),pow(h,4))),B3=div(mul(sub(B4,div(B5,L)),B5),B6),y3=sub(sub(B3,Q(19)),mul(Q(35),pow(h,3)));let D=10n**BigInt(precision),y=Q(rootFloor(floor(mul(y3,Q(D**3n))),3),D);let a1c=div(B3,L),a2c=div(B5,L),uc=div(mul(B6,L),B5);let s=floor(div(Q(n),L)),Y=floor(mul(y,Q(s)));let a1=floor(mul(a1c,Q(s*s))),a2=floor(mul(a2c,Q(s**4n))),u=floor(mul(uc,Q(s*s)));let c=multiply([1n,0n,a1,0n,a2,0n,1n],[1n,n,u,1n]);let base=Array(10).fill(0n);base[0]=1n;base[1]=3n*s+3n*Y;base[2]=12n*s*s+3n*Y*Y;base[3]=19n*s**3n+Y**3n;for(let k=4;k<=6;k++)base[k]=binom(6,k)*s**BigInt(k);let r=realize(c,base);let ev=(p,q)=>q**3n-a1*p*q*q+a2*p*p*q-p**3n;if(ev(99n*a2,100n)*ev(101n*a2,100n)>=0n)throw Error("root not bracketed");return{c,r,a2,s,Y,L,y}}

function main(){let reports=[];for(let [n,L,h,p] of [[10n**40n,Q(380),Q(1,100),12],[10n**60n,Q(379),Q(1,1000),18],[10n**90n,Q(378936,1000),Q(1,100000),25]]){let {r,a2,Y,s}=construct9(n,L,h,p);reports.push({n:n.toString(),L:L.map(String).join("/"),h:h.map(String).join("/"),blocks:r.blocks.length,vertexFraction:Number((n-r.isolates)*1000000n/n)/1e6,approxRootRatio:Math.sqrt(Number(a2*10n**30n/n**4n)/1e30),exactCoefficientAndSignCheck:"PASS"})}
let q=Q(4479,1000),s=Q(341),f=add(add(sub(sub(div(s,Q(6)),mul(Q(3),pow(q,2))),Q(0)),mul(Q(2,3),q)),add(div(pow(q,3),s),div(Q(24),mul(s,pow(q,2)))));if(f[0]>=0n||sub(sub(Q(90),Q(36,341)),pow(q,3))[0]<=0n)throw Error("upper certificate failed");
let L=Q(379),y=Q(4139,1000),f2=sub(sub(add(div(L,Q(6)),div(sub(Q(90),div(Q(36),L)),L)),Q(12)),mul(Q(3),pow(y,2)));if(f2[0]<=0n||sub(pow(y,3),sub(Q(71),div(Q(36),L)))[0]<=0n)throw Error("lower certificate failed");
return reports}

console.log(JSON.stringify(main(),null,2));

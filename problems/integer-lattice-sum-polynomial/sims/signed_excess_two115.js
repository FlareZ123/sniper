// Exact arithmetic diagnostic for signed excess-two counterfamilies.
// Node.js, no packages. The all-rank proof is analytic; this is a finite replay.
function trim(a){while(a.length>1&&a[a.length-1]===0n)a.pop();return a}

function add(a,b){const c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);return trim(c)}

function sub(a,b){return add(a,b.map(v=>-v))}

function mul(a,b){const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}

function choose(n,k){if(k<0||k>n)return 0n;let c=1n;for(let i=1;i<=k;i++)c=c*BigInt(n+1-i)/BigInt(i);return c}

function equal(a,b){return JSON.stringify(trim([...a]).map(String))===JSON.stringify(trim([...b]).map(String))}

function assert(v,msg){if(!v)throw new Error(msg)}

function balanced(r){const s=r+2,q=Math.floor(s/3),j=s%3;return [0,1,2].map(i=>q+(i<j?1:0))}

function comparator(r){const abc=balanced(r);let E=[1n],O=[1n];for(const n of abc){const e=Array(n+1).fill(0n),o=Array(n+1).fill(0n);for(let j=0;j<=n;j++)(j%2?o:e)[j]=choose(n,j);E=mul(E,trim(e));O=mul(O,trim(o));}return add(E,O)}

function family(r){const p=Array(2*r-1).fill(0n);for(let k=0;k<r;k++)p[2*k]=choose(r-1,k);p[3]+=1n<<BigInt(r-1);return trim(p)}

function quotientExact(a,b){let rem=[...a],q=Array(Math.max(1,a.length-b.length+1)).fill(0n);for(let i=a.length-b.length;i>=0;i--){const lead=rem[i+b.length-1],den=b[b.length-1];assert(lead%den===0n,"noninteger quotient");q[i]=lead/den;for(let j=0;j<b.length;j++)rem[i+j]-=q[i]*b[j];}assert(rem.every(v=>v===0n),"nonzero division remainder");return trim(q)}

function signedWeights(r){const pos=[];for(let i=1;i<r;i++){pos.push(1<<i);pos.push((1<<i)|1);}const pop=x=>{let k=0;while(x){k^=x&1;x>>>=1;}return k};const out=Array(2*r-1).fill(0n);for(let t=0;t<(1<<r);t++){let w=-(r-4)*pop(t&1);for(const g of pos)w+=pop(t&g);assert(w>=0,"negative family weight");out[w]++;}return trim(out)}

function tupleFactor(r){const abc=balanced(r),n=abc.map(x=>x-1);const delta=n.reduce((s,k)=>s+choose(k,2),0n);let h=[-delta];for(let i=0;i<=n[0];i++)for(let j=0;j<=n[1];j++)for(let k=0;k<=n[2];k++){const U=Math.ceil(i/2)+Math.ceil(j/2)+Math.ceil(k/2),L=Math.floor(i/2)+Math.floor(j/2)+Math.floor(k/2);if(L<1||U<2)continue;const c=choose(n[0],i)*choose(n[1],j)*choose(n[2],k);while(h.length<2*L+2*U-4)h.push(0n);for(let u=0;u<L;u++)for(let v=0;v<=2*U-4;v++)h[1+2*u+v]+=c;}return trim(h)}

function homogeneousEval(p,num,den){let out=p[p.length-1],pow=den;for(let i=p.length-2;i>=0;i--){out=out*num+p[i]*pow;pow*=den;}return out}

const fac=[0n,0n,1n,-1n,-1n,1n];
let direct=0,tuples=0,scalars=0;
for(let r=3;r<=80;r++){
 const P=family(r),Q=comparator(r),D=sub(P,Q);
 if(r<=10){assert(equal(P,signedWeights(r)),`direct r${r}`);direct++}
 if(r<=4){assert(D.every(x=>x===0n),`boundary r${r}`);continue}
 const H=quotientExact(D,fac),abc=balanced(r),delta=BigInt(Math.floor((r-2)*(r-3)/6)),M=(1n<<BigInt(r-1))-BigInt(abc[0]*abc[1]*abc[2])-delta;
 assert(H[0]===-delta&&H[1]===M&&M>0n,`low coefficients r${r}`);
 assert(H.slice(1).every(x=>x>=0n)&&H.slice(2).some(x=>x>0n),`coefficient signs r${r}`);
 assert(H.reduce((s,x)=>s+x,0n)===(1n<<BigInt(r-4))*BigInt((r-3)*(r-4)),`endpoint r${r}`);
 assert(homogeneousEval(H,delta,M+2n*delta)<0n,`lower bracket r${r}`);
 assert(homogeneousEval(H,delta,M)>0n,`upper bracket r${r}`);
 if(r<=18){assert(equal(H,tupleFactor(r)),`tuple identity r${r}`);tuples++}
 scalars++;
 if(r===5||r===6) console.log(JSON.stringify({r,H:H.map(String),lower:`${delta}/${M+2n*delta}`,upper:`${delta}/${M}`}));
}
console.log(JSON.stringify({directCharacterRanks:direct,tupleFactorRanks:tuples,exactScalarRanks:scalars,maxRank:80,status:"PASS"}));


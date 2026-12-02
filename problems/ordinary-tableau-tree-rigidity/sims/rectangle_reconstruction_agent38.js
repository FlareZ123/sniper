// Exact independent finite diagnostic for rectangle reconstruction (Agent38).
const assert=(x,msg)=>{if(!x)throw Error(msg)};
function* partitions(n,m=n){if(!n){yield [];return}for(let a=Math.min(n,m);a>=1;a--)for(const b of partitions(n-a,a))yield [a,...b]}
const rank=a=>a.reduce((s,x)=>s+x,0), trans=a=>Array.from({length:a[0]||0},(_,i)=>a.filter(x=>x>i).length);
const key=a=>a.join(",");
function children(a){const b=[];for(let i=0;i<=a.length;i++)if(i===0||a[i-1]>(a[i]||0)){const c=a.slice();c[i]=(c[i]||0)+1;b.push(c)}return b}
const d=a=>a[0]*a.length-rank(a);
const F=[1n];function fac(n){for(let i=F.length;i<=n;i++)F.push(F[i-1]*BigInt(i));return F[n]}
const memo=new Map([["",1n]]);
function down(a){const k=key(a);if(memo.has(k))return memo.get(k);let s=0n;for(let i=0;i<a.length;i++)if(a[i]>(a[i+1]||0)){const b=a.slice();b[i]--;if(!b[i])b.pop();s+=down(b)}memo.set(k,s);return s}
function hook(a){const b=a.map((x,i)=>x+a.length-i-1);let num=fac(rank(a)),den=1n;for(let i=0;i<b.length;i++){den*=fac(b[i]);for(let j=i+1;j<b.length;j++)num*=BigInt(b[i]-b[j])}assert(num%den===0n,"integral");return num/den}
let shapes=0,ratios=0,childchecks=0,completions=0;
const signatures=new Map();
for(let n=1;n<=12;n++)for(const raw of partitions(n)){
  const a=raw[0]>=raw.length?raw:trans(raw),w=a[0],h=a.length,L=h-1;shapes++;
  const delta=children(a).map(b=>d(b)-d(a)).sort((x,y)=>x-y);assert(delta.filter(x=>x>=0).join(",")===[h-1,w-1].join(","),"dimension deltas");childchecks+=delta.length;
  const vals=[];
  for(let t=0;t<L;t++){
    const N=w+t;const mu=Array.from({length:L},(_,i)=>N-a[h-i-1]).filter(x=>x>0);
    const nu=Array.from({length:L},(_,i)=>N+1-a[h-i-1]).filter(x=>x>0);
    const c=down(mu),c2=down(nu),m=rank(mu);
    assert(c===hook(mu)&&c2===hook(nu),"hook");
    const P=Array.from({length:L},(_,i)=>BigInt(N-a[h-i-1]+L-i)).reduce((x,y)=>x*y,1n);
    assert(c*fac(m+L)===P*c2*fac(m),"ratio");ratios++;
    if(n<=8&&t===0){const cm=new Map();function up(b){const k=key(b);if(cm.has(k))return cm.get(k);if(rank(b)===N*h)return 1n;let z=0n;for(const e of children(b))if(e.length<=h&&e[0]<=N)z+=up(e);cm.set(k,z);return z}assert(up(a)===c,"complement bijection");completions++}
    vals.push(P.toString())
  }
  // Square pairs are resolved by either oriented right child; use canonical transpose representative.
  const sig=[w,h,d(a),...vals].join(";"),old=signatures.get(sig);
  assert(!old||old===key(a)||old===key(trans(a)),"collision");signatures.set(sig,key(a));
}
console.log(JSON.stringify({shapes,childchecks,ratios,completions,memo: memo.size}));

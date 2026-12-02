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
const profiles=[[0,1,2,3],[0,1,2,3,4,5],[0,1,2,3,4,5,6,7],[0,2,4,5,7,9],[1,2,3,4,6,8]];
let cases=0,square=0,mixed=0,examples={};
for(const a of profiles){const s=a.length/2,shapes=[];for(const b of choose(a,s)){if(!b.includes(a[0]))continue;const c=a.filter(x=>!b.includes(x));shapes.push(normalize(frob(b.slice().reverse(),c.slice().reverse()),s))}
for(let i=0;i<shapes.length;i++)for(let j=i+1;j<shapes.length;j++){const x=shapes[i],y=shapes[j];let k=0;while(!x.v[k]&&!y.v[k])k++;let t=k;while(x.v[t]===y.v[t])t++;assert(t<s,"Newton");const a=2*k+1,b=2*t+1;let m,expect;if(t===k){m=2*a+2;expect=BigInt(a+1)*(x.v[k]**2n-y.v[k]**2n)/2n;square++}else{m=a+b+3;expect=-2n*BigInt(a+1)*BigInt(b+1)*x.v[k]*(x.v[t]-y.v[t]);mixed++}if(cases<400||t>0){assert(g(x.l,m)-g(y.l,m)===expect,"odd content formula");cases++;if(!examples[a+","+b])examples[a+","+b]=[x.l,y.l,m,expect.toString()]}else if(t===k)square--;else mixed--}
}
console.log(JSON.stringify({cases,square,mixed,examples,memo:memo.size}));

// Equal first power sums, and equal first two power sums, of triangular coordinates.
for(const [A,B,C,D] of [
 [[1,5],[3,4],[0,11],[6,9]],
 [[0,6],[3,5],[4,12,14],[7,9,15]]
]){
 const s=A.length+C.length,desc=a=>a.slice().sort((x,y)=>y-x);
 const x=normalize(frob(desc([...A,...C]),desc([...B,...D])),s);
 const y=normalize(frob(desc([...A,...D]),desc([...B,...C])),s);
 let k=0;while(!x.v[k]&&!y.v[k])k++;let j=k;while(x.v[j]===y.v[j])j++;
 assert(j<s,"nonconjugate");const a=2*k+1,b=2*j+1,m=j===k?2*a+2:a+b+3;
 const expect=j===k?BigInt(a+1)*(x.v[k]**2n-y.v[k]**2n)/2n:-2n*BigInt(a+1)*BigInt(b+1)*x.v[k]*(x.v[j]-y.v[j]);
 const actual=g(x.l,m)-g(y.l,m);
 assert(actual===expect,"high odd moment");
 console.log(JSON.stringify({n:rank(x.l),a,b,m,actual:actual.toString(),x:x.l,y:y.l}));
}

// Exact diagnostic for quantitative-matching-curve-director.md, section 5.
// Run: node check-dummy-completion-director.js
function run() {
 const C=(n,r)=>{if(r<0||r>n)return 0n;let v=1n;for(let i=1;i<=r;i++)v=v*BigInt(n+1-i)/BigInt(i);return v};
 const fac=n=>{let v=1n;for(let i=2;i<=n;i++)v*=BigInt(i);return v};
 const subsets=(n,k,offset=0)=>{let o=[];for(let i=0;i<1<<n;i++){let b=0;for(let j=i;j;j&=j-1)b++;if(b===k)o.push(i<<offset)}return o};
 const indices=(b,n)=>Array.from({length:n},(_,i)=>i).filter(i=>b&(1<<i));
 const assert=(cond,msg)=>{if(!cond)throw Error(msg)};
 const cases=[{n:4,k:2,E:subsets(4,2)},{n:6,k:2,E:Array.from({length:6},(_,i)=>(1<<i)|(1<<((i+1)%6)))},{n:6,k:2,E:[3,5,6,24,40,48]},{n:4,k:3,E:subsets(4,3)},{n:5,k:3,E:subsets(5,3)},{n:6,k:3,E:[7,56]},{n:7,k:3,E:[7,25,97,42,82,76,52]},{n:5,k:4,E:subsets(5,4)},{n:7,k:4,E:subsets(7,4)}];
 let checked=0;
 for(const {n,k,E} of cases){
  let D=E.filter(b=>b&1).length;assert(Array.from({length:n},(_,i)=>E.filter(b=>b&(1<<i)).length).every(d=>d===D),"nonregular input");
  let memo=new Map();function partial(mask,m){if(m===0)return 1n;if(mask===0)return 0n;let key=mask+":"+m;if(memo.has(key))return memo.get(key);let v=mask&-mask;let z=partial(mask^v,m);for(const b of E)if((b&v)&&(b&mask)===b)z+=partial(mask^b,m-1);memo.set(key,z);return z}
  for(let m=1;k*m<n;m++){
   let s=n-k*m,q=(k-1)*s,N=n+q,A=BigInt(n-s)*C(q,k-1),B=BigInt(D*s),Delta=BigInt(D*n)*C(q,k-1);
   let es=E.map(b=>[b,A]);for(let i=0;i<n;i++)for(const g of subsets(q,k-1,n))es.push([g|(1<<i),B]);
   let inc=Array.from({length:N},()=>[]),deg=Array(N).fill(0n),codeg=Array.from({length:N},()=>Array(N).fill(0n));
   for(const [b,w] of es){let I=indices(b,N);for(const i of I){inc[i].push([b,w]);deg[i]+=w;for(const j of I)if(i!==j)codeg[i][j]+=w}}
   assert(deg.every(d=>d===Delta),"degree identity");
   for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){
    if(i<n&&j<n)assert(codeg[i][j]===BigInt(E.filter(b=>(b&(1<<i))&&(b&(1<<j))).length)*A,"real-real codegree");
    else if(i<n)assert(codeg[i][j]*BigInt(n)===Delta,"real-dummy codegree");
    else if(k===2)assert(codeg[i][j]===0n,"dummy-dummy codegree");
    else assert(codeg[i][j]*BigInt(q-1)===Delta*BigInt(k-2),"dummy-dummy codegree");
   }
   let pmemo=new Map([[0,1n]]);function perfect(mask){if(pmemo.has(mask))return pmemo.get(mask);let bit=mask&-mask;let i=31-Math.clz32(bit),z=0n;for(const [b,w] of inc[i])if((b&mask)===b)z+=w*perfect(mask^b);pmemo.set(mask,z);return z}
   let p=partial((1<<n)-1,m),actual=perfect((1<<N)-1),expected=p*A**BigInt(m)*B**BigInt(s)*fac(q)/(fac(k-1)**BigInt(s));
   assert(actual===expected,"perfect multiplicity identity");checked++;
  }
 }
 return {cases:cases.length,matchingDensities:checked,checks:"exact degree, all pair codegrees, weighted perfect count via independent subset recurrence"};
}
console.log(run());

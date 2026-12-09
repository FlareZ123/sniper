// Exact diagnostic, no dependencies. Run node binary_tower_director.js.
// Arbitrary constant parent amplitudes mod p; minor sufficiency only.
function binaryTowerCheck() {
  const gcd=(a,b)=>b?gcd(b,a%b):a;
  const mod=(a,p)=>(a%p+p)%p;
  const inv=(a,p)=>{for(let x=1;x<p;x++)if(a*x%p===1)return x;throw Error("zero pivot");};
  const steps=(b)=>{let r=[[]];for(let i=0;i<b.length;i++){let s=i===0?Array.from({length:b[i]-1},(_,j)=>j+1).filter(j=>gcd(j,b[i])===1):[...new Set([1,b[i]-1])];r=r.flatMap(x=>s.map(y=>[...x,y]));}return r;};
  const det=(A,I,p)=>{let M=I.map(i=>I.map(j=>A[i][j])),a=1;for(let i=0;i<M.length;i++){let j=i;while(j<M.length&&!M[j][i])j++;if(j===M.length)return 0;if(j!==i){[M[i],M[j]]=[M[j],M[i]];a=mod(-a,p);}const v=M[i][i];a=mod(a*v,p);const v1=inv(v,p);for(let j=i+1;j<M.length;j++){let c=mod(M[j][i]*v1,p);for(let k=i+1;k<M.length;k++)M[j][k]=mod(M[j][k]-c*M[i][k],p);M[j][i]=0;}}return a;};
  const nOf=b=>b.reduce((x,y)=>x*y,1);
  function matrix(b,s,p){const n=nOf(b);return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>{if(i===j)return 0;let d=1;for(let k=0;k<b.length;k++){if(i%(d*b[k])!==j%(d*b[k]))return mod((j-i)/d,b[k])===s[k]?1+mod(11*(i%d)+7*k+3,p-1):0;d*=b[k];}throw Error("no separation");}));}
  let comparisons=0,configurations=0;
  for(const b of [[2],[2,2],[2,3],[3,2],[2,2,2],[2,4],[4,2],[2,5],[5,2],[2,2,3],[2,3,2],[3,2,2],[2,6],[6,2]]){
    const n=nOf(b), ss=steps(b);
    for(const p of [2,3,5,7]){
      const A=ss.map(s=>matrix(b,s,p));configurations++;
      for(let m=0;m<2**n;m++){
        const I=Array.from({length:n},(_,i)=>i).filter(i=>(m>>>i)&1);
        const d=det(A[0],I,p);
        for(let k=1;k<A.length;k++){if(det(A[k],I,p)!==d)throw Error(`minor: ${b}/${p}/${m}/${k}`);comparisons++;}
      }
    }
  }
  function* factors(n){yield[n];for(let k=2;k<n;k++)if(n%k===0)for(const t of factors(n/k))yield[k,...t];}
  let profiles=0,divisors=0;
  for(let n=2;n<=120;n++)for(const b of factors(n))for(const s of steps(b)){
    const D=new Set(),pref=new Set();let d=1;
    for(let i=0;i<b.length;i++){const e=d*b[i];for(let k=s[i]*d;k<n;k+=e)D.add(k);pref.add(e);d=e;}
    for(let d=2;d<=n;d++)if(n%d===0){const cnt=Array(d).fill(0);for(const x of D)cnt[x%d]++;const full=cnt.slice(1).every(x=>x===0||x===n/d);if(full!==pref.has(d))throw Error(`profile ${b}/${s}/${d}`);divisors++;}profiles++;
  }
  return {configurations,comparisons,profiles,divisors};
}
console.log(JSON.stringify(binaryTowerCheck()));

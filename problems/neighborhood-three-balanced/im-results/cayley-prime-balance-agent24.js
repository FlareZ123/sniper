// Exact independent class-search and coloring checks for abelian/cyclic prime-power spectral classification.
// Run node cayley-prime-balance-agent24.js
const main=function main(){
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function prime(p){if(p<2)return false;for(let i=2;i*i<=p;i++)if(p%i===0)return false;return true}
function group(ns){let V=[[]];for(const d of ns)V=V.flatMap(x=>Array.from({length:d},(_,t)=>x.concat(t)));let idx=new Map(V.map((x,i)=>[x.join(","),i]));let add=V.map(a=>V.map(b=>idx.get(a.map((x,i)=>(x+b[i])%ns[i]).join(","))));let inv=V.map(a=>idx.get(a.map((x,i)=>(ns[i]-x)%ns[i]).join(",")));return {ns,V,add,inv,n:V.length}}
function orbits(G){let seen=new Set([0]),O=[];for(let i=1;i<G.n;i++)if(!seen.has(i)){let a=i===G.inv[i]?[i]:[i,G.inv[i]];for(let x of a)seen.add(x);O.push(a)}return O}
function zero(S,vals,d,p){let C=Array(d).fill(0);for(const x of S)C[vals[x]]++;let b=d/p;for(let x=0;x<b;x++)for(let j=1;j<p;j++)if(C[x+j*b]!==C[x])return false;return true}
function homs(G,d){let out=[],rec=(i,A)=>{if(i===G.ns.length){if(A.reduce((z,x)=>gcd(z,x),d)!==1)return;out.push(G.V.map(x=>x.reduce((z,t,j)=>(z+t*A[j])%d,0)));return}for(let a=0;a<d;a++)if(a*G.ns[i]%d===0)rec(i+1,A.concat(a))};rec(0,[]);return out}
function balanced(G,S,c,q){for(let v=0;v<G.n;v++){let a=Array(q).fill(0);for(let x of S)a[c[G.add[v][x]]]++;if(a.some(t=>t!==S.length/q))return false}return true}
function oneClass(G,S,q){let t=G.n/q,r=S.length/q,chosen=Array(G.n).fill(false),counts=Array(G.n).fill(0),N=G.V.map((_,x)=>S.map(s=>G.add[x][G.inv[s]]));function dfs(i,left){if(!left)return counts.every(c=>c===r);if(G.n-i<left)return false;for(let x=i;x<=G.n-left;x++){if(N[x].some(v=>counts[v]===r))continue;for(let v of N[x])counts[v]++;if(dfs(x+1,left-1))return true;for(let v of N[x])counts[v]--}return false}return dfs(0,t)}
let stats={primeTests:0,primeYes:0,primePowerTests:0,primePowerYes:0,maxColoringCountTests:0,mixedCounterexamples:[]};
let groups=[];for(let n=2;n<=18;n++)groups.push([n]);groups.push([2,2],[2,4],[2,6],[3,3],[2,2,2],[2,2,3]);
for(let ns of groups){
 let G=group(ns),O=orbits(G),ph=new Map();for(let p=2;p<=G.n;p++)if(prime(p)&&G.n%p===0){let a=[];for(let d=p;G.n%d===0;d*=p)for(let vals of homs(G,d))a.push({vals,d});ph.set(p,a)}
 for(let mask=1;mask<2**O.length;mask++){
  let S=O.flatMap((o,i)=>mask&(1<<i)?o:[]);
  for(let [p,hs] of ph){if(S.length%p)continue;
   let h=hs.find(({vals,d})=>zero(S,vals,d,p)),brute=oneClass(G,S,p);
   stats.primeTests++;if(Boolean(h)!==brute)throw Error("prime theorem");if(h){stats.primeYes++;let c=h.vals.map(x=>Math.floor(x/(h.d/p)));if(!balanced(G,S,c,p))throw Error("prime witness")}
   if(ns.length===1){let J=[];for(let d=p;G.n%d===0;d*=p)if(zero(S,G.V.map(x=>x[0]%d),d,p))J.push(d);
    for(let k=2,qq=p*p;G.n%qq===0;qq*=p,k++){if(S.length%qq)continue;let yes=J.length>=k;stats.primePowerTests++;if(yes!==oneClass(G,S,qq))throw Error("prime power theorem");if(yes){stats.primePowerYes++;let c=G.V.map(([x])=>J.slice(0,k).reduce((a,d,i)=>a+p**i*(Math.floor(x/(d/p))%p),0));if(!balanced(G,S,c,qq))throw Error("prime power witness")}}
   }
  }
 }
}
// Independent enumeration of all named maximum-color partitions on small cyclic p-groups.
// Candidate color count from residue levels, brute count all equitable assignments.
function fac(n){let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a}
for(let [p,a] of [[2,2],[2,3],[3,1],[3,2]]){
 let n=p**a,G=group([n]),O=orbits(G);
 for(let mask=1;mask<2**O.length;mask++){
  let S=O.flatMap((o,i)=>mask&(1<<i)?o:[]),J=[];
  for(let j=1;j<=a;j++){let d=p**j;if(zero(S,G.V.map(x=>x[0]%d),d,p))J.push(j)}
  if(!J.length)continue;
  let q=p**J.length;if(q>4)continue;let predicted=1n;
  for(let k=0;k<J.length;k++){let m=p**(J.length-k),h=m/p;predicted*=(fac(m)/(fac(h)**BigInt(p)))**BigInt(p**(J[k]-1))}
  let left=Array(q).fill(n/q),c=Array(n).fill(0),count=0n;
  function dfs(v){if(v===n){if(balanced(G,S,c,q))count++;return}for(let t=0;t<q;t++)if(left[t]){left[t]--;c[v]=t;dfs(v+1);left[t]++}}
  dfs(0);if(count!==predicted)throw Error("count formula "+[p,a,mask,count,predicted]);stats.maxColoringCountTests++;
 }
}
// Sharp mixed-prime counterexample among degree-six circulants.
for(let n of [12,18,24]){
 let G=group([n]),O=orbits(G);for(let mask=1;mask<2**O.length;mask++){let S=O.flatMap((o,i)=>mask&(1<<i)?o:[]);if(S.length!==6)continue;let feas=(p)=>{for(let d=p;n%d===0;d*=p)if(zero(S,G.V.map(x=>x[0]%d),d,p))return true;return false};if(feas(2)&&feas(3)&&!oneClass(G,S,6)){stats.mixedCounterexamples.push({n,S});break}}
}
return stats;
};
console.log(JSON.stringify(main(),null,2));

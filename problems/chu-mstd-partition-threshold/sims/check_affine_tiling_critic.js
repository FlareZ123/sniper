// Independent exact finite certificates for A33's two affine tiling arguments.
function checkAffineTiling(){
 const H=[0,2,3,4,7,11,12,14],P=[0,1,2,4,7,8,9,13,15,16],Q=[3,5,6,10,11,12,14,17,18,19];
 const cert=[[73,32],[89,37],[113,92],[137,103],[193,3],[241,33],[257,115],[281,102],[337,23],[401,161],[409,126],[433,393],[449,179],[457,261],[569,198],[577,373],[601,270],[641,249],[673,74],[769,277],[809,120],[857,732],[881,802],[929,333],[937,68],[953,512],[977,151],[1009,428],[1033,320],[1049,209],[1097,94],[1129,356],[1153,273],[1193,327],[1201,69],[1217,49],[1249,43],[1289,594],[1297,758],[1321,10],[1361,400],[1409,133],[1433,440],[1481,28],[1489,225],[1601,1340],[1609,775],[1657,352],[1697,465],[1721,15],[1753,7],[1777,304],[1801,15],[1873,169],[1889,76],[1913,164],[1993,566]];
 const assert=(x,msg)=>{if(!x)throw Error(msg)};
 const power=(a,e,p)=>{let r=1;a%=p;while(e){if(e&1)r=r*a%p;a=a*a%p;e>>=1}return r};
 const prime=p=>{for(let a=2;a*a<=p;a++)if(p%a===0)return false;return p>=2};
 const card=(X,sign)=>new Set(X.flatMap(a=>X.map(b=>a+sign*b))).size;
 assert(card(H,1)===26&&card(H,-1)===25,"H counts");
 assert(card(P,1)===32&&card(P,-1)===31&&card(Q,1)===32&&card(Q,-1)===31,"absorber counts");
 assert([...P,...Q].sort((a,b)=>a-b).every((a,i)=>a===i),"absorber partition");
 const seen=new Set();let residueChecks=0,M=16n;
 for(const [p,b] of cert){
  assert(prime(p)&&p%8===1&&!seen.has(p),"prime factor");seen.add(p);M*=BigInt(p);
  const K=Array.from({length:p-1},(_,i)=>i+1).filter(u=>power(u,(p-1)/8,p)===1);
  assert(K.length===(p-1)/8,"kernel size");const covered=new Uint8Array(p);
  for(const u of K)for(const h of H){const x=u*(b+h)%p;assert(x!==0&&covered[x]===0,"overlap/zero");covered[x]=1;residueChecks++}
  assert(covered[0]===0&&covered.slice(1).every(v=>v===1),"one hole");
 }
 const counts=Array.from({length:16},(_,x)=>H.reduce((a,h)=>a+(3*((x-h+16)%16))%8,0));
 assert(counts.join(",")==="33,33,25,25,25,33,25,25,33,33,25,25,25,33,25,25","slice counts");
 assert(Array.from({length:16},(_,i)=>3*i%8).reduce((a,b)=>a+b,0)===56,"slots");
 const bitlen=n=>n.toString(2).length;
 assert(bitlen(M)===554,"period bits");
 assert(bitlen(28n*M)===559,"deficit bits");
 assert(32n**32n>2n*31n**32n,"absorber ratio");
 // Test recurrence with t possibly composite; every finite state transition is a permutation.
 let recurrenceStates=0,recurrencePatterns=0;
 for(let D=1;D<=5;D++)for(let mask=0;mask<(1<<(D-1));mask++){
  const A=[0,...Array.from({length:D-1},(_,i)=>i+1).filter((_,i)=>(mask>>i)&1),D],t=A.length;
  const total=t**D;const next=new Uint8Array(total); // use boolean occupancy, not encoded state.
  for(let code=0;code<total;code++){
   let c=code;const v=[];for(let i=0;i<D;i++){v.push(c%t);c=Math.floor(c/t)}
   let w=1;for(const a of A)if(a)w-=v[D-a];w=((w%t)+t)%t;
   const dest=Math.floor(code/t)+w*t**(D-1);
   assert(next[dest]===0,"recurrence not bijective");next[dest]=1;recurrenceStates++;
  }
  assert(next.every(v=>v===1),"recurrence not onto");recurrencePatterns++;
 }
 return {primeFactors:cert.length,residueChecks,recurrenceStates,recurrencePatterns,periodBits:bitlen(M),deficitBits:bitlen(28n*M),status:"PASS"};
}
console.log(JSON.stringify(checkAffineTiling()));

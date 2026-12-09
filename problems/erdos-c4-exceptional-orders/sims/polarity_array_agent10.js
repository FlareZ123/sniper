function assert(ok,msg){if(!ok)throw Error(msg)}

function checkArray(q,permutation){
  const blocks=Array.from({length:q},(_,i)=>Array.from({length:q},(_,j)=>Array.from({length:q},(_,x)=>permutation(i,j,x))));
  let diagonalFixed=0,blocksChecked=0,compositionsChecked=0;
  for(let i=0;i<q;i++)for(let j=0;j<q;j++){
    const p=blocks[i][j]; assert(new Set(p).size===q,"not a permutation");
    for(let x=0;x<q;x++)assert(blocks[j][i][p[x]]===x,"transpose condition");
    if(i===j)diagonalFixed+=p.filter((y,x)=>y===x).length;
    blocksChecked++;
  }
  for(let i=0;i<q;i++)for(let k=i+1;k<q;k++)for(let x=0;x<q;x++){
    let seen=new Set();
    for(let l=0;l<q;l++)seen.add(blocks[l][k][blocks[i][l][x]]);
    assert(seen.size===q,"composition not a partition");
    compositionsChecked++;
  }
  return {q,absoluteCount:1+diagonalFixed,blocksChecked,compositionsChecked};
}

function checkPrime(q){return checkArray(q,(i,j,x)=>(i*j-x+q)%q);}

function checkHermitian(r){
  const q=r*r,mod=x=>((x%r)+r)%r;
  let d=2;while(new Set(Array.from({length:r},(_,x)=>x*x%r)).has(d))d++;
  const sub=(u,v)=>mod(u%r-v%r)+r*mod(Math.floor(u/r)-Math.floor(v/r));
  const conj=u=>u%r+r*mod(-Math.floor(u/r));
  const mul=(u,v)=>{const a=u%r,b=Math.floor(u/r),c=v%r,e=Math.floor(v/r);return mod(a*c+d*b*e)+r*mod(a*e+b*c);};
  return checkArray(q,(i,j,x)=>sub(mul(conj(i),j),conj(x)));
}

function checkAbstract(r){
  const q=r*r,a=(r+1)**2,m=a/4,n=q*q+q+1;
  let heavyPairs=new Set(),degree=new Uint32Array(a),heavy=0;
  for(let t=0;t<r;t++)for(let u=0;u<m;u++){
    const b=[0,1,2,3].map(c=>c*m+(u+c*t)%m);
    for(let i=0;i<4;i++){degree[b[i]]++;for(let j=i+1;j<4;j++){
      const key=b[i]*a+b[j];assert(!heavyPairs.has(key),"repeated pair");heavyPairs.add(key);
    }}
    heavy++;
  }
  assert(Array.from(degree).every(v=>v===r),"heavy regularity");
  const ordinary=a*(a-1)/2-heavyPairs.size,empty=n-a-heavy-ordinary;
  assert(ordinary===a*(q-r)/2 && empty>=0,"wrong ordinary or empty counts");
  assert(r+(a-1-3*r)===q,"wrong row replication");
  assert(heavy===a*r/4,"wrong number of heavy blocks");
  return {q,a,j:r,heavy,ordinary,empty,heavyPairs:heavyPairs.size};
}

const prime=[3,5,7,11,13,17,19,23].map(checkPrime);
const hermitian=[3,5,7].map(checkHermitian);
const abstract=[13,25,37,49].map(checkAbstract);
for(const v of prime)assert(v.absoluteCount===v.q+1,'orthogonal trace');
for(const v of hermitian)assert(v.absoluteCount===v.q*Math.sqrt(v.q)+1,'Hermitian trace');
console.log(JSON.stringify({prime,hermitian,abstract},null,2));

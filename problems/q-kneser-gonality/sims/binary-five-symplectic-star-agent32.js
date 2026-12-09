// Exact binary symmetric spread core classification. Node.js, no dependencies.
function verifyBinarySymplecticFive() {
  const assert=(x,m)=>{if(!x)throw Error(m||"assertion")};
  const S=Array.from({length:8},(_,i)=>i), rank1=new Set([1,4,7]), non=new Set([2,3,5,6]), ker={1:2,4:1,7:3};
  function* perm(a){if(!a.length){yield [];return;}for(let i=0;i<a.length;i++)for(const p of perm(a.filter((_,j)=>i!==j)))yield [a[i],...p]}
  const dot=(a,b)=>{let x=a&b; x^=x>>1;return x&1};
  const mv=(a,x)=>((a&1)*(x&1)^((a>>1)&1)*(x>>1))|((((a>>1)&1)*(x&1)^((a>>2)&1)*(x>>1))<<1);
  const inverse=(a,x)=>[0,1,2,3].find(y=>mv(a,y)===x);
  const pairs=S.flatMap(a=>S.filter(b=>b<a).map(b=>[a,b]));
  const good=p=>pairs.every(([a,b])=>!rank1.has(a^b)||!rank1.has(p[a]^p[b]));
  const P=[...perm(S.slice(1))].map(p=>[0,...p]).filter(good);
  const p=[0,2,1,3,5,7,4,6], rs=[1,4,7];
  const aut=[...perm(rs)].map(r=>S.map(a=>((a^(a>>1))&1?r[0]:0)^(((a>>2)^(a>>1))&1?r[1]:0)^((a>>1)&1?r[2]:0)));
  const orbit=new Set(aut.flatMap(q=>aut.map(r=>S.map(a=>q[p[r[a]]]).join(","))));
  assert(P.length===18&&orbit.size===18&&P.every(x=>orbit.has(x.join(","))),"permutation orbit");
  const valid=[];
  for(let n=0;n<4**7;n++){const u=S.map(a=>a===0?0:(n>>(2*(a-1)))&3);if(pairs.every(([a,b])=>!rank1.has(a^b)||dot(u[a]^u[b],ker[a^b])===1))valid.push(u);}
  const reps=[],left=new Map(valid.map(u=>[u.join(","),u]));
  while(left.size){const u=left.values().next().value;reps.push(u);for(let x=0;x<4;x++)left.delete(S.map(a=>u[a]^mv(a,x)).join(","));}
  assert(valid.length===8&&reps.length===2,"linear lift choices");
  const match=pairs.filter(([a,b])=>non.has(a^b)&&non.has(p[a]^p[b]));
  assert(match.length===4&&new Set(match.flat()).size===8,"remaining matching");
  const ij=[]; for(let i=0;i<5;i++)for(let j=i;j<5;j++)ij.push([i,j]);
  const key=(i,j)=>ij.findIndex(([a,b])=>a===Math.min(i,j)&&b===Math.max(i,j));
  const pack=(a,c,u,v,b,B=0)=>[a&1,(a>>1)&1,B&1,(B>>1)&1,u&1,(a>>2)&1,(B>>2)&1,(B>>3)&1,u>>1,c&1,(c>>1)&1,v&1,(c>>2)&1,v>>1,b].reduce((z,x,i)=>z|(x<<i),0);
  const rank=new Uint8Array(1<<15);
  for(let m=0;m<rank.length;m++){let basis=Array(5).fill(0),r=0;for(let j=0;j<5;j++){let v=0;for(let i=0;i<5;i++)v|=((m>>key(i,j))&1)<<i;while(v){const b=31-Math.clz32(v);if(basis[b])v^=basis[b];else{basis[b]=v;r++;break;}}}rank[m]=r;}
  const dm=Array.from({length:5},(_,i)=>1<<key(i,i)).reduce((a,b)=>a|b,0), ds=Array.from({length:1<<15},(_,i)=>i).filter(i=>(i&dm)===i);
  const ex=[];for(let B=0;B<16;B++)if(((B&1)*((B>>3)&1))^(((B>>1)&1)*((B>>2)&1)))for(let a of S)for(let c of S)for(let u=0;u<4;u++)for(let v=0;v<4;v++)for(let b=0;b<2;b++)ex.push(pack(a,c,u,v,b,B));
  assert(ex.length===12288,"all invertible cross blocks");
  let bad=0,goodCount=0,nodes=0,witness=null;
  for(const u of reps)for(const vr of reps){const v=S.map(a=>vr[p[a]]);for(let flags=0;flags<8;flags++){const b=Array(8).fill(-1);b[0]=0;let j=0;for(const [a,z] of match){if(b[z]<0)b[z]=(flags>>j++)&1;b[a]=b[z]^1^dot(u[a]^u[z],inverse(a^z,u[a]^u[z]))^dot(v[a]^v[z],inverse(p[a]^p[z],v[a]^v[z]));}assert(j===3&&b.every(x=>x>=0),"b assignment");
    const low=S.map(a=>pack(a,p[a],u[a],v[a],b[a]));assert(pairs.every(([a,b])=>rank[low[a]^low[b]]===5),"low core rank");
    const additive=low.every(a=>low.every(b=>low.includes(a^b)));
    const ext=ex.filter(m=>low.every(l=>rank[m^l]===5));
    const present=new Set(low.map(m=>m&dm));assert(present.size===8,"low diagonals");
    const groups=ds.filter(d=>!present.has(d)).map(d=>ext.filter(m=>(m&dm)===d));
    const hist=[0,0,0];for(let g of groups){assert(g.length<=2);hist[g.length]++;}
    if(!additive){assert(ext.length===24&&hist.join(",")==="8,8,8","nonadditive missing");bad++;continue;}
    assert(ext.length===32&&hist.join(",")==="0,16,8","additive groups");
    const completions=[];let local=0;
    function rec(g,chosen){local++;if(!g.length){completions.push([...low,...chosen]);return;}let i=0;for(let j=1;j<g.length;j++)if(g[j].length<g[i].length)i=j;for(let m of g[i]){const rest=g.filter((_,j)=>j!==i).map(h=>h.filter(n=>rank[n^m]===5));if(rest.every(h=>h.length))rec(rest,[...chosen,m]);}}
    rec(groups,[]);assert(completions.length===1&&local===25,"unique completion");const full=completions[0];
    assert(full.length===32&&full.every((a,i)=>full.slice(0,i).every(b=>rank[a^b]===5))&&full.every(a=>full.every(b=>full.includes(a^b))),"full spread and linearity");
    goodCount++;nodes+=local;if(!witness)witness=full;
  }}
  assert(bad===16&&goodCount===16&&nodes===400,"aggregate classification");
  return {permutations:P.length,permutationOrbits:1,liftChoices:valid.length,liftOrbits:reps.length,normalizedCores:bad+goodCount,nonadditiveRejected:bad,uniqueAdditiveCompletions:goodCount,cliqueNodes:nodes,witness};
}
console.log(JSON.stringify(verifyBinarySymplecticFive(),null,2));

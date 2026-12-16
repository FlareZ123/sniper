// Deterministic noncrossing-star lemma replay. Node.js, no dependencies.
function replay(){
  const assert=(x,m)=>{if(!x)throw Error(m)};
  let seed=0x6a09e667;
  const rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296};
  const pick=n=>Math.floor(rand()*n);
  const pairs=a=>a.flatMap((x,i)=>a.slice(i+1).map(y=>[x,y]));
  const cross=(a,b,c,d)=>new Set([a,b,c,d]).size===4&&
    ((Math.min(a,b)<c&&c<Math.max(a,b))!==(Math.min(a,b)<d&&d<Math.max(a,b)));
  function solve(n,groups,checkHalf=true){
    const adj=Array.from({length:n},()=>[]),groupEdges=[];
    for(const g of groups){
      const es=g.slice(1).map(x=>[g[0],x]);groupEdges.push(es);
      for(const [a,b] of es){adj[a].push(b);adj[b].push(a)}
    }
    const color=new Array(n).fill(-1),comp=new Array(n).fill(-1),parts=[];
    for(let i=0;i<n;i++)if(color[i]<0){
      const id=parts.length,Q=[i];color[i]=0;comp[i]=id;
      for(let j=0;j<Q.length;j++)for(const u of adj[Q[j]])if(color[u]<0){
        color[u]=1-color[Q[j]];comp[u]=id;Q.push(u)
      }
      parts.push(Q.sort((a,b)=>a-b));
    }
    const gs=parts.map(()=>[]);for(const g of groups)gs[comp[g[0]]].push(g);
    const keep=[],chosenSize=[],sums=[];
    for(let ci=0;ci<parts.length;ci++){
      const vs=parts[ci],k=vs.length,gg=gs[ci],del=new Set();
      if(k===1){keep.push(vs[0]);chosenSize.push(1);sums.push(0);continue}
      const s=vs.filter((a,j)=>gg.some(g=>g.includes(a)&&g.includes(vs[(j+1)%k]))).length;
      const E=gg.reduce((a,g)=>a+2*g.length-3,0);
      assert(E<=k-3+s,"triangulation edge budget");
      const beta=gg.reduce((a,g)=>a+g.length-1,0)-k+1;
      const mono=gg.filter(g=>g.every(x=>color[x]===color[g[0]])).length;
      assert(mono<=beta,"monochromatic group budget");
      for(const g of gg){const seen=new Set();for(const x of g){if(seen.has(color[x]))del.add(x);else seen.add(color[x])}}
      assert(del.size<=s-2,"component deletion budget");
      const I=[0,1].map(c=>vs.filter(x=>color[x]===c&&!del.has(x)));
      const best=I[I[0].length>=I[1].length?0:1];
      assert(2*best.length>=k-s+2,"component inequality");
      keep.push(...best);chosenSize.push(best.length);sums.push(s);
    }
    assert(groups.every(g=>g.filter(x=>keep.includes(x)).length<=1),"conflict");
    if(checkHalf)assert(2*keep.length>=n+2,"half plus one");
    return {keep,parts,sums};
  }
  let models=0,small=0,maxRank=0,high=0,connectedChecks=0;
  for(let trial=0;trial<10000;trial++){
    const n=2+pick(49),noAdjacent=trial%5!==0,groups=[],edges=[];
    for(let i=0;i<60;i++){
      const k=2+pick(Math.max(1,Math.floor(n/2)-1));
      const g=[...new Set(Array.from({length:k},()=>pick(n)))].sort((a,b)=>a-b);
      if(g.length<2)continue;
      if(noAdjacent&&pairs(g).some(([a,b])=>Math.abs(a-b)===1||Math.abs(a-b)===n-1))continue;
      if(groups.some(h=>g.filter(x=>h.includes(x)).length>=2))continue;
      const es=pairs(g);
      if(edges.some(old=>old.some(([a,b])=>es.some(([c,d])=>cross(a,b,c,d)))))continue;
      groups.push(g);edges.push(es);
    }
    const out=solve(n,groups,noAdjacent);
    models++;if(!noAdjacent)connectedChecks++;
    const rank=Math.max(0,...groups.map(g=>g.length));maxRank=Math.max(maxRank,rank);high+=Number(rank>=8);
    if(n<=13){
      let alpha=0;
      for(let mask=0;mask<(1<<n);mask++){
        if(groups.some(g=>g.filter(x=>(mask>>x)&1).length>1))continue;
        alpha=Math.max(alpha,mask.toString(2).replaceAll("0","").length);
      }
      assert(alpha>=out.keep.length,"exact alpha");if(noAdjacent)assert(2*alpha>=n+2,"exact half");
      small++;
    }
  }
  for(let n=4;n<=200;n+=2){
    const group=Array.from({length:n/2},(_,i)=>2*i);
    const out=solve(n,[group]);
    assert(out.keep.length===n/2+1,"sharp alternating star");
    models++;high+=Number(group.length>=8);maxRank=Math.max(maxRank,group.length);
  }
  return {models,small,connectedChecks,high,maxRank,status:"PASS"};
}
if(typeof module!=="undefined"&&module.exports){module.exports={replay};if(require.main===module)console.log(replay())}

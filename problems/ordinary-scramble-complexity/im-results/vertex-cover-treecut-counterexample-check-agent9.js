// Exact finite check of the vertex-cover tree-cut duality counterexample.
function vertexCoverTreecutCheck(){
 const gadgets=[[1,[2]],[1,[3]],[3,[4]],[1,[0,3]],[2,[1,3]],[2,[1]],[0,[5]],[0,[4,5]],[1,[0,3]],[3,[2,4]]],n=6,N=1<<n,full=N-1;
 const sizes=Array(n).fill(0),edges=[];for(const [c,L] of gadgets){sizes[c]++;for(const l of L){sizes[l]++;edges.push([c,l])}}
 const pop=x=>x.toString(2).replaceAll("0","").length;
 const sz=Array.from({length:N},(_,s)=>sizes.reduce((a,m,i)=>a+(s&(1<<i)?m:0),0));
 const cap=Array.from({length:N},(_,s)=>edges.filter(([u,v])=>Boolean(s&(1<<u))!==Boolean(s&(1<<v))).length);
 const memo=new Map([[0,[[]]]]);
 function part(mask){if(memo.has(mask))return memo.get(mask);const x=mask&-mask,out=[];for(const p of part(mask^x)){out.push([x,...p]);for(let i=0;i<p.length;i++){const q=p.slice();q[i]|=x;out.push(q)}}memo.set(mask,out);return out}
 const all=[];for(let D=0;D<N;D++)for(const p of part(full^D)){
  const charge=sz[D]+gadgets.filter(([c,L])=>!(D&(1<<c))&&L.some(l=>!(D&(1<<l))&&!p.some(s=>(s&(1<<c))&&(s&(1<<l))))).length;
  all.push({D,p,charge});
 }
 const out=[];
 for(const k of [7,8,9]){
  const low=all.filter(x=>x.charge<k),cheap=Array.from({length:N-2},(_,i)=>i+1).filter(s=>cap[s]<k);
  const fixed=cheap.filter(s=>sz[s]<k);
  const pairs=cheap.filter(s=>(s&1)&&!fixed.includes(s)&&!fixed.includes(full^s));
  let feasible=0;
  if(!fixed.some(s=>fixed.includes(full^s)))for(let b=0;b<2**pairs.length;b++){
   const F=[...fixed,...pairs.map((s,i)=>b&(1<<i)?s:full^s)];
   if(!low.some(({p})=>p.every(s=>F.some(t=>(s&t)===s))))feasible++;
  }
  const choices=Array.from({length:N},()=>[]);
  for(const {D,p,charge} of low)if(p.every(s=>cap[s]<k)){
   if(!p.includes(full))choices[full].push({D,ch:p,charge});
   for(const outside of p){
    const U=full^outside,ch=p.filter(s=>s!==outside);
    if(U&&!ch.includes(U))choices[U].push({D,ch,charge});
   }
  }
  const good=new Uint8Array(N);
  for(let U=1;U<N;U++)if(U===full||cap[U]<k)good[U]=Number(choices[U].some(({ch})=>ch.every(s=>good[s])));
  out.push({k,lowPartitions:low.length,cheapCutPairs:cheap.length/2,freeOrientationBits:pairs.length,feasibleOrientations:feasible,treecutWidthBelowK:Boolean(good[full])});
 }
 if(out[0].feasibleOrientations!==2||out[1].feasibleOrientations!==0||out[1].treecutWidthBelowK||!out[2].treecutWidthBelowK)throw Error("unexpected result");
 return {bags:sizes,gadgets:gadgets.length,interbagEdges:edges.length,totalPartitionsWithCenter:all.length,out};
}
console.log(JSON.stringify(vertexCoverTreecutCheck(),null,2));

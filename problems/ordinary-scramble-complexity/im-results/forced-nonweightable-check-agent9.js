// Exact finite quotient partition/orientation checker for forced nonweightability.
function forcedOrientationCheck(){
 const labels=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];
 const edges=[];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if(labels[i].some(v=>labels[j].includes(v)))edges.push([i,j]);
 const star=Array.from({length:4},(_,j)=>labels.reduce((s,p,i)=>s+(p.includes(j)?1<<i:0),0));
 const cycle=star.map(s=>63^s);
 let partitions=[[1]];for(let v=1;v<6;v++){const next=[];for(const p of partitions){next.push([...p,1<<v]);for(let i=0;i<p.length;i++){const q=p.slice();q[i]|=1<<v;next.push(q);}}partitions=next;}
 const subsets=Array.from({length:62},(_,i)=>i+1),pop=s=>s.toString(2).replaceAll("0","").length;
 const out=[];
 for(const [r,s] of [[1,1],[1,2],[2,1],[2,3]]){
  const k=8*r+12*s,bagSize=4*r+6*s,cap=u=>edges.filter(([i,j])=>Boolean(u&(1<<i))!==Boolean(u&(1<<j))).length*(r+2*s);
  const pData=partitions.map(cells=>{const base=edges.filter(([i,j])=>!cells.some(c=>(c&(1<<i))&&(c&(1<<j)))).length;const tri=cycle.filter(t=>!cells.some(c=>(t&c)===t)).length;return {cells,base,tri,cost:r*base+3*s*tri};});
  const starCost=Math.min(...pData.filter(p=>p.cells.every(c=>star.some(t=>(t&c)===c))).map(p=>p.cost));
  if(starCost!==k)throw Error("star cost");
  const counts=[];
  for(const order of [k,k+1]){
   const cheap=subsets.filter(u=>cap(u)<order),pairs=cheap.filter(u=>u&1);
   const fixedForbidden=cheap.filter(u=>pop(u)*bagSize<order);
   const variablePairs=pairs.filter(u=>!fixedForbidden.includes(u)&&!fixedForbidden.includes(63^u));
   const fixed=pairs.flatMap(u=>fixedForbidden.includes(u)?[u]:fixedForbidden.includes(63^u)?[63^u]:[]);
   if(fixedForbidden.some(u=>fixedForbidden.includes(63^u)))throw Error("both shores forced");
   const low=pData.filter(p=>p.cost<order);
   let count=0,targetCount=0,tested=0;
   for(let mask=0;mask<2**variablePairs.length;mask++){
    tested++;
    const forbidden=fixed.concat(variablePairs.map((u,i)=>mask&(1<<i)?u:63^u));
    const covered=new Uint8Array(64);for(const f of forbidden)for(let t=f;t;t=(t-1)&f)covered[t]=1;
    if(low.some(p=>p.cells.every(c=>covered[c])))continue;
    count++;if(star.every(t=>forbidden.includes(t))&&edges.every(([i,j])=>forbidden.includes((1<<i)|(1<<j))))targetCount++;
   }
   if(order===k&&(count!==1||targetCount!==1))throw Error("not uniquely forced");
   if(order===k+1&&count!==0)throw Error("larger order not excluded");
   counts.push({order,cheapCutPairs:pairs.length,unforcedVariables:variablePairs.length,partitions:partitions.length,lowPartitions:low.length,orientationsTested:tested,feasible:count});
  }
  out.push({r,s,k,bagSize,starCost,counts});
 }
 return out;
}
console.log(JSON.stringify(forcedOrientationCheck(),null,2));

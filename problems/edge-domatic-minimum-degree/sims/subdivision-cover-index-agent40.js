"use strict";
// Independent direct finite polychromatic constraint diagnostic.
function feasible(n, ranges, k) {
  if (ranges.some(r=>r.length<k)) return false;
  const assignment=new Int16Array(n).fill(-1), full=(1<<k)-1;
  const pop=x=>{let s=0;while(x){x&=x-1;s++}return s};
  function solve(used) {
    const allowed=Array(n).fill(full); let incomplete=false;
    for(const range of ranges) {
      let mask=0, unknown=[];
      for(const i of range) if(assignment[i]<0) unknown.push(i);else mask|=1<<assignment[i];
      let missing=full^mask, count=pop(missing);
      if(count>unknown.length)return false;
      if(count){incomplete=true;if(count===unknown.length) for(const i of unknown)allowed[i]&=missing}
    }
    if(!incomplete)return true;
    let chosen=-1, opts=0, best=1e9, bestdeg=-1;
    for(let i=0;i<n;i++)if(assignment[i]<0){
      const o=allowed[i]&((1<<Math.min(k,used+1))-1), c=pop(o);
      const deg=ranges.filter(r=>r.includes(i)).length;
      if(c<best||(c===best&&deg>bestdeg)){best=c;bestdeg=deg;chosen=i;opts=o;}
    }
    if(chosen<0||!opts)return false;
    for(let c=0;c<k;c++)if(opts&(1<<c)){assignment[chosen]=c;if(solve(Math.max(used,c+1))){assignment[chosen]=-1;return true}assignment[chosen]=-1}
    return false;
  }
  return solve(0);
}
function examine(n,edges) {
  const inc=Array.from({length:n},()=>[]), half=Array.from({length:n},()=>[]);
  for(let i=0;i<edges.length;i++)for(let j=0;j<2;j++){let v=edges[i][j];inc[v].push(i);half[v].push(2*i+j);}
  const delta=Math.min(...inc.map(a=>a.length));if(!delta)return null;
  const open=[];
  for(let i=0;i<edges.length;i++)for(let j=0;j<2;j++)open.push([...half[edges[i][j]].filter(x=>x!==2*i+j),2*i+1-j]);
  let x=0,y=0;
  for(let k=delta;k>=1;k--)if(feasible(edges.length,inc,k)){x=k;break}
  for(let k=delta;k>=1;k--)if(feasible(2*edges.length,open,k)){y=k;break}
  if(x!==y)throw Error(JSON.stringify({n,edges,x,y}));return {x,y};
}
const hist={}, tally={simple:0,multigraph:0};
for(let n=2;n<=5;n++){
  let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
  const m=n<=4?3:2;
  for(let s=1;s<m**pairs.length;s++){
    let t=s,edges=[];for(let p of pairs){let c=t%m;t=Math.floor(t/m);for(let z=0;z<c;z++)edges.push(p)}
    let r=examine(n,edges);if(r){let typ=edges.length===new Set(edges.map(e=>e.join(","))).size?"simple":"multigraph";tally[typ]++;hist[r.x]=(hist[r.x]||0)+1;}
  }
}
console.log(JSON.stringify({tally,hist}));

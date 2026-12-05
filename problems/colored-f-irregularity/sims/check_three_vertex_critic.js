"use strict";
// Exact integer diagnostic; all values within Number safe integer range.
function check(a,literal=false) {
  const m=13*a+89,n=8*m+3,d=Array.from({length:13},(_,t)=>8*a+7+8*t);
  const groups=[[10,11,12],[5,6,7,8,9,10,11,12]];
  let left=d.slice();
  for(const g of groups)for(const t of g)left[t]--;
  for(let j=2;j<=m;j++){
    const g=Array.from({length:13},(_,t)=>t).sort((x,y)=>left[y]-left[x]||x-y).slice(0,8);
    if(g.some(t=>left[t]<=0))throw Error("negative residual");
    for(const t of g)left[t]--;
    groups.push(g);
  }
  if(left.some(x=>x!==0))throw Error("row marginal");
  const main=Array.from({length:m+1},(_,i)=>8*i+3),D=main.concat(d);
  const centers=D.map(x=>x*(x-1)/2);
  let base=main.reduce((s,x)=>s+x-1,0),leaves=[];
  for(let j=0;j<=m;j++){
    for(const t of groups[j])leaves.push(base+d[t]-1);
    base-=main[j]-1;
  }
  if(leaves.length!==n||new Set(centers.concat(leaves)).size!==D.length+n||Math.min(...leaves,...centers)<=0)throw Error("collision/zero");
  if(literal){
    const rowAdj=Array.from({length:D.length},()=>[]),colAdj=[];
    for(let j=0;j<=m;j++)for(const t of groups[j]){
      const nb=Array.from({length:m-j+1},(_,i)=>j+i).concat(m+1+t),l=colAdj.length;
      colAdj.push(nb);
      for(const i of nb)rowAdj[i].push(l);
    }
    const deg=rowAdj.map(x=>x.length);
    if(deg.some((x,i)=>x!==D[i]))throw Error("literal degree");
    // Literal pair enumeration, one actual subgraph per unordered leaf pair.
    let actual=Array(D.length+n).fill(0);
    for(let i=0;i<rowAdj.length;i++){
      const row=rowAdj[i];
      for(let x=0;x<row.length;x++)for(let y=x+1;y<row.length;y++){
        actual[i]++;actual[D.length+row[x]]++;actual[D.length+row[y]]++;
      }
    }
    const expected=centers.concat(leaves);
    if(actual.some((x,i)=>x!==expected[i]))throw Error("literal count");
  }
  return {a,vertices:D.length+n,copies:centers.reduce((s,x)=>s+x,0)};
}
let count=0,vs=0;for(let a=3;a<=150;a++){const z=check(a);count++;vs+=z.vertices}
const exact=check(3,true);console.log(JSON.stringify({count,vs,exact}));

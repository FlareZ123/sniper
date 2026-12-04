// Independent exact integer shortest-path checks for the demand-graph realization theorem.
"use strict";
const assert=require("node:assert/strict");
function distances(n,edges,omitMarks){
 const d=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:Infinity));
 for(const [u,v,w,mark] of edges)if(!(mark&&omitMarks))d[u][v]=d[v][u]=Math.min(d[u][v],w);
 for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(d[i][k]+d[k][j]<d[i][j])d[i][j]=d[i][k]+d[k][j];
 return d;
}
function realize(signDelta,desired=null,base=null){
 const n=signDelta.length,B=Math.max(1,...signDelta.map(x=>Math.abs(x[1]))),L=base??(10*B+10);
 const edges=[[n,n+1,1,true],[n+2,n+3,1,true]];
 for(let i=0;i<n;i++){const [s,d]=signDelta[i];edges.push([i,n+(s&1),L+d,false],[i,n+2+((s>>1)&1),L,false]);}
 if(desired)for(let i=0;i<n;i++)for(let j=0;j<i;j++)if(!desired[i][j])edges.push([i,j,2*L-2*B-1,false]);
 const g=distances(n+4,edges,false),h=distances(n+4,edges,true);
 const actual=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>Number(g[i][j]<h[i][j])));
 return {actual,edges,g,h};
}
function chromatic(a){
 const n=a.length,c=Array(n).fill(-1);
 function rec(k,m){if(m===n)return true;let v=-1,best=-1;for(let i=0;i<n;i++)if(c[i]<0){let s=new Set(a[i].flatMap((b,j)=>b&&c[j]>=0?[c[j]]:[]));if(s.size>best){best=s.size;v=i;}}
  for(let col=0;col<k;col++)if(!a[v].some((b,j)=>b&&c[j]===col)){c[v]=col;if(rec(k,m+1))return true;c[v]=-1;}return false;
 }
 for(let k=1;k<=n;k++){c.fill(-1);if(rec(k,0))return k;}return 0;
}
function run(){
 const x=[[2,6],[0,4],[0,-4],[1,-6],[3,0],[2,-2],[1,2]];
 const compact=realize(x,null,7),a=compact.actual,cycle=[0,4,3,6,1,2,5];
 for(let i=0;i<7;i++)for(let j=0;j<7;j++){
   const k=Math.abs(cycle.indexOf(i)-cycle.indexOf(j));assert.equal(a[i][j],Number(i!==j&&k!==1&&k!==6));
 }
 assert.equal(chromatic(a),4);
 // Subdivide every clean weighted edge, preserving the two unit marks.
 let count=11;const unit=[];
 for(const [u,v,w,mark] of compact.edges){
  let z=u;for(let i=1;i<w;i++){unit.push([z,count,1,false]);z=count++;}
  unit.push([z,v,1,mark]);
 }
 assert.equal(count,95);
 const g=distances(count,unit,false),h=distances(count,unit,true);
 for(let i=0;i<7;i++)for(let j=0;j<7;j++){
  assert.equal(g[i][j],compact.g[i][j]);assert.equal(h[i][j],compact.h[i][j]);
 }
 // Generate finite rational vectors with nonzero coordinates. Strict negative dot
 // determines permissible edges; exact signDelta margin is ensured by scale.
 let state=1796390803;const rand=n=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n;};
 let tests=0,pairs=0;
 for(let trial=0;trial<1000;trial++){
  const n=3+rand(15),v=Array.from({length:n},()=>[1+rand(20),1+rand(20),rand(4)]);
  const actualVector=v.map(([a,b,s])=>[(s&1)?-a:a,(s&2)?-b:b]);
  const d=Array.from({length:n},()=>Array(n).fill(0));
  for(let i=0;i<n;i++)for(let j=0;j<i;j++)if(actualVector[i][0]*actualVector[j][0]+actualVector[i][1]*actualVector[j][1]<0&&rand(4)!==0)d[i][j]=d[j][i]=1;
  let scale=1,sd;
  while(true){sd=v.map(([a,b,s])=>[s,Math.round(-scale*Math.log(a/b))]);let ok=true;
   for(let i=0;i<n;i++)for(let j=0;j<i;j++)if(d[i][j]){const mask=sd[i][0]^sd[j][0],z=sd[i][1]+sd[j][1];if(!(mask===3||mask===1&&z<=-2||mask===2&&z>=2))ok=false;}
   if(ok)break;scale*=2;
  }
  assert.deepEqual(realize(sd,d).actual,d);tests++;pairs+=n*(n-1)/2;
 }
 return {rank2Witness:"complement C7",chromatic:4,weightedOrder:11,unweightedOrder:95,tests,pairs};
}
if(require.main===module)console.log(run());
module.exports={realize,distances,chromatic,run};

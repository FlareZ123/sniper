// Agent 15: exact deterministic linear menu optimizer; run node linear-bdf-agent15.js.
function select(a,k){
  if(a.length<=5)return a.slice().sort((x,y)=>x-y)[k];
  const m=[];for(let i=0;i<a.length;i+=5){const b=a.slice(i,i+5).sort((x,y)=>x-y);m.push(b[b.length>>1]);}
  const p=select(m,m.length>>1),lo=[],hi=[];let eq=0;
  for(const x of a){if(x<p)lo.push(x);else if(x>p)hi.push(x);else eq++;}
  if(k<lo.length)return select(lo,k);if(k<lo.length+eq)return p;return select(hi,k-lo.length-eq);
}

function options(row){return row.flatMap((w,j)=>w===null?[]:[[j-1,w]]);}

function optimize(rows,t){
  const menus=rows.map(options),slopes=[];let L=0,U=0,baseL=0,baseU=0;
  for(const a of menus){
    if(!a.length)return null;
    L+=a[0][0];U+=a[a.length-1][0];baseL+=a[0][1];baseU+=a[a.length-1][1];
    let h=a;
    if(a.length===3&&2*a[1][1]<=a[0][1]+a[2][1])h=[a[0],a[2]];
    for(let i=1;i<h.length;i++){const dy=h[i][0]-h[i-1][0],ds=2*(h[i][1]-h[i-1][1])/dy;for(let j=0;j<dy;j++)slopes.push(ds);}
  }
  if(t<L||t>U)return null;if(t===L)return baseL;if(t===U)return baseU;
  const lam2=select(slopes,slopes.length-(t-L)); // t-L-th largest
  let A=0,B=0,total=0,step1=false,minloss=Infinity;
  for(const a of menus){
    const vals=a.map(([y,w])=>[y,2*w-lam2*y]);
    const best=Math.max(...vals.map(v=>v[1]));
    const ties=vals.filter(v=>v[1]===best).map(v=>v[0]);
    A+=ties[0];B+=ties[ties.length-1];total+=best;
    if(ties.some(y=>(y-ties[0])%2!==0))step1=true;
    for(const [y,v] of vals)if((y-ties[0])%2!==0)minloss=Math.min(minloss,best-v);
  }
  if(!(A<=t&&t<=B))throw new Error("slope bracket failed");
  const loss=step1||(t-A)%2===0?0:minloss;
  if(loss===Infinity)return null;
  const z=total+lam2*t-loss;if(z%2!==0)throw new Error("integrality");
  return z/2;
}

function reference(rows,t){
  let a=new Map([[0,0]]);
  for(const row of rows){const b=new Map();for(const [s,v] of a)for(const [y,w] of options(row)){const q=s+y;b.set(q,Math.max(b.get(q)??-Infinity,v+w));}a=b;}
  return a.get(t)??null;
}

function treeGamma(adj,solver,weights=Array(adj.length).fill(1)){
  const n=adj.length;if(!n)return 0;let order=[0],pa=Array(n).fill(-1),D=Array(n);
  for(let i=0;i<order.length;i++){const v=order[i];for(const u of adj[v])if(u!==pa[v]){pa[u]=v;order.push(u);}}
  for(let i=n-1;i>=0;i--){const v=order[i],kids=adj[v].filter(u=>u!==pa[v]);let table=Array.from({length:3},()=>Array(3).fill(null));for(let x=-1;x<=1;x++){const rows=kids.map(u=>D[u][x+1]);for(let p=-1;p<=1;p++){const w=solver(rows,-p-x);if(w!==null)table[p+1][x+1]=weights[v]*x+w;}}D[v]=table;}
  return Math.max(...D[0][1].filter(w=>w!==null));
}

function graphFromParents(parents){let a=Array.from({length:parents.length+1},()=>[]);parents.forEach((p,i)=>{a[p].push(i+1);a[i+1].push(p);});return a;}

function brute(adj,weights){
  const n=adj.length;let best=-Infinity;
  for(let s=0;s<3**n;s++){let k=s,x=[];for(let i=0;i<n;i++){x.push(k%3-1);k=Math.floor(k/3);}if(adj.every((ns,v)=>x[v]+ns.reduce((z,u)=>z+x[u],0)===0))best=Math.max(best,x.reduce((z,y,i)=>z+y*weights[i],0));}
  return best;
}

function test(){
  function check(rows,t){const a=optimize(rows,t),b=reference(rows,t);if(a!==b)throw Error(JSON.stringify({rows,t,a,b}));}
  let menuCases=0,randomCases=0,treeCases=0,bruteCases=0,seed=0x9e3779b9;
  const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
  const types=[];for(const x of [null,-1,0])for(const y of [null,-1,0])for(const z of [null,-1,0])if([x,y,z].some(w=>w!==null))types.push([x,y,z]);
  for(const a of types)for(const b of types)for(const c of types)for(let t=-3;t<=3;t++){check([a,b,c],t);menuCases++;}
  for(let i=0;i<20000;i++){const d=rand(30),rows=Array.from({length:d},()=>Array.from({length:3},()=>rand(5)===0?null:rand(41)-20));check(rows,rand(2*d+1)-d);randomCases++;}
  for(let i=0;i<1000;i++){const n=1+rand(100),adj=graphFromParents(Array.from({length:n-1},(_,j)=>rand(j+1))),w=Array.from({length:n},()=>rand(21)-10);if(treeGamma(adj,optimize,w)!==treeGamma(adj,reference,w))throw Error("tree discrepancy");treeCases++;}
  for(let i=0;i<500;i++){const n=1+rand(8),adj=graphFromParents(Array.from({length:n-1},(_,j)=>rand(j+1))),w=Array.from({length:n},()=>rand(9)-4);if(treeGamma(adj,optimize,w)!==brute(adj,w))throw Error("brute discrepancy");bruteCases++;}
  for(const n of [100,1000,10000,50000]){const a=graphFromParents(Array(n-1).fill(0));if(treeGamma(a,optimize)!==0)throw Error("star");}
  return {menuCases,randomCases,treeCases,bruteCases,largeStars:[100,1000,10000,50000]};
}

if (require.main === module) console.log(JSON.stringify(test()));
module.exports={optimize,treeGamma};

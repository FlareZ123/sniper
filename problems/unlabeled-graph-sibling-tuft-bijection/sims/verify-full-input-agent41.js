// Agent 41: verify the complete adjacency-matrix input path.
// Default: all connected unlabeled graphs through order 7.
// Run with argument 8 to reproduce the extended order-8 census.
const B=require('./bounded-branch-codec-agent41.js');
const E=require('./split-tree-engine-agent41.js');
const A=require('./adjacency-involution-agent41.js');

function verifyFullInput(maxOrder=7,progress=()=>{}) {
  if(!Number.isInteger(maxOrder)||maxOrder<1)throw Error('positive integer order required');
  const base=[],augmentations=[];
  let parents=[],reconstructions=0,classes=0;
  function decompose(a) {
    const t=A.splitDecompositionTree(a);
    if(!B.eq(A.inputOrderedAccessibility(t),a))throw Error('input-labeled reconstruction failed');
    if(t.ns.reduce((s,u)=>s+u.adj.length,0)!==2*(t.ns.length-1))throw Error('not a tree');
    if(a.length>=3)for(let i=0;i<t.ns.length;i++) {
      const u=t.ns[i];if(u.type==='X')continue;
      if(u.adj.length<3)throw Error('bag degree below three');
      for(const j of u.adj) {
        const v=t.ns[j];
        if(u.type==='K'&&v.type==='K')throw Error('clique join remains');
        if(u.type==='S'&&v.type==='S'&&((u.center===j)!==(v.center===i)))throw Error('star join remains');
      }
    }
    reconstructions++;
    return a.length<3?['G',a.length]:E.graphCanon(t);
  }
  function verifyClass(g,n) {
    const h=E.exact(g),z=E.exact(h),st=E.graphStats(g),ht=E.graphStats(h);
    if(!B.eq(g,z)||st[0]!==ht[1]||st[1]!==ht[0])throw Error('exact involution failed');
    if(E.accessibility(h).length!==n)throw Error('weight changed');
    if(!B.eq(A.graphFromAdjacency(E.accessibility(h)),h))throw Error('output re-decomposition failed');
    if(n>=3) {
      const primes=x=>E.treeFromN(x[1]).ns.filter(u=>u.type==='P').map(u=>u.label).sort();
      if(!B.eq(primes(g),primes(h)))throw Error('prime label multiset changed');
    }
    classes++;
  }
  for(let n=1;n<=Math.min(6,maxOrder);n++) {
    const edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
    const unique=new Map();let connected=0;
    for(let mask=0;mask<2**edges.length;mask++) {
      const a=Array.from({length:n},()=>Array(n).fill(false));
      edges.forEach(([i,j],k)=>{if(Math.floor(mask/2**k)%2)a[i][j]=a[j][i]=true;});
      const seen=new Set([0]),queue=[0];
      for(let k=0;k<queue.length;k++)for(let j=0;j<n;j++)
        if(a[queue[k]][j]&&!seen.has(j)){seen.add(j);queue.push(j);}
      if(seen.size!==n)continue;
      connected++;
      const g=decompose(a),key=B.code(g);
      if(unique.has(key))continue;
      verifyClass(g,n);unique.set(key,a);
    }
    const row={n,connectedLabeledGraphs:connected,connectedUnlabeledGraphs:unique.size};
    base.push(row);progress(row);parents=[...unique.values()];
  }
  for(let n=7;n<=maxOrder;n++) {
    const unique=new Map();let extensions=0;
    for(const p of parents)for(let mask=1;mask<2**(n-1);mask++) {
      const a=p.map((row,i)=>[...row,Boolean(Math.floor(mask/2**i)%2)]);
      a.push([...Array.from({length:n-1},(_,i)=>Boolean(Math.floor(mask/2**i)%2)),false]);
      extensions++;
      const g=decompose(a),key=B.code(g);
      if(unique.has(key))continue;
      verifyClass(g,n);unique.set(key,a);
    }
    const row={n,parentClasses:parents.length,extensions,connectedUnlabeledGraphs:unique.size};
    augmentations.push(row);progress(row);parents=[...unique.values()];
  }
  return {maxOrder,base,augmentations,inputLabeledReconstructions:reconstructions,
    distinctUnlabeledGraphsMapped:classes,metrics:{...E.metrics}};
}
module.exports={verifyFullInput};
if(require.main===module)console.log(JSON.stringify(verifyFullInput(Number(process.argv[2]||7)),null,2));

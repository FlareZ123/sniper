// Agent 41: full bi-point-determining / leafless-point-distinguishing map.
// Standard Node.js. The executable graph engine supports prime-free trees and
// C5/C6 prime labels; the manuscript's construction allows arbitrary prime labels.
const b=require('./bipoint-branch-codec-agent41.js');
const e=require('../../unlabeled-graph-sibling-tuft-bijection/sims/split-tree-engine-agent41.js');
const {X,K,H,E,P,code,W,eq,DB,BtoL,LtoB,ZBtoL,ZLtoB,enumerateB}=b;
const {NP,treeFromN,graphCanon,eta,etaInv,accessibility,enumerateGraphs}=e;
function right(r,forward) {
  if(r[1]==='DS')return r;
  if(r[1]==='DT') {
    if(forward)throw Error('B has no star defect');
    return ['R','Z',DB([['x'],['x']])];
  }
  if(r[1]==='Z') {
    const z=forward?ZBtoL(r[2]):ZLtoB(r[2]);
    return z[0]==='DELTA'?['R','DT']:['R','Z',z];
  }
  const n=r[2],f=forward?BtoL:LtoB;
  return ['R','P',NP(n[1],n[2].map(f))];
}
function auxiliary(q,forward) {
  if(q[1]==='XX')return q;
  const f=forward?BtoL:LtoB;
  return ['Q',q[1],f(q[2]),f(q[3])];
}
const cache=new Map(),metrics={calls:0,maxSteps:0,histogram:{}};
function transform(g,forward=true) {
  const key=String(forward)+':'+code(g);
  if(cache.has(key))return cache.get(key);
  let x=g,steps=0;
  while(true) {
    x=etaInv(right(eta(x,0,forward?1:0),forward),0,forward?0:1);
    steps++;
    if(x[0]==='G')break;
    x=auxiliary(x,!forward);
    if(steps>1000000)throw Error('test resource limit exceeded');
  }
  metrics.calls++;metrics.maxSteps=Math.max(metrics.maxSteps,steps);
  metrics.histogram[steps]=(metrics.histogram[steps]||0)+1;
  cache.set(key,x);return x;
}
function enumerateBGraphs(N,primeSizes=[]) {
  const branches=enumerateB(N,primeSizes),by=Array.from({length:N+1},()=>[]);
  for(let n=3;n<=N;n++) {
    const found=new Map(),put=n0=>{const g=graphCanon(treeFromN(n0));found.set(code(g),g);};
    for(const x of branches[n]) {
      if(x[0]==='K'&&x[1].length>=3)put(['NK',x[1]]);
      if(x[0]==='E'&&x[2].length>=2)put(['NS',x[1],x[2]]);
    }
    const prev=branches.slice(1,n).flat();
    for(const q of primeSizes) {
      function tuples(left,slots,xs) {
        if(slots===0){if(left===0)put(NP('C'+q,xs));return;}
        if(left<slots)return;
        for(const x of prev)if(W(x)<=left-slots+1)tuples(left-W(x),slots-1,[...xs,x]);
      }
      tuples(n,q,[]);
    }
    by[n]=[...found.values()];
  }
  return by;
}
function graphProperties(g) {
  const a=accessibility(g),n=a.length;
  const degrees=a.map(row=>row.filter(Boolean).length);
  const open=a.map(row=>row.map(x=>x?'1':'0').join(''));
  const closed=a.map((row,i)=>row.map((x,j)=>x||i===j?'1':'0').join(''));
  const edges=[];
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(a[i][j])edges.push([i,j]);
  return {n,degrees,edges,B:new Set(open).size===n&&new Set(closed).size===n,
    L:new Set(closed).size===n&&!degrees.includes(1)};
}
function verify() {
  const results=[];
  for(const [N,primes] of [[8,[]],[8,[5,6]]]) {
    const bg=enumerateBGraphs(N,primes),lg=enumerateGraphs(0,0,N,primes);
    let count=0;const rows=[];
    for(let n=3;n<=N;n++) {
      const target=new Set(lg[n].map(code)),seen=new Set();
      for(const g of bg[n]) {
        const input=graphProperties(g);if(!input.B)throw Error('input not B');
        const h=transform(g,true),back=transform(h,false),output=graphProperties(h);
        if(!output.L||output.n!==n||!eq(back,g)||!target.has(code(h)))
          throw Error('unrooted map failed '+code(g)+' => '+code(h)+' => '+code(back));
        seen.add(code(h));count++;
      }
      if(seen.size!==target.size)throw Error('unrooted map not onto');
      rows.push({n,B:bg[n].length,L:lg[n].length});
    }
    results.push({N,primeLabels:primes.map(q=>'C'+q),count,rows});
  }
  const small=E(X,[X]);
  const p4=graphCanon(treeFromN(['NS',X,[X,small]])),c4=transform(p4,true);
  const expected=graphCanon(treeFromN(['NS',H([X,X]),[X,X]]));
  if(!eq(c4,expected))throw Error('P4 did not map to C4');
  const examples={P4_to_C4:{input:graphProperties(p4),output:graphProperties(c4),
    inputSplitTree:p4,outputSplitTree:c4}};
  for(const q of [5,6]) {
    const cycle=graphCanon(treeFromN(NP('C'+q,Array.from({length:q},()=>X))));
    if(!eq(transform(cycle,true),cycle))throw Error('prime cycle not fixed');
    examples['C'+q+'_fixed']=true;
  }
  return {status:'candidate implementation support; not independent persistent-identity review',
    exhaustive_classes:results,examples,metrics};
}
module.exports={right,auxiliary,transform,enumerateBGraphs,graphProperties,verify,metrics};
if(require.main===module)console.log(JSON.stringify(verify(),null,2));

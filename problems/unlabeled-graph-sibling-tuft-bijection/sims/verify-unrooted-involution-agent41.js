// Agent 41: execute the unrooted involution; not an equality-of-counts test.
// Run: node verify-unrooted-involution-agent41.js
const {code,eq}=require('./bounded-branch-codec-agent41.js');
const {enumerateGraphs,exact,beta,treeFromN,nodeAt,gamma,gammaInv,
  graphStats,splitStats,accessibility,metrics}=require('./split-tree-engine-agent41.js');

function verifyUnrooted() {
  const results=[];
  for(const [N,primes] of [[8,[]],[8,[5,6]]]) {
    const graphs=enumerateGraphs(N-1,N-1,N,primes),rows=[];
    let total=0,primeTotal=0,rootChecks=0,boundChecks=0;
    const primeLabels=g=>treeFromN(g[1]).ns.filter(u=>u.type==='P').map(u=>u.label).sort();
    for(let n=3;n<=N;n++) {
      let pg=0;const image=new Set();
      for(const g of graphs[n]) {
        const h=exact(g),z=exact(h),st=graphStats(g),ht=graphStats(h);
        if(!eq(st,splitStats(g))||!eq(ht,splitStats(h)))throw Error('graph/split statistics mismatch');
        if(!eq(z,g)||st[0]!==ht[1]||st[1]!==ht[0])
          throw Error('exact map failed '+code(g)+' -> '+code(h));
        if(accessibility(h).length!==n)throw Error('weight failure');
        if(!eq(primeLabels(g),primeLabels(h)))throw Error('prime labels changed');
        if(primeLabels(g).length){pg++;primeTotal++;}
        image.add(code(h));total++;
        const tr=treeFromN(g[1]);
        for(let v=0;v<tr.ns.length;v++)if(tr.ns[v].type!=='X') {
          const nr=nodeAt(tr,v);
          if(!eq(gamma(gammaInv(nr)),nr))throw Error('gamma N inverse');
          rootChecks++;
        }
        for(const [s,t] of [[0,1],[0,2],[1,2],[1,3],[2,3],[0,4]])if(st[0]<=s&&st[1]<=t) {
          const b=beta(g,s,t),bs=graphStats(b);
          if(bs[0]>t||bs[1]>s||!eq(beta(b,t,s),g))throw Error('bounded inverse failed');
          boundChecks++;
        }
      }
      if(image.size!==graphs[n].length)throw Error('unrooted map is not onto');
      rows.push({n,graphs:graphs[n].length,primeGraphs:pg});
    }
    results.push({N,primes,total,primeTotal,rootChecks,boundChecks,rows,metrics:{...metrics}});
  }
  return results;
}
module.exports={verifyUnrooted};
if(require.main===module)console.log(JSON.stringify(verifyUnrooted(),null,2));

// Agent 41: common-intersection fixed-point check for the B/L map.
const lib=require('../../unlabeled-graph-sibling-tuft-bijection/sims/bounded-branch-codec-agent41.js');
const reg=require('../../unlabeled-graph-sibling-tuft-bijection/sims/prime-label-registry-agent41.js');
const eng=require('../../unlabeled-graph-sibling-tuft-bijection/sims/split-tree-engine-agent41.js');
const branch=require('./bipoint-branch-codec-agent41.js');
const bij=require('./bipoint-unrooted-agent41.js');
const {X,K,H,E,P,code,eq}=lib;
function matrix(n,edges) {const a=Array.from({length:n},()=>Array(n).fill(false));for(const [i,j]of edges)a[i][j]=a[j][i]=true;return a;}
function verify() {
  let censusCommon=0,chainCases=0,branchCodeChecks=0,minN=Infinity,maxN=0;
  function check(g) {
    const p=bij.graphProperties(g);
    if(!p.B||!p.L)throw Error('not in common intersection');
    const first=eng.etaInv(bij.right(eng.eta(g,0,1),true),0,0);
    if(!eq(first,g)||!eq(bij.transform(g,true),g)||!eq(bij.transform(g,false),g))
      throw Error('common graph not fixed in one step');
    minN=Math.min(minN,p.n);maxN=Math.max(maxN,p.n);
  }
  const by=bij.enumerateBGraphs(8,[5,6]);
  for(let n=1;n<=8;n++)for(const g of by[n])if(bij.graphProperties(g).L) {
    if(n===1) {
      if(!eq(bij.transform(g,true),g))throw Error('K1 not fixed');
    } else check(g);
    censusCommon++;
  }
  const house=reg.registerPrimeAdjacency(matrix(5,[[0,1],[1,2],[2,3],[3,0],[1,4],[2,4]])).label;
  const gem=reg.registerPrimeAdjacency(matrix(5,[[0,1],[1,2],[2,3],[0,4],[1,4],[2,4],[3,4]])).label;
  const labels=['C5',house,gem];
  for(const left of labels)for(const right of labels)
    for(const rid of new Set(reg.primeLabel(right).rootedByPort.map(x=>x.label))) {
      const ri=reg.rootedPrimeLabel(rid),p=P(rid,ri.order.map(()=>X));
      const chains=[
        p,K([X,p]),H([X,p]),E(X,[p]),E(p,[X]),
        K([X,H([X,p])]),H([X,K([X,p])]),E(X,[K([X,p])]),
        K([X,E(X,[p])]),E(H([X,p]),[X]),E(X,[E(X,[p])]),
        K([X,H([X,K([X,p])])])
      ];
      for(const c of chains) {
        if(!eq(branch.FB(c),branch.FL(c)))throw Error('common branch codes differ');
        branchCodeChecks++;
        const ports=Array.from({length:5},()=>X);ports[0]=c;
        check(eng.graphCanon(eng.treeFromN(eng.NP(left,ports))));chainCases++;
      }
    }
  return {claim:'B/L map fixes B intersection L pointwise, in one primitive step',
    censusCommonThrough8:censusCommon,twoPrimeChainCases:chainCases,branchCodeChecks,
    minimumNontrivialOrder:minN,maximumOrder:maxN,
    primeLabels:['C5','house','gem'],includesNontransitivePrimePorts:true};
}
module.exports={verify};
if(require.main===module)console.log(JSON.stringify(verify(),null,2));

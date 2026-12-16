// Agent 50. Reproduce Issue #23 bounded master sample and all proof certificates.
// node replay_lift_agent50.js [certificate-output.json]
const fs=require("fs"),path=require("path"),L=require("./exact_lift_agent50.js"),M=require("./lift_master_agent50.js");
function tightReduce(m,N){
  const par=Array.from({length:243},(_,v)=>v);
  function root(v){while(par[v]!==v){par[v]=par[par[v]];v=par[v];}return v;}
  function merge(a,b){a=root(a);b=root(b);if(a===b)return false;par[b]=a;return true;}
  const triples=[];for(let w=0;w<243;w++)if(m[w]===0){
    const vs=N[w].filter(v=>m[v]>0),sum=vs.reduce((s,v)=>s+m[v],0);
    if(sum!==3)continue;
    if(vs.length===2)merge(vs[0],vs[1]);else if(vs.length===3)triples.push(vs);
  }
  while(true){
    let changed=false;const pairs=new Map();
    for(const t of triples){
      const a=t.map(root).sort((x,y)=>x-y);if(new Set(a).size!==3)return false;
      for(let j=0;j<3;j++){
        const key=a.filter((_,k)=>k!==j).join(",");
        if(pairs.has(key)){if(merge(a[j],pairs.get(key))){changed=true;break;}}
        else pairs.set(key,a[j]);
      }
      if(changed)break;
    }
    if(!changed)return true;
  }
}

function replay(fixtureText,nearText,L,M){
  const N=L.neighbors(),W=Array.from({length:243},(_,i)=>i),F=L.parseFixtures(fixtureText),near=nearText.trim().split(/\r?\n/).map(x=>x.trim().split(/\s+/).map(Number));
  function insist(b,s){if(!b)throw Error(s);}
  const cuts=[],seedStats=[];
  for(const {id,m} of F){
    const r=L.exactLift(m);insist(r.status==="unsat","fixture not refuted "+id);
    L.verifyUnsat(m,W,r.proof);const b=L.capCut(m,r.proof),c=M.minimalCut(m,r,L);
    cuts.push({id,...c});seedStats.push({id,nodes:r.nodes,rawW:b.W.length,minW:c.W.length,rawTerms:b.terms.length,minTerms:c.terms.length});
  }
  const {samples,attempts,types}=M.neighborhoodSample(F,near,N);
  let pruned=0,learned=0,passTight=0,exactNodes=0;
  const passFixtures=[];
  for(const x of samples){
    if(tightReduce(x.m,N)){
      passTight++;
      const r=L.exactLift(x.m);insist(r.status==="unsat","tight-pass not refuted");
      L.verifyUnsat(x.m,W,r.proof);
      passFixtures.push({origin:x.origin,m:x.m,proof:r.proof});
    }
    if(cuts.some(c=>L.rejects(c,x.m))){pruned++;continue;}
    const r=L.exactLift(x.m);insist(r.status==="unsat","sample not refuted");
    exactNodes+=r.nodes;const c=M.minimalCut(x.m,r,L);
    cuts.push({id:"learned-"+(++learned),...c});
  }
  for(const c of cuts)L.verifyUnsat(c.cap,c.W,c.proof);
  const controlNodes=[];for(const k of [0,2,3]){const C=[...near[k],[603,0,327,96][k]];
    for(let j=0;j<6;j++){
      const m=Array(243).fill(0);for(const x of C)m[M.projectWord(x,j)]++;
      insist(!cuts.some(c=>L.rejects(c,m)),"cut rejected control");
      const r=L.exactLift(m);insist(r.status==="sat"&&L.verifySat(m,W,r.masks),"positive control");
      controlNodes.push(r.nodes);
    }
  }
  const result={attempts,types,samples:samples.length,pruned,learned,passTight,exactNodes,controls:controlNodes.length,seedStats};
  insist(attempts===270670&&samples.length===278&&pruned===234&&learned===44&&passTight===12&&controlNodes.length===18,"count discrepancy");
  return {result,cuts,passFixtures};
}

if(require.main===module){const dir=path.join(__dirname,"..","im-results");const out=replay(fs.readFileSync(path.join(dir,"projection-supports.txt"),"utf8"),fs.readFileSync(path.join(dir,"near-covers.txt"),"utf8"),L,M);console.log(JSON.stringify(out.result,null,2));if(process.argv[2])fs.writeFileSync(process.argv[2],JSON.stringify({cuts:out.cuts,passFixtures:out.passFixtures}));}
module.exports={tightReduce,replay};

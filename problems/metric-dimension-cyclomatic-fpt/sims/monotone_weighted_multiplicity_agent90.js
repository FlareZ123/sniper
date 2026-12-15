// Agent 90 ordered monotone binary CSP with local choice multiplicities, derived from frozen solver.
// A rational input can be scaled to common-denominator BigInt costs.
function solveMonotoneWeighted(domains, relations, cost, audit=false, multiplicity=()=>1n) {
  const k=domains.length, stats={merges:0,states:0,maxRed:0,candidateAudits:0,blocksAudited:0,nontrivialRed:0};
  const zero=()=>({count:0n,best:null,nBest:0n,witness:[]});
  const one=()=>({count:1n,best:0n,nBest:1n,witness:[]});
  const fail=()=>({ ...zero(),stats });
  const chk=(b,m)=>{if(!b)throw Error(m)};
  for(const r of relations)if(r.vs.length===0&&!r.fn([]))return fail();
  const D=domains.map((d,i)=>d.filter(x=>relations.every(r=>r.vs.length!==1||r.vs[0]!==i||r.fn([x]))));
  if(D.some(d=>!d.length))return fail();
  if(!k)return {...one(),stats};
  const groups=Array.from({length:k},()=>Array.from({length:k},()=>[]));
  for(const r of relations)if(r.vs.length===2){
    let [i,j]=r.vs;chk(i!==j,"duplicate variable in binary condition");
    chk(r.dir.length===2&&r.dir.every(x=>Math.abs(x)===1),"bad monotonicity directions");
    let fn=r.fn,dir=r.dir;
    if(i>j){[i,j]=[j,i];fn=a=>r.fn([a[1],a[0]]);dir=[dir[1],dir[0]];}
    groups[i][j].push({fn,dir});
  }
  // Compatibility matrix prefix sums. Each individual relation is audited, independently of
  // compatibility, for monotonicity on the (possibly gapped) value domains.
  const matrix=Array.from({length:k},()=>Array(k).fill(null));
  for(let i=0;i<k;i++)for(let j=i+1;j<k;j++){
    const a=D[i],b=D[j],rs=groups[i][j];
    if(audit)for(const r of rs)for(let x=0;x<a.length;x++)for(let y=0;y<b.length;y++){
      if(!r.fn([a[x],b[y]]))continue;
      const xx=x+r.dir[0],yy=y+r.dir[1];
      if(xx>=0&&xx<a.length)chk(r.fn([a[xx],b[y]]),"nonmonotone first coordinate");
      if(yy>=0&&yy<b.length)chk(r.fn([a[x],b[yy]]),"nonmonotone second coordinate");
    }
    const p=Array.from({length:a.length+1},()=>Array(b.length+1).fill(0));
    for(let x=0;x<a.length;x++)for(let y=0;y<b.length;y++)
      p[x+1][y+1]=p[x][y+1]+p[x+1][y]-p[x][y]+(rs.every(r=>r.fn([a[x],b[y]]))?1:0);
    matrix[i][j]=p;
  }
  // Status: 0=empty, 1=complete, 2=mixed. Blocks are consecutive half-open index intervals.
  function status(A,B){
    if(A.col===B.col)return 0;
    if(A.col>B.col)[A,B]=[B,A];
    const p=matrix[A.col][B.col],z=p[A.h][B.h]-p[A.l][B.h]-p[A.h][B.l]+p[A.l][B.l];
    return z===0?0:z===(A.h-A.l)*(B.h-B.l)?1:2;
  }
  let nextId=0;
  let blocks=D.flatMap((a,col)=>a.map((_,l)=>({id:nextId++,col,l,h:l+1})));
  const b=4*(k-1),cap=16*(b+1)**2;
  function geometry(B){
    const map=new Map(B.map(x=>[x.id,x])),red=new Map(B.map(x=>[x.id,new Set()]));
    for(let i=0;i<B.length;i++)for(let j=i+1;j<B.length;j++)if(status(B[i],B[j])===2){
      red.get(B[i].id).add(B[j].id);red.get(B[j].id).add(B[i].id);
    }
    const deg=new Map(B.map(x=>[x.id,red.get(x.id).size]));
    const sum=[...deg.values()].reduce((s,d)=>s+d,0);
    chk(sum<=2*b*B.length,"mixed-zone total bound failed");
    stats.maxRed=Math.max(stats.maxRed,...deg.values());
    if(sum)stats.nontrivialRed++;
    chk(Math.max(0,...deg.values())<=cap,"red cap violated");
    return {map,red,deg};
  }
  const key=ids=>ids.slice().sort((a,b)=>a-b).join(",");
  function connectedStates(B,G){
    const seen=new Map();
    function visit(ids,cols){
      const ky=key(ids);if(seen.has(ky))return;
      seen.set(ky,ids);
      if(ids.length===k)return;
      const candidates=new Set();
      for(const id of ids)for(const v of G.red.get(id))candidates.add(v);
      for(const v of candidates)if(!cols.has(G.map.get(v).col)){
        const C=new Set(cols);C.add(G.map.get(v).col);visit(ids.concat(v),C);
      }
    }
    for(const A of B)visit([A.id],new Set([A.col]));
    stats.states+=seen.size;
    return seen;
  }
  function evaluate(ids,G,T){
    if(!ids.length)return one();
    const remain=new Set(ids), comps=[];
    while(remain.size){
      const root=remain.values().next().value,C=[root];remain.delete(root);
      for(let i=0;i<C.length;i++)for(const v of G.red.get(C[i]))if(remain.delete(v))C.push(v);
      comps.push(C);
    }
    for(let i=0;i<comps.length;i++)for(let j=i+1;j<comps.length;j++)
      for(const a of comps[i])for(const d of comps[j]){
        const s=status(G.map.get(a),G.map.get(d));chk(s!==2,"cross-component red edge");if(s===0)return zero();
      }
    let ans=one();
    for(const C of comps){
      const v=T.get(key(C));chk(v!==undefined,"missing connected state");
      if(v.count===0n)return zero();
      ans={count:ans.count*v.count,best:ans.best+v.best,nBest:ans.nBest*v.nBest,witness:ans.witness.concat(v.witness)};
    }
    return ans;
  }
  function disjointUnion(a,b){
    const count=a.count+b.count;
    if(a.best===null)return {...b,count};
    if(b.best===null)return {...a,count};
    if(a.best<b.best)return {...a,count};
    if(b.best<a.best)return {...b,count};
    return {...a,count,nBest:a.nBest+b.nBest};
  }
  let G=geometry(blocks),T=new Map();
  for(const A of blocks){const x=D[A.col][A.l],m=BigInt(multiplicity(A.col,x));chk(m>0n,"local multiplicity must be positive");T.set(key([A.id]),{count:m,best:BigInt(cost(A.col,x)),nBest:m,witness:[[A.col,x]]});}
  stats.states+=T.size;
  while(blocks.length>k){
    const candidates=[],increase=new Map(blocks.map(A=>[A.id,0]));
    let sumNew=0;
    for(let i=0;i+1<blocks.length;i++){
      const A=blocks[i],B=blocks[i+1];if(A.col!==B.col)continue;
      chk(A.h===B.l,"nonconsecutive block partition");
      const C={id:nextId,col:A.col,l:A.l,h:B.h};
      let newDeg=0,ok=true;
      for(const X of blocks)if(X.id!==A.id&&X.id!==B.id){
        const sa=status(X,A),sb=status(X,B),sc=status(X,C);
        const delta=(sc===2?1:0)-(sa===2?1:0)-(sb===2?1:0);
        chk(delta<=1,"outside degree increased by >1");
        if(delta>0){
          chk(sa!==2&&sb!==2&&sa!==sb&&sc===2,"bad increase structure");
          increase.set(X.id,increase.get(X.id)+1);
        }
        if(sc===2)newDeg++;
        if(G.deg.get(X.id)+delta>cap)ok=false;
      }
      sumNew+=newDeg; if(newDeg>cap)ok=false;
      candidates.push({i,A,B,C,ok,newDeg});
    }
    if(audit){
      chk(candidates.length===blocks.length-k,"candidate count");
      chk(sumNew<=4*b*blocks.length,"candidate union degree sum failed");
      for(const z of increase.values())chk(z<=b,"one-boundary increase bound failed");
      stats.candidateAudits+=candidates.length;stats.blocksAudited+=blocks.length;
    }
    const good=candidates.filter(x=>x.ok);chk(good.length>0,"no legal contraction");
    // Pick a legal merge with the largest resulting red degree, to stress mixed states.
    good.sort((a,b)=>b.newDeg-a.newDeg||a.i-b.i);
    const {i,A,B,C}=good[0];nextId++;
    const oldG=G,oldT=T;
    blocks=blocks.slice(0,i).concat(C,blocks.slice(i+2));
    G=geometry(blocks);T=new Map();
    for(const [ky,ids] of connectedStates(blocks,G)){
      if(!ids.includes(C.id)){
        chk(oldT.has(ky),"unchanged connected state missing");T.set(ky,oldT.get(ky));continue;
      }
      const a=evaluate(ids.map(x=>x===C.id?A.id:x),oldG,oldT);
      const b=evaluate(ids.map(x=>x===C.id?B.id:x),oldG,oldT);
      T.set(ky,disjointUnion(a,b));
    }
    stats.merges++;
  }
  const ans=evaluate(blocks.map(A=>A.id),G,T);
  if(ans.count>0n){
    chk(ans.witness.length===k,"bad witness length");
    const W=Array(k);for(const [i,x] of ans.witness)W[i]=x;
    chk(relations.every(r=>r.fn(r.vs.map(i=>W[i]))),"invalid optimum witness");
    chk(W.reduce((s,x,i)=>s+BigInt(cost(i,x)),0n)===ans.best,"optimum witness cost mismatch");
    ans.witness=W;
  }
  return {...ans,stats};
}

function runWeightedMonotoneRegression(){
  let seed=0x5c73815f;
  const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
  const check=(b,m)=>{if(!b)throw Error(m)};
  const stats={trials:0,feasible:0,infeasible:0,assignments:0,optima:0,merges:0,states:0,maxRed:0,candidateAudits:0,blocksAudited:0,nontrivialRed:0};
  function trial(D,relations,weights){
    const cost=(i,x)=>weights[i].get(x);
    let count=0n,best=null,nBest=0n,visits=0;
    const W=[];
    function rec(i){
      if(i===D.length){
        visits++;
        if(!relations.every(r=>r.fn(r.vs.map(j=>W[j]))))return;
        count++;const z=W.reduce((s,x,j)=>s+BigInt(cost(j,x)),0n);
        if(best===null||z<best){best=z;nBest=1n}else if(z===best)nBest++;
        return;
      }
      for(const x of D[i]){W.push(x);rec(i+1);W.pop()}
    }
    rec(0);
    const got=solveMonotoneWeighted(D,relations,cost,true);
    check(got.count===count&&got.best===best&&got.nBest===nBest,`weighted/count mismatch trial ${stats.trials}`);
    stats.trials++;stats.feasible+=count>0n?1:0;stats.infeasible+=count===0n?1:0;
    stats.assignments+=visits;stats.optima+=Number(nBest);
    for(const [x,v] of Object.entries(got.stats))stats[x]=x==="maxRed"?Math.max(stats[x],v):stats[x]+v;
  }
  for(let t=0;t<330;t++){
    const k=2+rand(4),D=Array.from({length:k},()=>Array.from({length:2+rand(5)},(_,i)=>i*3+rand(2)));
    const W=D.map(d=>d[rand(d.length)]),rel=[],weights=D.map(d=>new Map(d.map(x=>[x,BigInt(rand(9)-4)])));
    for(let i=0;i<k;i++)if(rand(4)===0){
      const allowed=new Set(D[i].filter(x=>rand(3)!==0||x===W[i]));
      rel.push({vs:[i],dir:[0],fn:([x])=>allowed.has(x)});
    }
    for(let i=0;i<k;i++)for(let j=i+1;j<k;j++){
      // Choose a random monotone staircase in each orientation. In 2/3 of trials
      // retain a designated satisfying assignment, while other trials can be inconsistent.
      for(const di of [-1,1])for(const dj of [-1,1])if(rand(3)===0){
        const a=D[i],b=D[j],h=[];let z=b.length;
        for(let x=0;x<a.length;x++){z=rand(z+1);h.push(z)}
        const ii=x=>di>0?a.indexOf(x):a.length-1-a.indexOf(x);
        const jj=y=>dj>0?b.indexOf(y):b.length-1-b.indexOf(y);
        if(t%3!==0){const u=ii(W[i]),v=jj(W[j]);for(let x=u;x<h.length;x++)h[x]=Math.min(h[x],v)}
        const fn=([x,y])=>jj(y)>=h[ii(x)];
        // Half of the relations are supplied with reversed variable ordering.
        if(rand(2))rel.push({vs:[i,j],dir:[di,dj],fn});
        else rel.push({vs:[j,i],dir:[dj,di],fn:([y,x])=>fn([x,y])});
      }
    }
    trial(D,rel,weights);
  }
  // Dense mutually conflicting orientations: a compatibility matrix can be empty
  // although neither constituent is all-zero on the rectangle.
  for(let n=2;n<=13;n++){
    const D=[Array.from({length:n},(_,i)=>i),Array.from({length:n},(_,i)=>i)];
    trial(D,[{vs:[0,1],dir:[1,1],fn:([x,y])=>x+y>=n},
             {vs:[0,1],dir:[-1,-1],fn:([x,y])=>x+y<=n-1}],
          D.map(d=>new Map(d.map(x=>[x,BigInt(x%3)]))));
  }
  check(stats.feasible>0&&stats.infeasible>0&&stats.maxRed>=2&&stats.nontrivialRed>0,"insufficient coverage");
  return stats;
}

module.exports={solveMonotoneWeighted,runWeightedMonotoneRegression};
if(require.main===module) console.log(JSON.stringify(runWeightedMonotoneRegression(),null,2));

// Agent 23: arbitrary weighted DRS exact optimizer. Threshold SCC feasibility adapted from A90's solver; weighted cell optimization uses A90's ordered monotone CSP.
function createWeightedDRSSolver(lib,solveMonotoneWeighted){
"use strict";
const check=(b,m)=>{if(!b)throw Error(m)};
const range=(n)=>Array.from({length:n},(_,i)=>i);
const uniq=a=>[...new Set(a)];
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a};
const gcdN=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a};
function rational(v){
 const z=String(v);
 let a,b;
 if(/^\d+\/\d+$/.test(z)){[a,b]=z.split("/").map(BigInt)}
 else if(/^\d+(\.\d+)?$/.test(z)){const [i,f=""]=z.split(".");a=BigInt(i+f);b=10n**BigInt(f.length)}
 else throw Error("nonnegative rational cost required: "+z);
 check(b>0n,"zero cost denominator");const g=gcd(a,b);return [a/g,b/g];
}
function costString(a,b){const g=gcd(a,b);a/=g;b/=g;return b===1n?a.toString():a+"/"+b}
function isDRS(D,S){
 if(D.length<=1)return true;if(S.length<2)return false;
 const seen=new Set(),r=S[0];
 for(let v=0;v<D.length;v++){const k=S.slice(1).map(s=>D[v][s]-D[v][r]).join(",");if(seen.has(k))return false;seen.add(k)}
 return true;
}
function threshold(domains,relations){
 const k=domains.length,Ds=domains.map(a=>a.slice()),bin=[];
 for(const q of relations){
  if(q.vs.length===0){if(!q.fn([]))return null}
  else if(q.vs.length===1){const i=q.vs[0];Ds[i]=Ds[i].filter(x=>q.fn([x]));if(!Ds[i].length)return null}
  else{check(q.vs.length===2&&q.dir.every(d=>Math.abs(d)===1),"bad threshold relation");bin.push(q)}
 }
 if(Ds.some(d=>!d.length))return null;
 let count=0;const T=Ds.map(d=>Array.from({length:d.length+1},()=>++count));
 const G=Array.from({length:2*count},()=>[]),R=G.map(()=>[]);
 const id=l=>2*(Math.abs(l)-1)+(l<0?1:0);
 function add(u,v){G[u].push(v);R[v].push(u)}
 function clause(a,b){add(id(-a),id(b));add(id(-b),id(a))}
 for(let i=0;i<k;i++){
  clause(T[i][0],T[i][0]);clause(-T[i][Ds[i].length],-T[i][Ds[i].length]);
  for(let j=0;j<Ds[i].length;j++)clause(-T[i][j+1],T[i][j]);
 }
 // Only maximal forbidden rectangles are necessary. For each first-domain
 // value choose the extreme false second-domain index in its helpful order.
 for(const q of bin){
  const [i,j]=q.vs,A=Ds[i],B=Ds[j],[di,dj]=q.dir;
  for(let a=0;a<A.length;a++){
   let l=0,h=B.length;
   const val=z=>B[dj>0?z:B.length-1-z];
   while(l<h){const mid=(l+h)>>1;if(q.fn([A[a],val(mid)]))h=mid;else l=mid+1}
   if(l===0)continue;
   const b=dj>0?l-1:B.length-l;
   clause(di>0?T[i][a+1]:-T[i][a],dj>0?T[j][b+1]:-T[j][b]);
  }
 }
 const seen=new Uint8Array(G.length),order=[];
 for(let s=0;s<G.length;s++)if(!seen[s]){
  seen[s]=1;const stack=[[s,0]];
  while(stack.length){const a=stack[stack.length-1],v=a[0];if(a[1]===G[v].length){order.push(v);stack.pop();continue}
   const w=G[v][a[1]++];if(!seen[w]){seen[w]=1;stack.push([w,0])}}
 }
 const comp=new Int32Array(G.length);comp.fill(-1);let label=0;
 for(let a=order.length-1;a>=0;a--){const s=order[a];if(comp[s]>=0)continue;const stack=[s];comp[s]=label;
  for(let z=0;z<stack.length;z++)for(const w of R[stack[z]])if(comp[w]<0){comp[w]=label;stack.push(w)}
  label++;
 }
 for(let i=1;i<=count;i++)if(comp[id(i)]===comp[id(-i)])return null;
 const W=Ds.map((D,i)=>{let j=0;while(j+1<D.length&&comp[id(T[i][j+1])]>comp[id(-T[i][j+1])])j++;return D[j]});
 check(relations.every(q=>q.fn(q.vs.map(i=>W[i]))),"invalid threshold witness");
 return W;
}
function form(terms,b){
 const map=new Map();for(const [i,a] of terms)if(a)map.set(i,(map.get(i)||0)+a);
 return {terms:[...map].filter(z=>z[1]).sort((a,b)=>a[0]-b[0]),b};
}
function evaluate(F,W){return F.terms.reduce((s,[i,a])=>s+a*W[i],F.b)}
function relation(F,sign,strict){
 // sign*F <= 0 or <0.
 return {vs:F.terms.map(z=>z[0]),dir:F.terms.map(z=>-Math.sign(sign*z[1])),fn:A=>{
  const x=sign*F.terms.reduce((s,z,i)=>s+z[1]*A[i],F.b);return strict?x<0:x<=0;
 }};
}
function signRelations(F,s){return s===0?[relation(F,1,false),relation(F,-1,false)]:[relation(F,s<0?1:-1,true)]}
function makeComparisons(M,slots,domains,cache,stats){
 const out=new Map(),constant=[-1,0,0];
 function add(f,g){
  let b=f[2]-g[2];const terms=[];
  for(const [z,sgn] of [[f,1],[g,-1]])if(z[0]>=0&&z[1]){
   const d=domains[z[0]];
   if(d.length===1)b+=sgn*z[1]*d[0];else terms.push([z[0],sgn*z[1]]);
  }
  let F=form(terms,b);if(!F.terms.length)return;
  let lo=F.b,hi=F.b;
  for(const [i,a] of F.terms){const d=domains[i],x=a*d[0],y=a*d[d.length-1];lo+=Math.min(x,y);hi+=Math.max(x,y)}
  if(lo>0||hi<0||lo===hi)return;
  let g0=Math.abs(F.b);for(const [,a] of F.terms)g0=gcdN(g0,a);check(g0>0,"zero form");
  const sign=Math.sign(F.terms[0][1]);F={terms:F.terms.map(([i,a])=>[i,a*sign/g0]),b:F.b*sign/g0};
  out.set(JSON.stringify(F),F);
 }
 for(let j=0;j<M.Q.length;j++){
  const Q=M.Q[j],all=[];let impossible=false;
  for(let i=0;i<slots.length;i++){
   const v=slots[i],key=[j,v.type,v.parity].join(",");
   if(!cache.has(key))cache.set(key,lib.localPieces(M,Q,v.mt,v.parity));
   // Drop route pieces that cannot hit a static scenario point for any
   // value of this slot. This is a polynomial unary preprocessing.
   const ps=cache.get(key).filter(p=>domains[i].some(w=>{
    if(p.unary.some(([a,b])=>a*w+b>0))return false;
    const L=Math.max(...p.low.map(([a,b])=>a*w+b)),H=Math.min(...p.high.map(([a,b])=>a*w+b));
    return L<=H&&Q.X.some(([x,y])=>Math.max(x,L)<=Math.min(y,H));
   }));
   if(!ps.length){impossible=true;break}
   all.push(ps);
  }
  if(impossible){stats.skippedScenarios++;continue}
  const E=new Map();
  function endpoint(i,a,b){if(a===0)i=-1;const x=[i,a,b];E.set(x.join(","),x)}
  for(const [a,b] of Q.X){endpoint(-1,0,a);endpoint(-1,0,b)}
  for(let i=0;i<all.length;i++)for(const p of all[i]){
   for(const [a,b] of p.unary)add([i,a,b],constant);
   for(const [a,b] of p.low.concat(p.high))endpoint(i,a,b);
  }
  const es=[...E.values()];for(let i=0;i<es.length;i++)for(let j=i+1;j<es.length;j++)add(es[i],es[j]);
 }
 const cmp=[...out.values()].sort((a,b)=>a.terms.length-b.terms.length||Math.abs(a.b)-Math.abs(b.b)||JSON.stringify(a).localeCompare(JSON.stringify(b)));
 stats.hyperplanes+=cmp.length;stats.maxHyperplanes=Math.max(stats.maxHyperplanes,cmp.length);return cmp;
}
function solve(input){
 const {n,edges}=input;check(Number.isSafeInteger(n)&&n>=1,"invalid n");
 const {G,D}=lib.graph(n,edges),costs=input.costs||range(n).map(()=>1),allow=input.allowed||range(n).map(()=>true);
 check(costs.length===n&&allow.length===n,"array length");
 const rats=costs.map(rational),den=rats.reduce((z,[a,b])=>z/gcd(z,b)*b,1n),cost=rats.map(([a,b])=>a*(den/b));
 const mandatory=uniq((input.mandatory||[]).concat(n>1?range(n).filter(v=>G[v].length===1):[])).sort((a,b)=>a-b);
 check(mandatory.every(v=>Number.isSafeInteger(v)&&v>=0&&v<n),"bad mandatory index");
 const countWanted=input.count!==false&&cost.every((w,v)=>!allow[v]||w>0n);
 const stats={rank:edges.length-n+1,core:0,seedCases:0,maxTau:0,guesses:0,prunedGuesses:0,hyperplanes:0,maxHyperplanes:0,prefixes:0,thresholdCalls:0,signCells:0,feasibleCells:0,weightedCalls:0,weightedStates:0,weightedMerges:0,skippedScenarios:0,greedySize:0};
 let best=null,ways=0n,witness=null;
 function result(){return best===null?{feasible:false,cost:null,marks:[],count:countWanted?"0":null,stats}:{feasible:true,cost:costString(best,den),marks:witness.slice().sort((a,b)=>a-b),count:countWanted?ways.toString():null,stats}}
 const total=S=>S.reduce((a,v)=>a+cost[v],0n);
 function update(S,w,m){if(best===null||w<best){best=w;witness=S;ways=m}else if(w===best){ways+=m;if(!witness)witness=S}}
 const canBeat=w=>best===null||w<best||(countWanted&&w===best);
 if(mandatory.some(v=>!allow[v]))return result();
 if(n===1||stats.rank===0){check(isDRS(D,mandatory),"tree leaf reduction");update(mandatory,total(mandatory),1n);return result()}
 const deg=G.map(a=>a.length),live=G.map(()=>true),queue=range(n).filter(v=>deg[v]<2);
 for(let i=0;i<queue.length;i++){const v=queue[i];if(!live[v])continue;live[v]=false;for(const w of G[v])if(live[w]&&--deg[w]===1)queue.push(w)}
 const core=range(n).filter(v=>live[v]),index=new Map(core.map((v,i)=>[v,i])),root=G.map(()=>-1),q=core.slice();stats.core=core.length;
 for(const v of core)root[v]=index.get(v);
 for(let i=0;i<q.length;i++)for(const w of G[q[i]])if(root[w]<0){root[w]=root[q[i]];q.push(w)}
 check(root.every(v=>v>=0),"core projection missing");
 const Cedges=edges.filter(([u,v])=>live[u]&&live[v]).map(([u,v])=>[index.get(u),index.get(v)]);
 const A=uniq(mandatory.map(v=>root[v])).sort((a,b)=>a-b),AS=new Set(A);
 const eligible=range(core.length).filter(v=>allow[core[v]]&&!AS.has(v));
 const coreCost=v=>cost[core[v]],base=total(mandatory);
 const full=mandatory.concat(eligible.map(v=>core[v]));
 if(!isDRS(D,full))return result();
 if(isDRS(D,mandatory)){update(mandatory,base,1n);return result()}
 // Feasible incumbent: greedily remove expensive optional core marks. This
 // never contributes to exact count, which is accumulated only from cells.
 let inc=full.slice();
 for(const v of eligible.slice().sort((a,b)=>coreCost(a)>coreCost(b)?-1:coreCost(a)<coreCost(b)?1:a-b)){
  const s=inc.filter(x=>x!==core[v]);if(isDRS(D,s))inc=s;
 }
 update(inc,total(inc),0n);stats.greedySize=inc.length-mandatory.length;
 // Use two fixed anchors whenever possible. With no compulsory projections
 // guess the first two selected vertices; with one, guess the least extra.
 // These polynomial seed guesses are disjoint for counting and refine tau.
 const seeds=[];
 if(A.length>=2)seeds.push({r:A[0],added:[],after:-1});
 else if(A.length===1)for(const v of eligible)seeds.push({r:A[0],added:[v],after:v});
 else for(let i=0;i<eligible.length;i++)for(let j=i+1;j<eligible.length;j++)seeds.push({r:eligible[i],added:[eligible[i],eligible[j]],after:eligible[j]});
 seeds.sort((a,b)=>{const x=a.added.reduce((s,v)=>s+coreCost(v),0n),y=b.added.reduce((s,v)=>s+coreCost(v),0n);return x<y?-1:x>y?1:a.r-b.r});
 for(const seed of seeds){
  const anchors=A.concat(seed.added),S0=mandatory.concat(seed.added.map(v=>core[v])),base0=total(S0);
  if(!canBeat(base0))continue;
  const M=lib.model(core.length,Cedges,seed.r,anchors,!!input.audit);stats.seedCases++;stats.maxTau=Math.max(stats.maxTau,M.tau);
  if(lib.literal(M,anchors)){update(S0,base0,1n);continue}
  const available=new Set(eligible.filter(v=>v>seed.after&&!seed.added.includes(v)));
  if(!lib.literal(M,anchors.concat([...available])))continue;
  const types=[];
  for(let v=0;v<M.n;v++)if(M.loc[v].thread<0&&available.has(v))types.push({mt:{thread:-1,branch:v},variants:[{parity:0,D:[0],V:new Map([[0,v]])}],cap:1});
  for(let j=0;j<M.paths.length;j++){
   const vars=[];for(const p of [0,1]){
    const V=new Map();
    for(let s=1;s+1<M.paths[j].length;s++)if(s%2===p&&available.has(M.paths[j][s]))V.set((s-p)/2,M.paths[j][s]);
    if(V.size)vars.push({parity:p,D:[...V.keys()],V});
   }
   if(vars.length)types.push({mt:{thread:j},variants:vars,cap:vars.reduce((s,v)=>s+v.D.length,0)});
  }
  for(let i=0;i<types.length;i++)for(const v of types[i].variants){v.type=i;v.mt=types[i].mt;v.min=v.D.reduce((z,w)=>z===null||coreCost(v.V.get(w))<z?coreCost(v.V.get(w)):z,null)}
  const cheap=[...available].map(coreCost).sort((a,b)=>a<b?-1:a>b?1:0),prefix=[0n];
  for(const w of cheap)prefix.push(prefix.at(-1)+w);
  const maxJ=Math.min(available.size,40*(stats.rank+1)),cache=new Map();
  function process(slots,low){
   stats.guesses++;
   if(!canBeat(base0+low)){stats.prunedGuesses++;return}
   const domains=slots.map(v=>v.D),rels=[];
   for(let i=1;i<slots.length;i++)if(slots[i-1].type===slots[i].type){
    const p=slots[i-1].parity,q=slots[i].parity;
    rels.push(relation(form([[i-1,2],[i,-2]],p-q),1,true));
   }
   const cw=(i,w)=>coreCost(slots[i].V.get(w));
   const markers=W=>anchors.concat(W.map((w,i)=>slots[i].V.get(w)));
   stats.thresholdCalls++;const W0=threshold(domains,rels);if(W0===null){stats.prunedGuesses++;return}
   const cmp=makeComparisons(M,slots,domains,cache,stats),stack=[{i:0,R:rels,W:W0}];
   while(stack.length){
    if(!canBeat(base0+low))break;
    const z=stack.pop();
    if(z.i===cmp.length){
     stats.signCells++;const yes=lib.literal(M,markers(z.W));
     if(input.audit)check(yes===lib.scenariosResolve(M,markers(z.W)),"scenario/literal mismatch at sign cell");
     if(!yes)continue;stats.feasibleCells++;
     stats.weightedCalls++;const opt=solveMonotoneWeighted(domains,z.R,cw,!!input.audit);
     check(opt.best!==null,"nonempty cell rejected by optimizer");stats.weightedStates+=opt.stats.states;stats.weightedMerges+=opt.stats.merges;
     check(lib.literal(M,markers(opt.witness)),"sign-cell feasibility not invariant");
     const s=S0.concat(opt.witness.map((w,i)=>core[slots[i].V.get(w)]));
     check(uniq(s).length===s.length&&isDRS(D,s),"bad original DRS witness");
     update(s,base0+opt.best,opt.nBest);
     continue;
    }
    const F=cmp[z.i],cur=Math.sign(evaluate(F,z.W));
    // Push other signs first so the already known representative is used
    // promptly; no Cartesian enumeration of optional coordinates occurs.
    for(const s of [-1,0,1].filter(s=>s!==cur).concat(cur)){
     stats.prefixes++;const R=z.R.concat(signRelations(F,s));let W=z.W;
     if(s!==cur){stats.thresholdCalls++;W=threshold(domains,R)}
     if(W!==null)stack.push({i:z.i+1,R,W});
    }
   }
  }
  for(let j=1;j<=maxJ;j++){
   if(!canBeat(base0+prefix[j]))break;
   const slots=[],used=types.map(()=>0);
   function dfs(start,low){
    if(!canBeat(base0+low)){stats.prunedGuesses++;return}
    if(slots.length===j){process(slots.slice(),low);return}
    let cap=0;for(let i=start;i<types.length;i++)cap+=types[i].cap-used[i];if(cap<j-slots.length)return;
    for(let i=start;i<types.length;i++)if(used[i]<types[i].cap){
     used[i]++;for(const v of types[i].variants){slots.push(v);dfs(i,low+v.min);slots.pop()}used[i]--;
    }
   }
   dfs(0,0n);
  }
 }
 check(best!==null&&isDRS(D,witness)&&witness.every(v=>allow[v])&&mandatory.every(v=>witness.includes(v)),"bad final witness");
 if(countWanted)check(ways>0n,"positive-cost incumbent never counted");
 return result();
}
return {solveWeightedDRS:solve,threshold,isDRS,rational,costString,gcd};
}
function weightedRegression(lib,solveMonotoneWeighted){
 const {solveWeightedDRS:solve,isDRS,rational,costString,gcd,threshold}=createWeightedDRSSolver(lib,solveMonotoneWeighted);
 let seed=0x9c5e87;const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
 const check=(b,m)=>{if(!b)throw Error(m)};
 const range=n=>Array.from({length:n},(_,i)=>i);
 const stats={cases:0,subsets:0,positive:0,zero:0,impossible:0,rational:0,mandatory:0,whitelist:0,maxTau:0,signCells:0,prefixes:0,weightedCalls:0,weightedStates:0,weightedMerges:0,thresholdTrials:0};
 for(let trial=0;trial<100;trial++){
  const k=1+rand(4),D=range(k).map(()=>range(1+rand(5)).map(i=>3*i+rand(2))),R=[];
  for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let z=0;z<2;z++){
   const a=rand(2)?1:-1,b=rand(2)?1:-1,c=rand(12)-6;
   R.push({vs:[i,j],dir:[a,b],fn:([x,y])=>a*x+b*y>=c});
  }
  const w=[],brute=i=>i===k?(R.every(r=>r.fn(r.vs.map(j=>w[j])))?w.slice():null):D[i].map(x=>{w[i]=x;return brute(i+1)}).find(x=>x!==null&&x!==undefined)||null;
  const actual=threshold(D,R),want=brute(0);check((actual===null)===(want===null),"threshold mismatch");stats.thresholdTrials++;
 }
 function trial(n,edges,costs,allowed,mandatory=[]){
  const {D}=lib.graph(n,edges),r=costs.map(rational),den=r.reduce((z,[a,b])=>z/gcd(z,b)*b,1n),C=r.map(([a,b])=>a*(den/b)),positive=C.every((a,v)=>!allowed[v]||a>0n);
  let best=null,count=0n;
  for(let mask=0;mask<2**n;mask++){
   const S=range(n).filter(v=>mask&(2**v));stats.subsets++;
   if(!S.every(v=>allowed[v])||!mandatory.every(v=>S.includes(v))||!isDRS(D,S))continue;
   const z=S.reduce((s,v)=>s+C[v],0n);if(best===null||z<best){best=z;count=1n}else if(z===best)count++;
  }
  const a=solve({n,edges,costs,allowed,mandatory,audit:true});
  check(a.feasible===(best!==null)&&a.cost===(best===null?null:costString(best,den))&&(!positive||a.count===count.toString()),"weighted mismatch "+JSON.stringify({n,edges,costs,allowed,mandatory,best:best?.toString(),count:count.toString(),a}));
  stats.cases++;stats.positive+=positive?1:0;stats.zero+=positive?0:1;stats.impossible+=best===null?1:0;
  stats.rational+=r.some(z=>z[1]>1n)?1:0;stats.mandatory+=mandatory.length?1:0;stats.whitelist+=allowed.some(x=>!x)?1:0;
  for(const key of ["signCells","prefixes","weightedCalls","weightedStates","weightedMerges"])stats[key]+=a.stats[key];
  stats.maxTau=Math.max(stats.maxTau,a.stats.maxTau);
 }
 trial(1,[],["0"],[true]);trial(2,[[0,1]],["1/2","3/4"],[true,true]);
 for(let t=0;t<42;t++){
  const n=3+rand(5),edges=range(n-1).map(i=>[i+1,rand(i+1)]),seen=new Set(edges.map(([a,b])=>[Math.min(a,b),Math.max(a,b)].join(",")));
  for(let j=0;j<1+rand(4);j++){let a=rand(n),b=rand(n);if(a===b)continue;const key=[Math.min(a,b),Math.max(a,b)].join(",");if(!seen.has(key)){seen.add(key);edges.push([a,b])}}
  for(let k=0;k<2;k++){
   const costs=range(n).map(i=>k===0?String(1+rand(5)):t%3===0?rand(4)+"/"+(1+rand(4)):String(1+rand(3)));
   const allowed=range(n).map(()=>k===0||rand(5)>0),mandatory=t%4===0?[rand(n)]:[];
   trial(n,edges,costs,allowed,mandatory);
  }
 }
 for(let n=3;n<=8;n++){
  const E=range(n).map(i=>[i,(i+1)%n]);trial(n,E,range(n).map(i=>1+i%3),range(n).map(()=>true));
  trial(n,E,range(n).map(()=>1),range(n).map(()=>true),[0]);
 }
 // Long cycle with antipodal compulsory leaves. For an even cycle these two
 // fixed projections leave mirror pairs; each one extra non-antipodal mark
 // resolves all pairs. Test arbitrary alternating costs and exact ties.
 const L=40,n=L+2,E=range(L).map(i=>[i,(i+1)%L]).concat([[0,L],[L/2,L+1]]),costs=range(n).map(i=>i>=L?2:(i%3===1?1:5));
 const a=solve({n,edges:E,costs,audit:true});
 const ties=range(L).filter(i=>i!==0&&i!==L/2&&costs[i]===1).length;
 check(a.feasible&&a.cost==="5"&&a.count===String(ties)&&a.stats.maxTau===0,"long zero-cover cycle mismatch "+JSON.stringify(a));
 stats.longCase={n,ties,signCells:a.stats.signCells,prefixes:a.stats.prefixes};
 return stats;
}
const lib=require('./drs_flat_core_agent23.js');
const {solveMonotoneWeighted}=require('./monotone_weighted_multiplicity_agent90.js');
const api=createWeightedDRSSolver(lib,solveMonotoneWeighted);
module.exports={...api,regression:()=>weightedRegression(lib,solveMonotoneWeighted)};
if(require.main===module){if(process.argv.includes('--regression'))console.log(JSON.stringify(module.exports.regression(),null,2));else{let data='';process.stdin.on('data',x=>data+=x);process.stdin.on('end',()=>console.log(JSON.stringify(api.solveWeightedDRS(JSON.parse(data)),null,2)));}}

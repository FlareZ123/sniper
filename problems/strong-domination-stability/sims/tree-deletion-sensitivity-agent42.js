"use strict";
/* Agent 42. Run with Node.js; optional maximum census order 1..15, default 13.
 * forestDeletionProfile supports arbitrary finite vertex costs.
 * forestSensitivity returns unweighted exact stability and a minimum witness.
 * All degree comparisons use residual ordinary graph degrees, not costs.
 */

function forestDeletionProfile(adj,costs=adj.map(()=>1)){
  const n=adj.length,arcs=[],inc=Array.from({length:n},()=>[]);
  for(let u=0;u<n;u++)for(const v of adj[u])if(u<v){const e=arcs.length;arcs.push([u,v],[v,u]);inc[u].push(e);inc[v].push(e+1);}
  const deg=inc.map(es=>es.length),parent=Array(n).fill(-1),comp=Array(n).fill(-1),order=[],roots=[];
  for(let r=0;r<n;r++)if(comp[r]<0){const id=roots.length;roots.push(r);comp[r]=id;const stack=[r];while(stack.length){const u=stack.pop();order.push(u);for(const e of inc[u]){const v=arcs[e][1];if(comp[v]<0){comp[v]=id;parent[v]=e^1;stack.push(v);}}}}
  if(arcs.length/2!==n-roots.length)throw Error("Input is not a forest");
  const msg=Array(arcs.length),termA=Array(arcs.length),termC=Array(arcs.length);
  function aggregate(u,d,excluded=-1){
    let sa=0,sc=0,p1=Infinity,p2=Infinity,e1=-1;
    for(const e of inc[u])if(e!==excluded){
      const v=arcs[e][1],[A,B,C]=msg[e^1];
      const a=Math.min(A,B,d>=deg[v]?C:Infinity),c=Math.min(A,B),p=deg[v]>=d?A-c:Infinity;
      termA[e]=a;termC[e]=c;sa+=a;sc+=c;
      if(p<p1){p2=p1;p1=p;e1=e;}else if(p<p2)p2=p;
    }
    function value(e=-1){const a=e<0?0:termA[e],c=e<0?0:termC[e],C=sc-c,p=e===e1?p2:p1;return[costs[u]+sa-a,C+p,C];}
    return{value};
  }
  for(let j=order.length-1;j>=0;j--){const u=order[j];if(parent[u]>=0)msg[parent[u]]=aggregate(u,deg[u],parent[u]).value();}
  const cg=Array(roots.length).fill(0);
  for(const u of order){const agg=aggregate(u,deg[u]);if(parent[u]<0){const[A,B]=agg.value();cg[comp[u]]=Math.min(A,B);}for(const e of inc[u])msg[e]=agg.value(e);}
  const gamma=cg.reduce((a,b)=>a+b,0),deleted=comp.map(id=>gamma-cg[id]);
  for(let u=0;u<n;u++){const agg=aggregate(u,deg[u]-1);for(const e of inc[u]){const[A,B]=agg.value(e),v=arcs[e][1];deleted[v]+=Math.min(A,B);}}
  return{gamma,deleted};
}

function forestSensitivity(adj){
  const r=forestDeletionProfile(adj),one=r.deleted.findIndex(x=>x!==r.gamma);
  if(one>=0)return{...r,stability:1,witness:[one]};
  const leaf=adj.findIndex(ns=>ns.length===1);
  return{...r,stability:leaf<0?Infinity:2,witness:leaf<0?null:[leaf,adj[leaf][0]]};
}

function treeMath(){
  const roots=new Map([[1,[[]]]]);
  function rooted(n){
    if(roots.has(n))return roots.get(n);
    const candidates=[];for(let s=1;s<n;s++)for(const t of rooted(s))candidates.push([s,t]);
    const ans=[];
    function rec(rem,lo,acc){if(rem===0){ans.push(acc.slice());return;}for(let j=lo;j<candidates.length;j++){const [s,t]=candidates[j];if(s>rem)break;acc.push(t);rec(rem-s,j,acc);acc.pop();}}
    rec(n-1,0,[]);roots.set(n,ans);return ans;
  }
  function adjacency(t){const a=[];function rec(x,p=-1){const i=a.length;a.push([]);if(p>=0){a[i].push(p);a[p].push(i);}for(const y of x)rec(y,i);}rec(t);return a;}
  function canon(a){function rec(v,p){return"("+a[v].filter(w=>w!==p).map(w=>rec(w,v)).sort().join("")+")";}return a.map((_,v)=>rec(v,-1)).sort()[0];}
  function gamma(a,deleted=0){const n=a.length,keep=a.map((_,i)=>!(deleted&(1<<i))),deg=a.map(ns=>ns.filter(i=>keep[i]).length),seen=new Set(),inf=n+1;
    function rec(v,p){seen.add(v);let sel=1,und=0,base=0,penalty=inf;
      for(const w of a[v])if(w!==p&&keep[w]){const [cs,cd,cu]=rec(w,v);sel+=Math.min(cs,cd,deg[v]>=deg[w]?cu:inf);und+=Math.min(cd,deg[w]<deg[v]?cs:inf);const b=Math.min(cs,cd);base+=b;if(deg[w]>=deg[v])penalty=Math.min(penalty,cs-b);}
      return[Math.min(sel,inf),Math.min(base+penalty,inf),Math.min(und,inf)];}
    let out=0;for(let v=0;v<n;v++)if(keep[v]&&!seen.has(v)){const [s,d]=rec(v,-1);out+=Math.min(s,d);}return out;
  }
  function popcount(x){let c=0;for(;x;x&=x-1)c++;return c;}
  function brute(a,deleted=0){const n=a.length,all=(1<<n)-1,kept=all^deleted,deg=a.map(ns=>ns.filter(w=>kept&(1<<w)).length);let best=n;
    for(let d=kept;;d=(d-1)&kept){const size=popcount(d);if(size<best){let ok=true;for(let v=0;v<n;v++)if((kept&(1<<v))&&!(d&(1<<v))&&!a[v].some(w=>(d&(1<<w))&&deg[w]>=deg[v])){ok=false;break;}if(ok)best=size;}if(d===0)break;}return best;
  }
  function* subsets(n,k,start=0,mask=0){if(!k){yield mask;return;}for(let v=start;v<=n-k;v++)yield*subsets(n,k-1,v+1,mask|(1<<v));}
  function run(n,{verify=false,maxk=n}={}){const seen=new Set(),hist={},examples={};let checks=0;for(const t of rooted(n)){const a=adjacency(t),key=canon(a);if(seen.has(key))continue;seen.add(key);const g=gamma(a);if(verify)for(let s=0;s<(1<<n);s++){if(gamma(a,s)!==brute(a,s))throw Error(JSON.stringify({a,s,gamma:gamma(a,s),brute:brute(a,s)}));checks++;}
    let st=maxk+1,mask=null,after=null;outer:for(let k=1;k<=maxk;k++)for(const s of subsets(n,k)){const g2=gamma(a,s);if(g2!==g){st=k;mask=s;after=g2;break outer;}}
    hist[st]=(hist[st]??0)+1;examples[st]??={a,gamma:g,deletion:mask,new_gamma:after};}
    return{n,rooted:rooted(n).length,trees:seen.size,hist,examples,checks};}
  return{rooted,adjacency,canon,gamma,brute,subsets,run,roots};
}

function bruteWeighted(a,costs,s=0){const n=a.length,all=(1<<n)-1,kept=all^s,deg=a.map(ns=>ns.filter(w=>kept&(1<<w)).length);let best=Infinity;for(let d=kept;;d=(d-1)&kept){let cost=0,ok=true;for(let v=0;v<n;v++)if(d&(1<<v))cost+=costs[v];else if((kept&(1<<v))&&!a[v].some(w=>(d&(1<<w))&&deg[w]>=deg[v]))ok=false;if(ok)best=Math.min(best,cost);if(d===0)break;}return best;}

function validate(maxOrder=13){
  if(!Number.isInteger(maxOrder)||maxOrder<1||maxOrder>15)throw Error("maxOrder must be 1..15");
  const tm=treeMath();let trees=0,singletons=0,bruteChecks=0,witnesses=0;const histogram={};
  for(let n=1;n<=maxOrder;n++){
    const seen=new Set();histogram[n]={};
    for(const t of tm.rooted(n)){
      const a=tm.adjacency(t),key=tm.canon(a);if(seen.has(key))continue;seen.add(key);
      const r=forestSensitivity(a),g=tm.gamma(a);trees++;
      if(r.gamma!==g)throw Error("Original mismatch "+key);
      for(let v=0;v<n;v++){
        if(r.deleted[v]!==tm.gamma(a,1<<v))throw Error("Deletion mismatch "+key+" "+v);
        singletons++;
        if(n<=8){if(r.deleted[v]!==tm.brute(a,1<<v))throw Error("Brute mismatch");bruteChecks++;}
      }
      const s=r.witness.reduce((z,v)=>z|(1<<v),0);
      if(tm.gamma(a,s)===g)throw Error("Bad witness");
      witnesses++;histogram[n][r.stability]=(histogram[n][r.stability]??0)+1;
    }
  }
  let seed=20261130;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
  let weightedForests=0,weightedValues=0;
  for(let n=1;n<=10;n++)for(let r=0;r<12;r++){
    const a=Array.from({length:n},()=>[]);for(let v=1;v<n;v++)if(rnd(4)!==0){const w=rnd(v);a[v].push(w);a[w].push(v);}
    const costs=a.map(()=>rnd(11)-5),ans=forestDeletionProfile(a,costs);
    if(ans.gamma!==bruteWeighted(a,costs))throw Error("Weighted original mismatch");weightedValues++;
    for(let v=0;v<n;v++){if(ans.deleted[v]!==bruteWeighted(a,costs,1<<v))throw Error("Weighted deletion mismatch");weightedValues++;}
    weightedForests++;
  }
  return{status:"PASS",maxOrder,trees,singletons,bruteChecks,witnesses,weightedForests,weightedValues,histogram};
}

if (typeof module !== "undefined") {
  module.exports={forestDeletionProfile,forestSensitivity,validate};
  if (require.main===module) console.log(JSON.stringify(validate(Number(process.argv[2]??13)),null,2));
}

// Exact shared-port overlap-run and deletion-mask regression; Node.js, no dependencies.
function run() {
 let seed=2315487;const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
 const bits=m=>{let a=[];while(m){let z=m&-m;a.push(31-Math.clz32(z));m^=z}return a};
 const pc=m=>bits(m).length;
 function choose(n,h,fn){function rec(i,h,m){if(!h){fn(m);return}for(let j=i;j<=n-h;j++)rec(j+1,h-1,m|(1<<j))}if(n>=h)rec(0,h,0)}
 function solve(clauses){
  let arr=[...clauses.values()],memo=new Set();
  function f(p,q){let key=p+":"+q;if(memo.has(key))return false;let best=null;
   for(let cs of arr){if(cs.some(c=>(p&c[0])===c[0]&&(q&c[1])===c[1]))continue;let av=cs.filter(c=>!(q&c[0])&&!(p&c[1]));if(!av.length){memo.add(key);return false}if(best===null||av.length<best.length)best=av;if(best.length===1)break}
   if(!best)return true;for(let c of best)if(f(p|c[0],q|c[1]))return true;memo.add(key);return false
  }return f(0n,0n)
 }
 function clauseCollector(cuts,all){
  const clauses=new Map(),cache=new Map();
  function cube(m){if(cache.has(m))return cache.get(m);let p=0n,q=0n;for(let i=0;i<cuts.length;i++){if(!(m&cuts[i]))q|=1n<<BigInt(i);else if(!(m&(all^cuts[i])))p|=1n<<BigInt(i)}let c=[p,q];cache.set(m,c);return c}
  return {clauses,add(ms){
   let cs=ms.map(cube);if(cs.some(c=>!c[0]&&!c[1]))return true;if(!cs.length)return false;
   cs=cs.filter((c,i)=>!cs.some((d,j)=>j!==i&&(d[0]&c[0])===d[0]&&(d[1]&c[1])===d[1]&&(d[0]!==c[0]||d[1]!==c[1]||j<i)));
   cs.sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:a[1]<b[1]?-1:a[1]>b[1]?1:0);clauses.set(cs.map(c=>c.join(":")).join(","),cs);return true
  }}
 }
 function graphOracle(C,G){
  const n=G.groups.length,k=C.k;if(n<k)return false;if(n>24||G.ng>24)throw Error("graph too large");
  const all=(1<<n)-1,gb=Array(G.ng).fill(0),nb=Array(n).fill(0);G.groups.forEach((g,v)=>gb[g]|=1<<v);
  for(let [u,v] of G.edges){nb[u]|=1<<v;nb[v]|=1<<u}
  let cuts=[];for(let s=1;s<(1<<(G.ng-1));s++){let m=0;for(let i=0;i<G.ng;i++)if(s&(1<<i))m|=gb[i];let c=0;for(let [u,v,w] of G.edges)if(((m>>>u)^(m>>>v))&1)c+=w;if(c<k)cuts.push(m)}
  const co=clauseCollector(cuts,all),R=(1<<C.a)-1;let fail=false;
  choose(n,k-1,H=>{if(fail)return;let rem=all^H,ms=[];while(rem){let m=rem&-rem,q=m;rem^=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let add=nb[u]&rem;rem^=add;q|=add;m|=add}if(m&R)ms.push(m)}if(!co.add(ms))fail=true});
  return !fail&&solve(co.clauses)
 }

 function make(k,a,s,forced){
  const edges=[],groups=Array.from({length:a},(_,i)=>i),paths=[];let ng=a;
  const V=g=>{let v=groups.length;groups.push(g);return v};
  for(let u=0;u<a;u++)for(let v=u+1;v<a;v++)if(rand(4)===0)edges.push([u,v,1+rand(k)]);
  let coreEdges=edges.slice();
  for(let i=0;i<s;i++){
   let len=forced&&i===0?7:1+rand(5),bags=[];
   for(let j=0;j<len;j++){
    const B=[];let count=forced&&i===0?2:1+rand(3);
    for(let q=0;q<count;q++)B.push(V(ng));ng++;bags.push(B);
    for(let u=0;u<B.length;u++)for(let v=u+1;v<B.length;v++)edges.push([B[u],B[v],k]);
   }
   let ls=[];
   for(let j=0;j<=len;j++){
    const L=j?bags[j-1]:Array.from({length:a},(_,z)=>z),R=j<len?bags[j]:Array.from({length:a},(_,z)=>z);
    const c=forced&&i===0?1:1+rand(k-1),E=[];
    for(let z=0;z<c;z++){
     // Forced overlap in interior runs separated by disjoint junctions.
     let u=forced&&i===0&&j>0?L[(j===2||j===5||j===7)?1:0]:L[rand(L.length)];
     let v=forced&&i===0&&j<len?R[0]:R[rand(R.length)];
     E.push([u,v,1]);
    }
    ls.push(E);edges.push(...E);
   }
   paths.push(ls);
  }
  return {C:{k,a,edges:coreEdges},G:{groups,edges,ng},paths};
 }
 function runs(C,paths){
  let ans=[];
  for(let ls of paths){
   let rr=[];
   for(let j=0;j<ls.length;j++){
    let L=ls[j],prev=j&&ls[j-1];
    let over=j&&prev.some(e=>L.some(f=>e[1]===f[0]));
    if(!over)rr.push([]);
    rr[rr.length-1].push(L);
   }
   ans.push(rr.map((ls,j)=>{
    let fixed=j===0||j===rr.length-1,vs=[...new Set(ls.flat(1).flatMap(e=>e.slice(0,2)).filter(v=>v>=C.a))];
    let cost=new Map();
    if(!fixed){
     for(let mask=0;mask<1<<vs.length;mask++){
      let H=new Set(vs.filter((_,i)=>mask>>i&1)),m=0;
      for(let t=0;t<ls.length;t++)if(ls[t].every(([u,v])=>H.has(u)||H.has(v)))m|=1<<t;
      let c=pc(mask);if(!cost.has(m)||c<cost.get(m))cost.set(m,c);
     }
    }
    return {fixed,ls,vs,cost:[...cost]};
   }));
  }
  return ans;
 }
 function clusterOracle(C,W){
  let n=C.a,links=[],end=[],modules=[],variables=[],fixed=[],tagSet=new Set(Array.from({length:C.a},(_,i)=>i));
  for(let rr of W){
   const ls=rr.flatMap(x=>x.ls),P={first:n,len:ls.length-1,es:[],ls:[]};n+=P.len;
   for(let j=0;j<ls.length;j++){
    const L=ls[j];
    if(j===0||j===ls.length-1)for(let [u,v,w] of L){
     let E=j===0?{t:u,v,g:P.first,w}:{t:v,v:u,g:P.first+P.len-1,w};end.push(E);P.es.push(E)
    }else{
     let E={u:P.first+j-1,v:P.first+j,c:L.reduce((s,e)=>s+e[2],0),id:links.length};links.push(E);P.ls.push(E);
    }
   }
   let j=0;
   for(let run of rr){
    let ids=[];
    for(let t=0;t<run.ls.length;t++,j++){
     let id=j===0||j===ls.length-1?-1:P.ls[j-1].id;
     ids.push(id);
     if(run.fixed&&id>=0)fixed.push({id,E:run.ls[t]});
    }
    if(run.fixed)for(let v of run.vs)tagSet.add(v);
    else variables.push({ids,cost:run.cost});
   }
   modules.push(P);
  }
  if(n>24||links.length>24)throw Error("word too large");
  const tags=[...tagSet],all=(1<<n)-1,R=(1<<C.a)-1,cuts=[];
  function cross(m,u,v){return ((m>>>u)^(m>>>v))&1}
  function cutRec(i,m,cap){
   if(cap>=C.k)return;
   if(i===modules.length){if(m&&m!==all)cuts.push(m);return}
   let P=modules[i],bagMask=((1<<P.len)-1)<<P.first,options=[[0,0],[bagMask,0]];
   for(let j=1;j<P.len;j++){let L=((1<<j)-1)<<P.first,c=P.ls[j-1].c;options.push([L,c],[bagMask^L,c])}
   for(let [s,c] of options){let z=m|s,w=cap+c;for(let E of P.es)if(cross(z,E.t,E.g))w+=E.w;cutRec(i+1,z,w)}
  }
  for(let m=0;m<(1<<(C.a-1));m++){let c=0;for(let [u,v,w] of C.edges)if(cross(m,u,v))c+=w;cutRec(0,m,c)}
  const co=clauseCollector(cuts,all);
  function patterns(tag,J){
   let nb=Array(n).fill(0);
   function join(u,v){nb[u]|=1<<v;nb[v]|=1<<u}
   for(let [u,v] of C.edges)join(u,v);
   for(let E of end)if(!tag.has(E.v))join(E.t,E.g);
   for(let L of links)if(!(J&(1<<L.id)))join(L.u,L.v);
   let ms=[];
   for(let X=1;X<=R;X++)if(bits(X).every(v=>!tag.has(v))){
    let allowed=(all^R)|X,m=X&-X,q=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let add=nb[u]&allowed&~m;q|=add;m|=add}
    if((m&R)===X)ms.push(m)
   }
   return co.add(ms)
  }
  function blocks(tag,i,J,budget){
   if(i===variables.length)return patterns(tag,J);
   let V=variables[i];for(let [mask,c] of V.cost)if(c<=budget){
    let j=J;for(let t of bits(mask))j|=1<<V.ids[t];
    if(!blocks(tag,i+1,j,budget-c))return false;
   }return true
  }
  let fail=false;
  for(let h=0;h<C.k;h++)choose(tags.length,h,m=>{
   if(fail)return;let tag=new Set(bits(m).map(i=>tags[i])),J=0;
   for(let {id,E} of fixed)if(E.every(([u,v])=>tag.has(u)||tag.has(v)))J|=1<<id;
   if(!blocks(tag,0,J,C.k-1-h))fail=true;
  });
  return !fail&&solve(co.clauses)
 }
 let comparisons=0,yes=0,no=0,overlap=0,varOverlap=0,discount=0,endOverlap=0,singleRun=0,subword=0,removed=0,forcedCases=0;
 for(let z=0;z<1200&&comparisons<260;z++){
  let forced=z%7===0,k=3+rand(3),a=2+rand(3),s=forced?1:1+rand(2);
  let {C,G,paths}=make(k,a,s,forced);
  if(G.groups.length>22)continue;
  const W=runs(C,paths),p=graphOracle(C,G),q=clusterOracle(C,W);if(p!==q)throw Error("cluster mismatch "+JSON.stringify({C,G,paths,p,q}));
  comparisons++;if(p)yes++;else no++;if(forced)forcedCases++;
  if(W.some(rr=>rr.some(r=>r.ls.length>1)))overlap++;
  if(W.some(rr=>rr.some(r=>!r.fixed&&r.ls.length>1)))varOverlap++;
  if(W.some(rr=>rr.some(r=>!r.fixed&&r.cost.some(([m,c])=>pc(m)>c))))discount++;
  if(W.some(rr=>rr.some(r=>r.fixed&&r.ls.length>1)))endOverlap++;
  if(W.some(rr=>rr.length===1))singleRun++;
  for(let j=0;j<4;j++){
   let U=W.map(rr=>rr.filter(r=>r.fixed||rand(2))),v=clusterOracle(C,U);
   if(p&&!v)throw Error("cluster heredity");
   subword++;removed+=W.reduce((n,rr,i)=>n+rr.length-U[i].length,0);
  }
 }
 if(!yes||!no||!varOverlap||!discount||!removed||!singleRun)throw Error("missing diversity");
 return {seed:2315487,comparisons,yes,no,overlap,varOverlap,discount,endOverlap,singleRun,subword,removed,forcedCases};
}
console.log(JSON.stringify(run(), null, 2));

// Exact graph/word oracle regression for the effective arbitrary weighted-word theorem.
// Node.js, no dependencies; run node weighted-word-agent23.js
function run() {
 let seed=2307291;const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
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
 function graph(C,W){
  let groups=Array.from({length:C.a},(_,i)=>i),edges=C.edges.map(e=>e.slice()),ng=C.a;
  const V=g=>{let v=groups.length;groups.push(g);return v};
  for(let i=0;i<W.length;i++){
   let word=W[i],p=C.paths[i],B=Array.from({length:word.length+1},()=>[]),first=ng;ng+=B.length;
   for(let side=0;side<2;side++){let j=side?B.length-1:0;for(let L of p[side]){let v=V(first+j);B[j].push(v);for(let [t,w] of L)edges.push([t,v,w])}}
   for(let j=0;j<word.length;j++){let [c,b]=word[j];for(let z=0;z<b;z++){let u=V(first+j),v=V(first+j+1);B[j].push(u);B[j+1].push(v);edges.push([u,v,z===0?c-b+1:1])}}
   for(let B0 of B)for(let u=0;u<B0.length;u++)for(let v=u+1;v<B0.length;v++)edges.push([B0[u],B0[v],C.k])
  }return {groups,edges,ng}
 }
 // Exhaustive graph oracle: all bag-monochromatic cuts, actual deletion sets.
 function graphOracle(C,W){
  const G=graph(C,W),n=G.groups.length,k=C.k;if(n<k)return false;if(n>24||G.ng>24)throw Error("graph too large");
  const all=(1<<n)-1,gb=Array(G.ng).fill(0),nb=Array(n).fill(0);G.groups.forEach((g,v)=>gb[g]|=1<<v);
  for(let [u,v] of G.edges){nb[u]|=1<<v;nb[v]|=1<<u}
  let cuts=[];for(let s=1;s<(1<<(G.ng-1));s++){let m=0;for(let i=0;i<G.ng;i++)if(s&(1<<i))m|=gb[i];let c=0;for(let [u,v,w] of G.edges)if(((m>>>u)^(m>>>v))&1)c+=w;if(c<k)cuts.push(m)}
  const co=clauseCollector(cuts,all),R=(1<<C.a)-1;let fail=false;
  choose(n,k-1,H=>{if(fail)return;let rem=all^H,ms=[];while(rem){let m=rem&-rem,q=m;rem^=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let add=nb[u]&rem;rem^=add;q|=add;m|=add}if(m&R)ms.push(m)}if(!co.add(ms))fail=true});
  return !fail&&solve(co.clauses)
 }
 // Word oracle: finite tags, blocked link positions, and one transition per path.
 function wordOracle(C,W){
  let n=C.a,e=C.a,links=[],end=[],modules=[];
  for(let i=0;i<W.length;i++){
   let P={first:n,len:W[i].length+1,es:[],ls:[]};n+=P.len;
   for(let side=0;side<2;side++)for(let L of C.paths[i][side]){let id=e++,g=P.first+(side?P.len-1:0);for(let [t,w] of L){let E={t,w,id,g};end.push(E);P.es.push(E)}}
   for(let j=0;j<W[i].length;j++){let [c,b]=W[i][j],L={u:P.first+j,v:P.first+j+1,c,b,id:links.length};links.push(L);P.ls.push(L)}
   modules.push(P)
  }
  if(n>24||e>24||links.length>24)throw Error("word too large");
  let all=(1<<n)-1,R=(1<<C.a)-1,cuts=[];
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
   for(let E of end)if(!(tag&(1<<E.id)))join(E.t,E.g);
   for(let L of links)if(!(J&(1<<L.id)))join(L.u,L.v);
   let ms=[];
   for(let X=1;X<=R;X++)if(!(X&tag)){
    let allowed=(all^R)|X,m=X&-X,q=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let add=nb[u]&allowed&~m;q|=add;m|=add}
    if((m&R)===X)ms.push(m)
   }
   return co.add(ms)
  }
  function blocks(tag,i,J,budget){if(i===links.length)return patterns(tag,J);
   if(!blocks(tag,i+1,J,budget))return false;
   if(links[i].b<=budget&&!blocks(tag,i+1,J|(1<<i),budget-links[i].b))return false;
   return true
  }
  let fail=false;
  for(let h=0;h<C.k;h++)choose(e,h,tag=>{if(!fail&&!blocks(tag,0,0,C.k-1-h))fail=true});
  return !fail&&solve(co.clauses)
 }
 function context(k,a,s){
  let edges=[];for(let u=0;u<a;u++)for(let v=u+1;v<a;v++)if(rand(3)===0)edges.push([u,v,1+rand(k)]);
  let paths=[];for(let i=0;i<s;i++){let p=[];for(let j=0;j<2;j++){let L=[];for(let t=0;t<1+rand(2);t++){let E=[[rand(a),1+rand(Math.min(k,3))]];if(rand(4)===0)E.push([rand(a),1]);L.push(E)}p.push(L)}paths.push(p)}
  return {k,a,edges,paths}
 }
 let comparisons=0,yes=0,no=0,subword=0,subwordNo=0,naive=0,naiveWitness=null,alternating=0;
 for(let z=0;z<850&&comparisons<180;z++){
  let k=3+rand(3),a=2+rand(3),s=1+rand(2),C=context(k,a,s),W=[];
  for(let i=0;i<s;i++){let n=rand(4),w=[];for(let j=0;j<n;j++){let c=1+rand(k-1),b=1+rand(c);w.push([c,b])}W.push(w)}
  if(z%5===0){k=4;C=context(k,a,1);W=[[[2,2],[3,1],[2,2]]];alternating++}
  if(graph(C,W).groups.length>21)continue;
  const p=graphOracle(C,W),q=wordOracle(C,W);if(p!==q)throw Error("word mismatch "+JSON.stringify({C,W,p,q}));
  comparisons++;if(p)yes++;else no++;
  for(let j=0;j<4;j++){let U=W.map(w=>w.filter(()=>rand(2)));let v=wordOracle(C,U);if(p&&!v)throw Error("heredity "+JSON.stringify({C,W,U}));if(!v)subwordNo++;subword++}
  if(W.some(w=>w.length>1)){let V=W.map(w=>w.length?[[Math.min(...w.map(x=>x[0])),Math.min(...w.map(x=>x[1]))]]:[]);let v=wordOracle(C,V);naive++;if(v!==p&&!naiveWitness)naiveWitness={C,W,V,original:p,naive:v}}
 }
 if(!yes||!no||!subwordNo)throw Error("missing diversity");
 return {seed:2307291,comparisons,yes,no,subword,subwordNo,naive,alternating,naiveWitness}
}
console.log(JSON.stringify(run(), null, 2));

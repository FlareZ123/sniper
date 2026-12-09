// Exact one-module bounded-port and finite-template regression; Node.js, no dependencies.
function run() {
 let seed=2315713;const rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
 const bits=m=>{let a=[];while(m){let z=m&-m;a.push(31-Math.clz32(z));m^=z}return a};
 const pc=m=>bits(m).length;
 function choose(n,h,fn){function rec(i,h,m){if(!h){fn(m);return}for(let j=i;j<=n-h;j++)rec(j+1,h-1,m|(1<<j))}if(n>=h)rec(0,h,0)}
 let solution=null;
 function solve(clauses){solution=null;
  let arr=[...clauses.values()],memo=new Set();
  function f(p,q){let key=p+":"+q;if(memo.has(key))return false;let best=null;
   for(let cs of arr){if(cs.some(c=>(p&c[0])===c[0]&&(q&c[1])===c[1]))continue;let av=cs.filter(c=>!(q&c[0])&&!(p&c[1]));if(!av.length){memo.add(key);return false}if(best===null||av.length<best.length)best=av;if(best.length===1)break}
   if(!best){solution=[p,q];return true;}for(let c of best)if(f(p|c[0],q|c[1]))return true;memo.add(key);return false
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


 function make(k,a,mode){
  const nbag=1+rand(4),groups=Array.from({length:a},(_,i)=>i),edges=[],bags=[],ls=[];
  let ng=a;
  for(let u=0;u<a;u++)for(let v=u+1;v<a;v++)if(rand(4)===0)edges.push([u,v,1+rand(k)]);
  const core=edges.slice();
  for(let j=0;j<nbag;j++){
   let B=[],m=mode===0?1+rand(6):2+rand(4);
   for(let z=0;z<m;z++){B.push(groups.length);groups.push(ng)}ng++;bags.push(B);
   for(let i=0;i<B.length;i++)for(let j=i+1;j<B.length;j++)edges.push([B[i],B[j],k]);
  }
  let R=Array.from({length:a},(_,i)=>i);
  for(let j=0;j<=nbag;j++){
   let L=j?bags[j-1]:R,T=j<nbag?bags[j]:R,E=[];
   if(mode===0){
    let cnt=(j===0||j===nbag)?rand(2*k+1):1+rand(2*k);
    for(let i=0;i<cnt;i++)E.push([L[rand(L.length)],T[rand(T.length)],1+rand(k)]);
   }else if(mode===1){
    let center=L[rand(L.length)];for(let v of T)if(rand(5))E.push([center,v,1+rand(k)]);
   }else if(mode===2){
    for(let u of L)for(let v of T)if(rand(3))E.push([u,v,1+rand(k)]);
   }else{
    for(let i=0;i<Math.min(L.length,T.length);i++)E.push([L[i],T[i],1+rand(k)]);
   }
   if(j>0&&j<nbag&&!E.length)E.push([L[0],T[0],1]);ls.push(E);edges.push(...E);
  }
  return {C:{k,a,edges:core},G:{groups,edges,ng},bags,ls};
 }
 function reduce(C,G,bags,ls){
  const chosen=new Set(Array.from({length:C.a},(_,i)=>i)),newL=[],stats={match:0,cover:0,truncated:0};
  function keepCapacity(E,P){
   const cap=E.reduce((s,e)=>s+e[2],0);
   let Q=[];
   if(cap<C.k)Q=E.slice();
   else{
    let pairs=[...new Map(P.map(([u,v])=>[u+":"+v,[u,v]])).values()];
    if(!pairs.length)throw Error("missing pairs");
    Q=pairs.map(([u,v],i)=>[u,v,i===0?Math.max(1,C.k-pairs.length+1):1]);
   }
   for(let [u,v] of Q){chosen.add(u);chosen.add(v)}
   return Q;
  }
  for(let j=0;j<ls.length;j++){
   let E=ls[j],P=[];
   if(j===0||j===ls.length-1){
    for(let u=0;u<C.a;u++){
     let F=E.filter(e=>e[j===0?0:1]===u);if(!F.length)continue;
     let adj=[...new Set(F.map(e=>e[j===0?1:0]))].slice(0,C.k);
     let Q=adj.map(v=>j===0?[u,v]:[v,u]);P.push(...keepCapacity(F,Q));
    }
   }else{
    let A=bags[j-1],B=bags[j],all=A.concat(B),best=null;
    for(let h=0;h<C.k&&!best;h++)choose(all.length,h,m=>{
     if(best)return;
     let D=new Set(bits(m).map(i=>all[i]));
     if(E.every(([u,v])=>D.has(u)||D.has(v)))best=D;
    });
    let Q=[];
    if(best){
     stats.cover++;
     for(let v of best){
      let adj=[...new Set(E.filter(e=>e[0]===v||e[1]===v).map(e=>e[0]===v?e[1]:e[0]))].slice(0,C.k);
      Q.push(...adj.map(w=>A.includes(v)?[v,w]:[w,v]));
     }
    }else{
     stats.match++;
     function search(i,used,L){
      if(L.length===C.k)return L;
      if(i===A.length)return null;
      let u=A[i];for(let v of B)if(!used.has(v)&&E.some(e=>e[0]===u&&e[1]===v)){
       used.add(v);let z=search(i+1,used,L.concat([[u,v]]));used.delete(v);if(z)return z;
      }
      return search(i+1,used,L);
     }
     Q=search(0,new Set(),[]);if(!Q)throw Error("Konig mismatch");
    }
    P=keepCapacity(E,Q);
   }
   newL.push(P);
   if(P.length<E.length)stats.truncated++;
  }
  for(let B of bags)if(!B.some(v=>chosen.has(v)))chosen.add(B[0]);
  let ids=[...chosen].sort((a,b)=>a-b),index=new Map(ids.map((v,i)=>[v,i])),groups=ids.map(v=>G.groups[v]),edges=C.edges.slice();
  for(let B of bags){let T=B.filter(v=>chosen.has(v));for(let i=0;i<T.length;i++)for(let j=i+1;j<T.length;j++)edges.push([index.get(T[i]),index.get(T[j]),C.k])}
  for(let P of newL)for(let [u,v,w] of P)edges.push([index.get(u),index.get(v),w]);
  return {G:{groups,edges,ng:G.ng},stats};
 }
 function templateCheck(C,G){
  let n=G.groups.length,k=C.k;if(n<k)return {yes:false,templates:0};
  const all=(1<<n)-1,R=(1<<C.a)-1,gb=Array(G.ng).fill(0),nb=Array(n).fill(0);G.groups.forEach((g,v)=>gb[g]|=1<<v);
  for(let [u,v,w] of G.edges){nb[u]|=1<<v;nb[v]|=1<<u}
  let cuts=[],simple=[];
  for(let s=1;s<(1<<(G.ng-1));s++){
   let m=0,c=0;for(let i=0;i<G.ng;i++)if(s&(1<<i))m|=gb[i];
   for(let [u,v,w] of G.edges)if(((m>>>u)^(m>>>v))&1)c+=w;
   if(c<k){cuts.push(m);let tr=0;for(let j=C.a;j+1<G.ng;j++)tr+=((s>>>j)^(s>>>(j+1)))&1;if(tr<=1)simple.push(m)}
  }
  const co=clauseCollector(simple,all),families=[];let fail=false;
  for(let h=0;h<k;h++)choose(n,h,H=>{
   if(fail)return;let ms=[];
   for(let X=1;X<=R;X++)if(!(H&X)){
    let allow=(all^R)|X;allow&=~H;
    let m=X&-X,q=m;while(q){let u=31-Math.clz32(q&-q);q&=q-1;let add=nb[u]&allow&~m;q|=add;m|=add}
    if((m&R)===X)ms.push(m);
   }
   if(!co.add(ms))fail=true;families.push(ms);
  });
  if(fail||!solve(co.clauses))return {yes:false,templates:0};
  let [p,q]=solution;
  function compat(m){for(let i=0;i<simple.length;i++){let b=1n<<BigInt(i);if(!(m&simple[i])&&!(q&b))return false;if(!(m&(all^simple[i]))&&!(p&b))return false}return true}
  const picked=families.map(ms=>ms.find(compat));
  if(picked.some(x=>x===undefined))throw Error("missing witness");
  let templates=new Map();
  function type(m){return [m&R,!!(m&gb[C.a]),!!(m&gb[G.ng-1])].join(":")}
  function size(m){let z=0;for(let j=C.a;j<G.ng;j++)if(m&gb[j])z++;return z}
  for(let m of picked){let t=type(m);if(!templates.has(t)||size(m)<size(templates.get(t)))templates.set(t,m)}
  for(let m of picked){let t=templates.get(type(m));for(let s of simple){if(!(m&~s)&&(t&~s))throw Error("containment left");if(!(m&s)&&(t&s))throw Error("containment right")}}
  let T=[...templates.values()];
  for(let i=0;i<T.length;i++)for(let j=i+1;j<T.length;j++)for(let s of cuts)if((!(T[i]&~s)&&!(T[j]&s))||(!(T[j]&~s)&&!(T[i]&s)))throw Error("separated templates");
  if(T.length>4*((1<<C.a)-1))throw Error("too many templates");
  return {yes:true,templates:T.length,patterns:picked.length};
 }
 let comparisons=0,yes=0,no=0,vertexReductions=0,removed=0,coverCases=0,matchCases=0,truncated=0,templateTotal=0,templateMax=0,patterns=0,largeBags=0,arbitraryCapacity=0;
 for(let z=0;z<1000&&comparisons<260;z++){
  let k=2+rand(3),a=k+rand(2),{C,G,bags,ls}=make(k,a,z%4);
  if(G.groups.length>22)continue;
  const p=graphOracle(C,G),{G:U,stats}=reduce(C,G,bags,ls),q=graphOracle(C,U),v=templateCheck(C,U);
  if(p!==q||q!==v.yes)throw Error("bounded port/template mismatch "+JSON.stringify({C,G,U,bags,ls,p,q,v}));
  comparisons++;if(p){yes++;templateTotal+=v.templates;templateMax=Math.max(templateMax,v.templates);patterns+=v.patterns}else no++;
  if(bags.some(B=>B.length>=k))largeBags++;if(ls.slice(1,-1).some(E=>E.reduce((s,e)=>s+e[2],0)>=k))arbitraryCapacity++;
  if(U.groups.length<G.groups.length){vertexReductions++;removed+=G.groups.length-U.groups.length}
  coverCases+=stats.cover;matchCases+=stats.match;truncated+=stats.truncated;
 }
 if(!yes||!no||!vertexReductions||!matchCases||!coverCases||!templateTotal)throw Error("missing diversity");
 return {seed:2315713,comparisons,yes,no,vertexReductions,removed,coverCases,matchCases,truncated,templateTotal,templateMax,patterns,largeBags,arbitraryCapacity};
}
console.log(JSON.stringify(run(), null, 2));

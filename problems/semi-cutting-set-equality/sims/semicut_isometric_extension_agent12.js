// Exact diagnostics for the isometric-subtree extension theorem.
// Run with Node.js. All weights and comparisons are integer exact.
function check(ok,msg){if(!ok)throw Error(msg)}
let seed=20261202;
function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>8)%n}
function uf(n){return Array.from({length:n},(_,i)=>i)}
function root(p,x){while(p[x]!==x){p[x]=p[p[x]];x=p[x]}return x}
function unite(p,a,b){a=root(p,a);b=root(p,b);if(a===b)return false;p[a]=b;return true}
function groups(n,E,ids){let p=uf(n);for(const i of ids){let e=E[i];unite(p,e.u,e.v)}return Array.from({length:n},(_,i)=>root(p,i))}
function matrix(n){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:Infinity))}
function dist(n,E,skip=new Set()){
 let d=matrix(n);for(let i=0;i<E.length;i++)if(!skip.has(i)){let e=E[i];d[e.u][e.v]=d[e.v][e.u]=Math.min(d[e.u][e.v],e.w)}
 for(let h=0;h<n;h++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(d[i][h]+d[h][j]<d[i][j])d[i][j]=d[i][h]+d[h][j];return d
}
function semicut(n,E,T,marks){let g=dist(n,E),h=dist(n,E,marks);for(let i=0;i<T.length;i++)for(let j=i+1;j<T.length;j++)if(!(g[T[i]][T[j]]<h[T[i]][T[j]]))return false;return true}
function path(E,d,a,b){
 let q=[],v=a;while(v!==b){let i=E.findIndex(e=>(e.u===v&&e.w+d[e.v][b]===d[v][b])||(e.v===v&&e.w+d[e.u][b]===d[v][b]));check(i>=0,"path");q.push(i);let e=E[i];v=e.u===v?e.v:e.u}return q
}
function grow(n,E,d,start){
 let V=[start],ids=[],D=matrix(n);D[start][start]=0;
 while(V.length<n){
  let candidates=[];
  for(let i=0;i<E.length;i++){let {u,v,w}=E[i];if(!V.includes(u)&&V.includes(v))[u,v]=[v,u];if(!V.includes(u)||V.includes(v))continue;
    if(V.every(t=>D[u][t]+w===d[v][t]))candidates.push([i,u,v,w])
  }
  if(!candidates.length)break;
  let [i,u,v,w]=candidates[rand(candidates.length)];ids.push(i);
  for(const t of V)D[v][t]=D[t][v]=D[u][t]+w;V.push(v);D[v][v]=0
 }
 return {ids,V}
}
function verifyExtension(n,E,T,F,X){
 let p1=uf(n),p2=uf(n);for(const i of F){let e=E[i];unite(p1,e.u,e.v)}
 for(let j=1;j<T.length;j++)unite(p2,T[0],T[j]);
 for(const i of X){let e=E[i];unite(p1,e.u,e.v);check(unite(p2,e.u,e.v),"X dependent in H/T")}
 let rest=E.map((_,i)=>i).filter(i=>!F.has(i)&&!X.has(i)),need=new Set(Array.from({length:n},(_,i)=>root(p1,i))).size-1;
 function dfs(pos,a,b,r){
  if(r===0)return true;if(rest.length-pos<r)return false;
  for(let j=pos;j<=rest.length-r;j++){
   let e=E[rest[j]],aa=a.slice(),bb=b.slice();if(unite(aa,e.u,e.v)&&unite(bb,e.u,e.v)&&dfs(j+1,aa,bb,r-1))return true
  }return false
 }
 check(need>=0&&dfs(0,p1,p2,need),"no common-basis extension")
}
function obstruction(n,E,T,F,Q,V,X,A,stats){
 let B=new Set(E.map((_,i)=>i).filter(i=>!F.has(i)&&!X.has(i)&&!A.has(i)));
 let x=groups(n,E,X),a=groups(n,E,[...F,...X,...A]),b=groups(n,E,[...X,...B]);
 let ar=[...new Set(a)],br=[...new Set(b)],ac=a.map(t=>ar.indexOf(t)),bc=b.map(t=>ar.length+br.indexOf(t));
 let core=ac[V[0]],total=ar.length+br.length,terminalB=new Set(T.map(t=>bc[t])),q=terminalB.size;
 let ints=[];for(const z of new Set(x)){let vs=Array.from({length:n},(_,i)=>i).filter(i=>x[i]===z),s=vs.some(v=>V.includes(v));check(vs.every(v=>ac[v]===ac[vs[0]]&&bc[v]===bc[vs[0]]),"interface");ints.push({vs,s,a:ac[vs[0]],b:bc[vs[0]],id:ints.length})}
 let spec=ints.filter(i=>i.s),coreB=new Set(spec.map(i=>i.b)),h=spec.length,bb=coreB.size,qc=[...coreB].filter(i=>terminalB.has(i)).length,mu=ints.length-total+1;
 check(spec.every(i=>i.a===core)&&ints.filter(i=>!i.s).every(i=>i.vs.length===1),"special interfaces");
 let p=uf(total),tree=[];for(const i of [...spec,...ints.filter(i=>!i.s)])if(unite(p,i.a,i.b))tree.push(i);
 check(tree.length===total-1,"incidence connected");
 let treeIds=new Set(tree.map(i=>i.id)),removed=ints.filter(i=>!i.s&&!treeIds.has(i.id));
 check(removed.length===mu-(h-bb),"non-tree count");
 let parents=Array(total).fill(-1),depth=Array(total).fill(Infinity),stack=[core];depth[core]=0;
 while(stack.length){let u=stack.pop();for(const e of tree){let v=e.a===u?e.b:e.b===u?e.a:-1;if(v>=0&&depth[v]===Infinity){depth[v]=depth[u]+1;parents[v]=e.id;stack.push(v)}}}
 let exempt=-1;if(qc===0){stats.noCore++;exempt=[...terminalB].sort((a,b)=>depth[a]-depth[b])[0]}
 for(const u of terminalB)if(!coreB.has(u)&&u!==exempt){let e=ints[parents[u]];check(e&&!e.s,"ordinary parent");removed.push(e)}
 let selected=new Set();
 if(qc>0){
  let distinguished=spec.filter(i=>terminalB.has(i.b)).map(i=>x[i.vs[0]]);let ds=new Set(distinguished);
  let qEdges=Q.filter(i=>F.has(i)).map(i=>({i,a:x[E[i].u],b:x[E[i].v]}));
  let seen=new Set([distinguished[0]]),todo=[distinguished[0]];
  while(todo.length){let u=todo.pop();for(const e of qEdges){let v=e.a===u?e.b:e.b===u?e.a:-1;if(v>=0&&!seen.has(v)){seen.add(v);todo.push(v);if(ds.has(v))selected.add(e.i)}}}
  check(seen.size===h&&selected.size===distinguished.length-1,"tree separating marks")
 }
 let split=new Map();for(const e of removed){check(!e.s&&e.vs.length===1&&!split.has(e.vs[0]),"split");split.set(e.vs[0],n+split.size)}
 const scale=10*n*n,Qset=new Set(Q),G=E.map((e,i)=>{
  let af=F.has(i)||A.has(i);return {u:af&&split.has(e.u)?split.get(e.u):e.u,v:af&&split.has(e.v)?split.get(e.v):e.v,w:e.w*scale-(Qset.has(i)?1:0)}
 });
 for(const [u,v] of split){selected.add(G.length);G.push({u,v,w:1})}
 let N=n+split.size;check(semicut(N,G,T,F),"original F semicut after perturb/split");
 check(selected.size<=mu+q-1,"budget");check(semicut(N,G,T,selected),"constructed transversal fails");check(mu>=T.length-q,"rank inequality");
 stats.partitions++;stats.bridges+=split.size;stats.newMarks+=selected.size;
}
function run(trials=12000){
 const stats={trials,semicut:0,tight:0,excess:0,cyclic:0,subtrees:0,branching:0,terminalFree:0,partitions:0,noCore:0,bridges:0,newMarks:0};
 for(let trial=0;trial<trials;trial++){
  let n=3+rand(6),E=[];
  for(let u=1;u<n;u++)E.push({u,v:rand(u),w:1+rand(9)});
  for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(rand(4)===0&&!E.some(e=>e.u===u&&e.v===v||e.u===v&&e.v===u))E.push({u,v,w:1+rand(9)});
  if(rand(5)===0){let e=E[rand(E.length)];E.push({u:e.u,v:e.v,w:1+rand(9)})}
  let F=new Set(E.map((_,i)=>i).filter(()=>rand(3)===0));
  let rank=n-new Set(groups(n,E,F)).size;if(rank<1)continue;let k=trial%2===0?rank+1:2+rand(rank);
  let pool=Array.from({length:n},(_,i)=>i),T=[];for(let i=0;i<k;i++)T.push(pool.splice(rand(pool.length),1)[0]);
  if(!semicut(n,E,T,F))continue;
  stats.semicut++;if(rank===k-1)stats.tight++;else stats.excess++;if(F.size>rank)stats.cyclic++;
  let d=dist(n,E),a=T[0],b=T[1],Q=path(E,d,a,b),V=[...new Set(Q.flatMap(i=>[E[i].u,E[i].v]))];
  let Qs=[{ids:Q,V},grow(n,E,d,rand(n))],x=rand(n),y=rand(n);if(x===y)y=(y+1)%n;let R=path(E,d,x,y);Qs.push({ids:R,V:[...new Set(R.flatMap(i=>[E[i].u,E[i].v]))]});
  for(const z of Qs){
   let X=new Set(z.ids.filter(i=>!F.has(i))),deg=Array(n).fill(0);for(const i of z.ids){deg[E[i].u]++;deg[E[i].v]++}
   stats.subtrees++;if(Math.max(...deg)>=3)stats.branching++;if(!z.V.some(v=>T.includes(v)))stats.terminalFree++;
   verifyExtension(n,E,T,F,X);
   let clean=E.map((_,i)=>i).filter(i=>!F.has(i)&&!X.has(i));
   if(clean.length<=5){for(let mask=0;mask<2**clean.length;mask++)obstruction(n,E,T,F,z.ids,z.V,X,new Set(clean.filter((_,j)=>mask>>j&1)),stats)}
   else {obstruction(n,E,T,F,z.ids,z.V,X,new Set(),stats);obstruction(n,E,T,F,z.ids,z.V,X,new Set(clean),stats);for(let j=0;j<5;j++)obstruction(n,E,T,F,z.ids,z.V,X,new Set(clean.filter(()=>rand(2)===0)),stats)}
  }
 }
 return {...stats,seed};
}
console.log(run());

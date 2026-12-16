// Exact finite regression for Agent 23's arbitrary-attachment robust bag forest theorem.
// Node.js, no dependencies. Reproduce: node bag-forest-agent23.js
function run() {
 let state=2315427;
 const rand=n=>{state^=state<<13;state^=state>>>17;state^=state<<5;return (state>>>0)%n};
 const bits=m=>{let a=[];while(m){let z=m&-m;a.push(31-Math.clz32(z));m^=z}return a};
 const choose=(n,h,fn)=>{function rec(i,h,m){if(!h){fn(m);return}for(let j=i;j<=n-h;j++)rec(j+1,h-1,m|(1<<j))}if(n>=h)rec(0,h,0)};
 const graph=()=>({groups:[],edges:[]});
 function vertex(G,g){let i=G.groups.length;G.groups.push(g);return i}
 function edge(G,u,v,w){G.edges.push([u,v,w])}
 function clique(G,V,k){for(let i=0;i<V.length;i++)for(let j=i+1;j<V.length;j++)edge(G,V[i],V[j],k)}
 // Exact orientation oracle. All intra-group edges of these generated instances
 // are k-fold cliques, so cheap cuts necessarily keep groups intact.
 function oracle(G,k,R) {
  const n=G.groups.length;if(n<k)return false;if(n>25)throw Error("oracle size");
  const ng=Math.max(...G.groups)+1, all=(1<<n)-1,gb=Array(ng).fill(0);G.groups.forEach((g,v)=>gb[g]|=1<<v);
  const cuts=[];
  for(let s=1;s<(1<<(ng-1));s++){let m=0;for(let g=0;g<ng;g++)if(s&(1<<g))m|=gb[g];let cap=0;for(let [u,v,w] of G.edges)if(((m>>>u)^(m>>>v))&1)cap+=w;if(cap<k)cuts.push(m)}
  const nb=Array(n).fill(0);for(const [u,v] of G.edges){nb[u]|=1<<v;nb[v]|=1<<u}
  let clauses=new Map(),failed=false;const cache=new Map();
  function cube(m){if(cache.has(m))return cache.get(m);let p=0n,q=0n;for(let i=0;i<cuts.length;i++){if(!(m&cuts[i]))q|=1n<<BigInt(i);else if(!(m&(all^cuts[i])))p|=1n<<BigInt(i)}const c=[p,q];cache.set(m,c);return c}
  choose(n,k-1,H=>{
   if(failed)return;let rem=all^H,cs=[];
   while(rem){let m=rem&-rem,front=m;rem^=m;while(front){let u=31-Math.clz32(front&-front);front&=front-1;let add=nb[u]&rem;rem^=add;front|=add;m|=add}
    if(m&R){let c=cube(m);if(!c[0]&&!c[1])return;cs.push(c)}}
   if(!cs.length){failed=true;return}
   cs=cs.filter((c,i)=>!cs.some((d,j)=>j!==i&&(d[0]&c[0])===d[0]&&(d[1]&c[1])===d[1]&&(d[0]!==c[0]||d[1]!==c[1]||j<i)));
   cs.sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:a[1]<b[1]?-1:a[1]>b[1]?1:0);
   clauses.set(cs.map(c=>c.join(":")).join(","),cs)
  });
  if(failed)return false;
  const arr=[...clauses.values()],memo=new Set();
  function solve(p,q){let key=p+":"+q;if(memo.has(key))return false;let best=null;
   for(let cs of arr){if(cs.some(c=>(p&c[0])===c[0]&&(q&c[1])===c[1]))continue;let avail=cs.filter(c=>!(q&c[0])&&!(p&c[1]));if(!avail.length){memo.add(key);return false}if(best===null||avail.length<best.length)best=avail;if(best.length===1)break}
   if(!best)return true;for(let c of best)if(solve(p|c[0],q|c[1]))return true;memo.add(key);return false}
  return solve(0n,0n)
 }
 function randomTree(n,branch){let adj=Array.from({length:n},()=>[]);for(let v=1;v<n;v++){let u=branch?rand(v):v-1;adj[u].push(v);adj[v].push(u)}return adj}
 function packing(adj,weights,k){let marks=[],packs=[];function dfs(u,p){let active=[u],w=weights[u];for(let v of adj[u])if(v!==p){let z=dfs(v,u);active.push(...z[0]);w+=z[1]}if(w>=k){marks.push(u);packs.push(active);return [[],0]}return [active,w]}dfs(0,-1);return {marks,packs}}
 function conn(adj,m){if(!m)return false;let s=m&-m,q=s;while(q){let u=31-Math.clz32(q&-q);q&=q-1;for(let v of adj[u])if((m&(1<<v))&&!(s&(1<<v))){s|=1<<v;q|=1<<v}}return s===m}
 let packTests=0,subtrees=0,highPacks=0;
 for(let z=0;z<350;z++){
  const n=1+rand(10),adj=randomTree(n,true),k=2+rand(6),a=1+rand(4);
  let vec=Array.from({length:n},()=>Array.from({length:a},()=>rand(4))),weights=vec.map(v=>v.reduce((s,t)=>s+t,0));
  const {marks,packs}=packing(adj,weights,k);let used=0,M=0,types=new Map();for(let u of marks)M|=1<<u;
  for(let P of packs){let m=P.reduce((s,u)=>s|1<<u,0);if((used&m)||!conn(adj,m)||P.reduce((s,u)=>s+weights[u],0)<k)throw Error("packing");used|=m;let v=Array(a).fill(0),left=k;for(let u of P)for(let t=0;t<a;t++){let d=Math.min(left,vec[u][t]);v[t]+=d;left-=d}if(left)throw Error("vector");let key=v.join(",");if(!types.has(key))types.set(key,[]);types.get(key).push(P)}
  for(let m=1;m<(1<<n);m++)if(conn(adj,m)){subtrees++;let w=bits(m).reduce((s,u)=>s+weights[u],0);if(w>=k&&!(m&M))throw Error("transversal")}
  for(let P of types.values())if(P.length>=k){highPacks++;for(let i=0;i<k;i++)for(let j=i+1;j<k;j++){let v=Array(a).fill(0),w=Array(a).fill(0);for(let u of P[i])vec[u].forEach((x,t)=>v[t]+=x);for(let u of P[j])vec[u].forEach((x,t)=>w[t]+=x);if(v.reduce((s,x,t)=>s+Math.min(x,w[t]),0)<k)throw Error("pair charge")}}
  packTests++
 }
 function cover(E){let V=[...new Set(E.flatMap(e=>e.slice(0,2)))],best=V.length;for(let m=0;m<(1<<V.length);m++){let h=bits(m).length;if(h>=best)continue;let H=new Set(bits(m).map(i=>V[i]));if(E.every(e=>H.has(e[0])||H.has(e[1])))best=h}return best}
 function dominance(E){let L=E.map(e=>({c:e.reduce((s,z)=>s+z[2],0),b:cover(e)})),n=L.length,dp=Array(n+1).fill(Infinity),prev=Array(n+1);dp[0]=0;for(let j=1;j<=n;j++)for(let i=0;i<j;i++){let S=L.slice(i,j),c=Math.min(...S.map(x=>x.c)),b=Math.min(...S.map(x=>x.b));if(S.some(x=>x.c===c&&x.b===b)&&dp[i]+1<dp[j]){dp[j]=dp[i]+1;prev[j]=[i,{c,b}]}}let groups=[];for(let j=n;j;){let [i,x]=prev[j];groups.unshift(x);j=i}return groups}
 function generate(n,a,k,branch,weighted,forced=false){
  const adj=randomTree(n,branch),G=graph(),B=Array.from({length:n},()=>[]),C=[],links=new Map(),attach=new Set();for(let t=0;t<a;t++)C.push(vertex(G,t));
  function port(u){let v=vertex(G,a+u);B[u].push(v);return v}
  const key=(u,v)=>[Math.min(u,v),Math.max(u,v)].join(":");
  for(let u=0;u<n;u++)for(let v of adj[u])if(u<v){let E=[],mode=weighted?rand(4):0;
   if(forced){if(u===0||u===n-2)E.push([port(u),port(v),1]);else if(u%2)for(let j=0;j<2;j++)E.push([port(u),port(v),1]);else E.push([port(u),port(v),3])}
   else if(mode===1)E.push([port(u),port(v),1+rand(k-1)]);
   else if(mode===2&&k>=3){let x=port(u);E.push([x,port(v),1],[x,port(v),1])}
   else if(mode===3&&k>=3){let x=port(v);E.push([port(u),x,1],[port(u),x,1])}
   else {let m=1+rand(Math.min(2,k-1));for(let j=0;j<m;j++)E.push([port(u),port(v),1])}
   for(let e of E)edge(G,...e);links.set(key(u,v),E)
  }
  for(let u=0;u<n;u++)if(a&&(forced?(u===0||u===n-1):(rand(4)===0||u===0||u===n-1&&rand(2)===0))){attach.add(u);let v=port(u);edge(G,C[rand(a)],v,1+rand(Math.min(2,k-1)));if(a>1&&rand(3)===0)edge(G,C[rand(a)],v,1)}
  for(let t=0;t<a-1;t++)if(rand(2))edge(G,C[t],C[t+1],1+rand(k));
  for(let u=0;u<n;u++){if(!B[u].length)port(u);clique(G,B[u],k)}
  return {G,adj,B,C,links,attach,key,a,k}
 }
 function compress(X,marks0){
  const {G,adj,B,C,links,attach,key,a,k}=X,n=B.length;
  const mark=new Set([...marks0,...attach]);if(!mark.size)mark.add(0);
  let alive=Array(n).fill(true),deg=adj.map(x=>x.length),Q=Array.from({length:n},(_,i)=>i).filter(i=>!mark.has(i)&&deg[i]<=1);
  while(Q.length){let u=Q.pop();if(!alive[u]||mark.has(u)||deg[u]>1)continue;alive[u]=false;for(let v of adj[u])if(alive[v]){deg[v]--;if(deg[v]<=1&&!mark.has(v))Q.push(v)}}
  const before=mark.size;for(let u=0;u<n;u++)if(alive[u]&&deg[u]>=3)mark.add(u);
  const H=graph(),map=new Map(),keep=[...C,...[...mark].sort((a,b)=>a-b).flatMap(u=>B[u])];let groups=new Map();
  for(let v of keep){let g=G.groups[v];if(!groups.has(g))groups.set(g,groups.size);map.set(v,vertex(H,groups.get(g)))}
  let R=keep.reduce((s,v)=>s|(1<<v),0),S=(1<<keep.length)-1;
  for(let [u,v,w] of G.edges)if(map.has(u)&&map.has(v))edge(H,map.get(u),map.get(v),w);
  let next=groups.size,paths=0,groupCount=0,nontrivial=0,multigroup=0;
  for(let u of mark)for(let v of adj[u])if(alive[v]){
   let path=[u,v];while(!mark.has(v)){let prev=path[path.length-2],w=adj[v].find(t=>alive[t]&&t!==prev);if(w===undefined)throw Error("path");path.push(w);v=w}
   if(u>v||path.length===2)continue;paths++;if(path.length>=4)nontrivial++;
   const end=(p,q,gi)=>{let V=[],id=new Map();for(let [x,y,w] of links.get(key(p,q))){if(!map.has(x))[x,y]=[y,x];if(!map.has(x)||map.has(y))throw Error("end");if(!id.has(y)){let z=vertex(H,gi);id.set(y,z);V.push(z)}edge(H,map.get(x),id.get(y),w)}return V};
   const inner=[];for(let j=1;j<path.length-2;j++)inner.push(links.get(key(path[j],path[j+1])));
   const gs=dominance(inner);groupCount+=gs.length;if(gs.length>1)multigroup++;
   const bags=Array.from({length:gs.length+1},()=>[]),first=next;next+=bags.length;
   bags[0].push(...end(path[0],path[1],first));bags[bags.length-1].push(...end(path[path.length-1],path[path.length-2],first+bags.length-1));
   for(let j=0;j<gs.length;j++)for(let t=0;t<gs[j].b;t++){let x=vertex(H,first+j),y=vertex(H,first+j+1);bags[j].push(x);bags[j+1].push(y);edge(H,x,y,t===0?gs[j].c-gs[j].b+1:1)}
   for(let V of bags)clique(H,V,k)
  }
  return {H,R,S,paths,groupCount,nontrivial,multigroup,pruned:alive.filter(x=>!x).length,branchMarks:mark.size-before}
 }
 let tests=0,yes=0,no=0,strict=0,pruned=0,branchMarks=0,paths=0,nontrivial=0,multigroup=0,weightedTests=0,forcedTests=0;
 for(let z=0;z<1100&&tests<220;z++){
  let forced=z<30,k=forced?4:3+rand(3),n=forced?5+rand(2):3+rand(5),a=1+rand(3),branch=!forced&&(z%3!==0),weighted=forced||z%2===0;
  const X=generate(n,a,k,branch,weighted,forced);if(X.G.groups.length>22)continue;
  let M=[];if(forced||z%3===0)M.push(0,n-1);else for(let u=0;u<n;u++)if(rand(5)===0)M.push(u);
  const Y=compress(X,M);if(Y.H.groups.length>22)continue;
  const v=oracle(X.G,k,Y.R),w=oracle(Y.H,k,Y.S);if(v!==w)throw Error("direction mismatch "+JSON.stringify({z,k,n,a,M,X:{G:X.G,adj:X.adj,B:X.B,C:X.C,attach:[...X.attach]},Y,v,w}));
  tests++;if(v)yes++;else no++;if(Y.H.groups.length<X.G.groups.length)strict++;pruned+=Y.pruned;branchMarks+=Y.branchMarks;paths+=Y.paths;nontrivial+=Y.nontrivial;multigroup+=Y.multigroup;if(weighted)weightedTests++;if(forced)forcedTests++
 }
 if(!yes||!no||!pruned||!nontrivial||!strict||!multigroup||!branchMarks)throw Error("missing regression diversity");
 return {seed:2315427,packTests,subtrees,highPacks,tests,yes,no,strict,pruned,branchMarks,paths,nontrivial,multigroup,weightedTests,forcedTests}
}
console.log(JSON.stringify(run(), null, 2));

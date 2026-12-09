// Exact small-hierarchy diagnostic for rank-tight terminal MST polynomial.
// Run: node semicut_rank_mst_polynomial_agent12.js
function check(ok,msg){if(!ok)throw Error(msg)}
let seed=20261202;
function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function* trees(n){
 if(n===1){yield [];return}
 let total=n**(n-2);
 for(let code=0;code<total;code++){
  let a=code, seq=[],deg=Array(n).fill(1);
  for(let i=0;i<n-2;i++){let p=a%n;a=Math.floor(a/n);seq.push(p);deg[p]++}
  let edges=[];
  for(const p of seq){let q=deg.indexOf(1);edges.push([p,q]);deg[p]--;deg[q]--}
  let left=deg.map((d,i)=>d===1?i:-1).filter(i=>i>=0);edges.push(left);yield edges
 }
}
function mst(n,w,masses,z){
 let best=Infinity,count=0n,evaluated=0n;
 for(const edges of trees(n)){
  let cost=0,prod=1n,val=1n;
  for(const [a,b] of edges){cost+=w[a][b];prod*=masses[a]*masses[b];val*=z[a]*z[b]}
  if(!Number.isFinite(cost)||cost>best)continue;
  if(cost<best){best=cost;count=0n;evaluated=0n}
  count+=prod;evaluated+=val
 }
 return {best,count,evaluated}
}
function matrix(n){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:Infinity))}
function floyd(a){for(let h=0;h<a.length;h++)for(let i=0;i<a.length;i++)for(let j=0;j<a.length;j++)a[i][j]=Math.min(a[i][j],a[i][h]+a[h][j]);return a}
function put(a,i,j,x){a[i][j]=a[j][i]=Math.min(a[i][j],x)}
function choose(a){return a.splice(rand(a.length),1)[0]}
function factorial(n){let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a}
function maximum(k,c){let q=k-c+1;return BigInt(q)**BigInt(q-2)*factorial(k-1)/factorial(q-1)}
function instance(k,forcedC=0){
 let groups=Array.from({length:k},(_,i)=>[i]),comps=[],next=k,step=0;
 while(groups.length>1){
  let r=forcedC?(step===0?k-forcedC+1:2):2+rand(groups.length-1);
  let children=forcedC?(step===0?groups.splice(0,r):[groups.pop(),groups.shift()]):Array.from({length:r},()=>choose(groups));
  let ports=Array.from({length:r},()=>next++),ns=[],local=matrix(r);
  for(let i=0;i<r;i++){let child=children[i];let arr=forcedC?child.slice():child.filter(()=>rand(3)!==0);if(!arr.length)arr=[child[rand(child.length)]];ns.push(arr)}
  for(let i=1;i<r;i++)put(local,i,rand(i),forcedC?1:1+rand(5))
  for(let i=0;i<r;i++)for(let j=i+1;j<r;j++)if(forcedC||rand(3)===0)put(local,i,j,forcedC?1:1+rand(5));
  comps.push({children,ports,ns,local,L:(5*k+2)*(++step)});groups.push(children.flat())
 }
 let h=matrix(next),g=matrix(next),prod=1n,evalProd=1n;
 for(const {children,ports,ns,local,L} of comps){
  for(let i=0;i<ports.length;i++){
   for(const t of children[i]){let l=L+(ns[i].includes(t)?0:1);put(h,t,ports[i],l);put(g,t,ports[i],l)}
   for(let j=i+1;j<ports.length;j++)if(Number.isFinite(local[i][j]))put(g,ports[i],ports[j],local[i][j])
  }
  let m=mst(ports.length,local,ns.map(a=>BigInt(a.length)),ns.map(a=>a.reduce((s,t)=>s+BigInt(t+1),0n)));
  prod*=m.count;evalProd*=m.evaluated
 }
 floyd(g);floyd(h);
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)check(g[i][j]<h[i][j],"semicut");
 let actual=mst(k,g.slice(0,k).map(a=>a.slice(0,k)),Array(k).fill(1n),Array.from({length:k},(_,i)=>BigInt(i+1)));
 check(actual.count===prod,"count");check(actual.evaluated===evalProd,"degree polynomial");
 check(prod<=maximum(k,comps.length),"bound");
 if(forcedC)check(prod===maximum(k,forcedC),"sharp witness k="+k+",c="+forcedC);
}
let random=0,sharp=0,dp=0;
for(let k=2;k<=7;k++){for(let j=0;j<40;j++){instance(k);random++}for(let c=1;c<k;c++){instance(k,c);sharp++}}
for(let k=2;k<=60;k++){
 let a=Array.from({length:k},()=>Array(k).fill(0n));a[0][0]=1n;
 for(let m=1;m<k;m++)for(let c=1;c<=m;c++)for(let j=1;j<=m-c+1;j++){
  let v=a[m-j][c-1]*BigInt(m+1)**BigInt(j);if(v>a[m][c])a[m][c]=v
 }
 for(let c=1;c<k;c++){check(a[k-1][c]===BigInt(k)*maximum(k,c),"composition optimum");dp++}
}
console.log({random,sharp,dp,seed});

// Agent 33: exact finite tests of zero-slack localization and exterior transfer.
function run() {
 const assert=(x,m)=>{if(!x)throw Error(m)};
 let seed=330601; const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
 const pc=x=>{let a=0;while(x){x&=x-1;a++}return a};
 const cap=(E,X)=>E.reduce((s,[u,v])=>s+((X>>u&1)!==(X>>v&1)?1:0),0);
 const hit=(E,X)=>E.reduce((s,[u,v,b])=>s+(b&&(X>>u&1||X>>v&1)?1:0),0);
 function comp(n,E,m){let a=[];while(m){let z=m&-m,old=0;while(z!==old){old=z;for(let [u,v] of E)if((m>>u&1)&&(m>>v&1)&&((z>>u&1)||(z>>v&1)))z|=(1<<u)|(1<<v)}a.push(z);m^=z}return a}
 const eligible=(E,S,X)=>!!(S&X)||E.some(([u,v,z,c])=>c&&(X>>u&1)&&(X>>v&1));
 function exact(n,E,h,r,ok,force=null){
  if(n<h)return false;let all=(1<<n)-1,eggs=[];
  for(let m=1;m<=all;m++)if(ok(m)&&comp(n,E,m).length===1&&(!force||force(m)))eggs.push(m);
  let dels=[],cuts=[];for(let H=0;H<=all;H++)if(pc(H)===h-1){let z=0n;eggs.forEach((m,i)=>{if(!(m&H))z|=1n<<BigInt(i)});dels.push(z)}
  for(let m=1;m<(1<<(n-1));m++)if(cap(E,m)<r){let a=0n,b=0n;eggs.forEach((e,i)=>{let z=1n<<BigInt(i);if((e&m)===e)a|=z;if(!(e&m))b|=z});if(a&&b)cuts.push([a,b])}
  let memo=new Set();
  function dfs(F){if(memo.has(F))return false;if(dels.some(z=>!(z&F))){memo.add(F);return false}for(let [a,b] of cuts)if((a&F)&&(b&F)){let w=dfs(F&~a)||dfs(F&~b);if(!w)memo.add(F);return w}return true}
  return dfs((1n<<BigInt(eggs.length))-1n);
 }
 function randGraph(n){let E=[];for(let i=1;i<n;i++)E.push([i,rand(i),rand(2),0]);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand(5)===0)for(let k=0;k<1+rand(2);k++)E.push([i,j,rand(2),0]);return E}
 function shape(n,E,h,r){
  const all=(1<<n)-1,d=r-1;
  let C=comp(n,E.filter(e=>!e[2]),all),idx=Array(n);C.forEach((x,i)=>{for(let v=0;v<n;v++)if(x>>v&1)idx[v]=i});
  let adj=C.map(()=>new Set()),degree=C.map(()=>0),T=C.map(()=>0),S=0;
  C.forEach((x,i)=>{if(pc(x)===1)S|=x;});
  if(C.some(x=>pc(x)>1&&hit(E,x)>d))return null;
  E=E.map(([u,v,z])=>[u,v,z,idx[u]!==idx[v]?1:0]);
  for(let [u,v,z,c] of E)if(c){assert(z,"cross occurrence unmarked");let i=idx[u],j=idx[v];degree[i]++;degree[j]++;T[i]|=1<<u;T[j]|=1<<v;adj[i].add(j);adj[j].add(i)}
  for(let i=0;i<C.length;i++)if(pc(C[i])===1)T[i]=C[i];
  for(let X=1;X<all;X++)if(cap(E,X)<r&&Math.min(hit(E,X),hit(E,all^X))>d)return null;
  let small=[];for(let X=1;X<all;X++)if(cap(E,X)<r&&hit(E,X)<=d&&comp(n,E,X).length===1&&comp(n,E,all^X).length===1)small.push(X);
  let branches=[],geom=0;
  for(let i=0;i<C.length;i++)if(degree[i]<=d){
   let B=new Set([i]);function grow(to){for(let j=0;j<to;j++){let N=new Set(B);for(let a of B)for(let b of adj[a])if(degree[b]<=d)N.add(b);B=N}}
   grow(2*d-1);let R=[...B].reduce((s,j)=>s|T[j],0);grow(2*d-1);let U=[...B].reduce((s,j)=>s|C[j],0);
   for(let X=1;X<all;X++)if(cap(E,X)<r&&hit(E,X)<=d&&comp(n,E,X).length===1&&eligible(E,S,X)&&(X&R)){assert(!(X&~U),"geometry");geom++}
   if(R)branches.push(R);
  }
  let full=exact(n,E,h,r,X=>eligible(E,S,X));let forced=exact(n,E,h,r,X=>eligible(E,S,X),X=>small.every(Y=>(X&Y)!==X));
  let dir=branches.some(R=>exact(n,E,h,r,X=>eligible(E,S,X)&&!!(X&R)));
  assert(full===(forced||dir),"localized decision mismatch");
  return {full,forced,dir,geom,branches:branches.length};
 }
 function profile(n,E,S,p,h,r){
  let all=(1<<n)-1,T=(1<<p)-1,counts=Array.from({length:1<<p},(_,x)=>Math.min(r,cap(E,x))),rows=Array.from({length:h},()=>new Set());
  let allTypes=[];
  for(let X=1;X<=all;X++)if(X&T){let C=comp(n,E,X);if(C.every(c=>c&T)){let t=[X&T,C.map(c=>c&T).sort((a,b)=>a-b),!!(X&~T),eligible(E,S,X)];allTypes.push([X,JSON.stringify(t)])}}
  for(let H=0;H<=all;H++)if(!(H&T)&&pc(H)<h){let a=[...new Set(allTypes.filter(([X])=>!(X&H)).map(([,s])=>s))].sort();rows[pc(H)].add(JSON.stringify(a))}
  return JSON.stringify([counts,rows.map(s=>[...s].sort())]);
 }
 let tested=0,yes=0,anch=0,forced=0,geometry=0,branches=0;
 for(let z=0;z<350;z++){
  let n=5+rand(4),E=randGraph(n),r=2+rand(4),h=r+(rand(4)===0?1:0);
  if(z%5===0)for(let e of E)e[2]=0;
  if(z%5===1)for(let e of E)e[2]=rand(6)===0?1:0;
  if(z%5===2)for(let e of E)e[2]=1;
  let a=shape(n,E,h,r);if(a){tested++;yes+=+a.full;anch+=+a.dir;forced+=+a.forced;geometry+=a.geom;branches+=a.branches}
 }
 let ring=[];for(let i=0;i<5;i++){for(let j=0;j<3;j++)ring.push([2*i,2*i+1,0,0]);ring.push([2*i+1,2*((i+1)%5),i%2===0?1:0,0])}
 const ringResult=shape(10,ring,3,3);assert(ringResult?.full&&ringResult.dir,"ring anchor witness");
 function promise(n,E,S,U,R,r){
  let all=(1<<n)-1;if(comp(n,E,all).length!==1)return false;
  for(let X=1;X<all;X++)if(cap(E,X)<r){
   if(Math.min(hit(E,X),hit(E,all^X))>=r)return false;
   if(hit(E,X)<r&&comp(n,E,X).length===1&&(X&R)&&eligible(E,S,X)&&(X&~U))return false;
  }return true
 }
 let comparisons=0,positive=0,sizeChanging=0,ambiguous=0;
 function compare(A,B,W,S,p,R,h,r){
  assert(profile(A.n,A.E,S&((1<<p)-1),p,h,r)===profile(B.n,B.E,S&((1<<p)-1),p,h,r),"profiles differ");
  function glue(A){let n=W.n+A.n-p,E=W.E.concat(A.E.map(([u,v,b,c])=>[u<p?u:u+W.n-p,v<p?v:v+W.n-p,b,c]));return {n,E,U:(1<<W.n)-1}}
  let X=glue(A),Y=glue(B);
  if(!promise(X.n,X.E,S,X.U,R,r)||!promise(Y.n,Y.E,S,Y.U,R,r))return false;
  const dx=exact(X.n,X.E,h,r,m=>eligible(X.E,S,m)&&!!(m&R)),dy=exact(Y.n,Y.E,h,r,m=>eligible(Y.E,S,m)&&!!(m&R));
  assert(dx===dy,"profile transfer failed");comparisons++;positive+=+dx;sizeChanging+=+(A.n!==B.n);
  for(let m=1;m<=X.U;m++)if(cap(X.E,m)<r&&hit(X.E,m)<r&&(m&R)&&eligible(X.E,S,m)&&comp(X.n,X.E,m).length===1){ambiguous++;break}
  return true;
 }
 for(let z=0;z<200;z++){
  let p=3,h=3,r=3,L=3+rand(2),L2=3+rand(2),Wn=p+1,R=7;
  let W=[];for(let i=0;i<p;i++)for(let j=i+1;j<p;j++)if(rand(2))for(let k=0;k<1+rand(2);k++)W.push([i,j,rand(2),0]);for(let i=0;i<p;i++)W.push([i,p,rand(2),0]);
  let S=rand(8);let A0=[];for(let i=0;i<p;i++)for(let j=0;j<1+rand(3);j++)A0.push([i,p,rand(2),rand(3)===0?1:0]);
  function makeA(L){let A=A0.slice();for(let i=0;i<L;i++)A.push([p,p+1+i,0,0]);return {n:p+1+L,E:A}}
  compare(makeA(L),makeA(L2),{n:Wn,E:W},S,p,R,h,r);
 }
 let W=[];for(let i=0;i<3;i++){for(let j=0;j<3;j++)W.push([2*i,2*i+1,0,0]);W.push([2*i+1,2*((i+1)%3),i===1?1:0,0])}
 function blockA(n){let E=[[0,1,1,0]];for(let i=1;i<n;i++)for(let j=i+1;j<n;j++)for(let l=0;l<3;l++)E.push([i,j,1,0]);return {n,E}}
 const triResult=compare(blockA(4),blockA(5),{n:6,E:W},21,1,21,3,3);
 assert(triResult&&ambiguous>0,"nonvacuous transfer");
 return {tested,yes,anch,forced,geometry,branches,ringResult,comparisons,positive,sizeChanging,ambiguous}
}
console.log(JSON.stringify(run()));

"use strict";
// Sparse coefficient-span test for the bounded-terminal transfer predicate.
// Finite-field arithmetic for 2,3,4; truth-table cap only for this regression.
const assert=(x,m)=>{if(!x)throw Error(m||"assertion")};
function field(q){
 const add=(a,b)=>q===4?a^b:(a+b)%q,neg=a=>q===4?a:(q-a)%q;
 const mul=(a,b)=>{if(q!==4)return a*b%q;let r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&4)a^=7}return r};
 const inv=a=>{assert(a);for(let b=1;b<q;b++)if(mul(a,b)===1)return b;throw Error("inverse")};
 return {q,add,neg,mul,inv,sub:(a,b)=>add(a,neg(b))};
}
function rank(A,F){
 A=A.map(r=>r.slice());let n=A.length,r=0;if(!n)return 0;
 for(let j=0;j<A[0].length&&r<n;j++){
  let p=r;while(p<n&&!A[p][j])p++;if(p===n)continue;
  [A[p],A[r]]=[A[r],A[p]];let u=F.inv(A[r][j]);A[r]=A[r].map(x=>F.mul(x,u));
  for(let i=0;i<n;i++)if(i!==r&&A[i][j]){let c=A[i][j];A[i]=A[i].map((x,k)=>F.sub(x,F.mul(c,A[r][k])))}
  r++;
 }return r;
}
function topo(n,E,S=[]){
 let removed=new Set(S),out=Array.from({length:n},()=>[]),d=Array(n).fill(0);
 for(let [u,v] of E)if(!removed.has(u)&&!removed.has(v)){out[u].push(v);d[v]++}
 let a=[];for(let u=0;u<n;u++)if(!removed.has(u)&&!d[u])a.push(u);
 for(let i=0;i<a.length;i++)for(let v of out[a[i]])if(!--d[v])a.push(v);
 return a.length===n-S.length?a:null;
}
function fvs(n,E){
 for(let t=0;t<=n;t++)for(let m=0;m<2**n;m++){
  let S=[];for(let i=0;i<n;i++)if(m>>i&1)S.push(i);
  if(S.length===t&&topo(n,E,S)!==null)return S;
 }throw Error("no feedback set");
}
function split(n,E,S){
 let t=S.length,R=topo(n,E,S);assert(R!==null);
 let s=new Map(S.map((v,i)=>[v,i])),r=new Map(R.map((v,i)=>[v,t+i]));
 let arcs=E.map(([u,v])=>[s.has(u)?s.get(u):r.get(u),s.has(v)?n+s.get(v):r.get(v)]);
 arcs.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);assert(arcs.every(([u,v])=>u<v));
 return {N:n+t,t,src:S.map((_,i)=>i),snk:S.map((_,i)=>n+i),arcs};
}
function transfer(G,x,F){
 return G.src.map(s=>{let a=Array(G.N).fill(0);a[s]=1;G.arcs.forEach(([u,v],e)=>a[v]=F.add(a[v],F.mul(a[u],x[e])));return G.snk.map(v=>a[v])});
}
function delta(F,a){
 let p=[1];for(let j=0;j<F.q-1;j++){
  let z=Array(p.length+1).fill(0);
  for(let i=0;i<p.length;i++){z[i]=F.sub(z[i],F.mul(p[i],a));z[i+1]=F.add(z[i+1],p[i])}p=z;
 }p=p.map(F.neg);p[0]=F.add(p[0],1);return p;
}
function predicatePolynomial(G,F,h,pairs){
 let q=F.q,d=pairs.length,size=q**d;assert(size<=2**22,"truth table guard");
 let a=new Uint8Array(size);
 for(let i=0;i<size;i++){let x=i,T=Array.from({length:G.t},()=>Array(G.t).fill(0));for(let [u,v] of pairs){T[u][v]=x%q;x=Math.floor(x/q)}a[i]=h(T)?1:0}
 let ds=Array.from({length:q},(_,v)=>delta(F,v));
 for(let j=0,stride=1;j<d;j++,stride*=q)for(let b=0;b<size;b+=q*stride)for(let k=0;k<stride;k++){
  let vals=Array.from({length:q},(_,v)=>a[b+k+v*stride]);
  for(let e=0;e<q;e++){let c=0;for(let v=0;v<q;v++)c=F.add(c,F.mul(vals[v],ds[v][e]));a[b+k+e*stride]=c}
 }
 let blocks=[];for(let i=0;i<size;i++)if(a[i]){
  let x=i,start=[],goal=[];
  for(let [u,v] of pairs){let e=x%q;x=Math.floor(x/q);for(let z=0;z<e;z++){start.push(G.src[u]);goal.push(G.snk[v])}}
  blocks.push({co:a[i],start,goal});
 }return blocks;
}
function program(G,F,h){
 let m=G.arcs.length,q=F.q,last=Array.from({length:G.N},()=>Array(G.N).fill(-1));
 for(let t of G.snk)for(let e=m-1;e>=0;e--){let [u,v]=G.arcs[e];if(v===t||last[t][v]>=0)last[t][u]=Math.max(last[t][u],e)}
 let pairs=[];for(let i=0;i<G.t;i++)for(let j=0;j<G.t;j++)if(last[G.snk[j]][G.src[i]]>=0)pairs.push([i,j]);
 let blocks=predicatePolynomial(G,F,h,pairs),states=[],ids=new Map;
 function state(b,p){let key=b+":"+p.join(",");if(!ids.has(key)){ids.set(key,states.length);states.push({b,p})}return ids.get(key)}
 let start=new Map;blocks.forEach((B,b)=>start.set(state(b,B.start),B.co));
 function plus(w,i,c){let z=F.add(w.get(i)||0,c);if(z)w.set(i,z);else w.delete(i)}
 let maxBasis=0;
 function identity(fixed=[]){
  let basis=start.size?[new Map(start)]:[];
  for(let e=0;e<m&&basis.length;e++){
   let [u,v]=G.arcs[e],cache=new Map,nb=new Map;
   function transitions(id){
    if(cache.has(id))return cache.get(id);
    let {b,p}=states[id],goal=blocks[b].goal,mandatory=[],optional=[];
    for(let l=0;l<p.length;l++)if(p[l]===u&&p[l]!==goal[l]&&(v===goal[l]||last[goal[l]][v]>=0))(last[goal[l]][u]===e?mandatory:optional).push(l);
    let out=[];
    for(let z=0;z<2**optional.length;z++){
     let move=mandatory.concat(optional.filter((_,i)=>Math.floor(z/2**i)%2)),p2=p.slice();for(let l of move)p2[l]=v;
     if(p2.some((w,l)=>w!==goal[l]&&last[goal[l]][w]<=e))continue;
     out.push([state(b,p2),move.length?1+(move.length-1)%(q-1):0]);
    }cache.set(id,out);return out;
   }
   function insert(w){
    while(w.size){
     let p=Infinity;for(let i of w.keys())p=Math.min(p,i);
     let a=w.get(p),z=nb.get(p);
     if(z){for(let [i,b] of z)plus(w,i,F.neg(F.mul(a,b)))}
     else{let b=F.inv(a);for(let [i,c] of w)w.set(i,F.mul(c,b));nb.set(p,w);return}
    }
   }
   for(let w of basis){
    let next=Array.from({length:fixed[e]===undefined?q:1},()=>new Map);
    for(let [id,c] of w)for(let [j,d] of transitions(id)){
     if(fixed[e]===undefined)plus(next[d],j,c);
     else{let a=1;for(let z=0;z<d;z++)a=F.mul(a,fixed[e]);plus(next[0],j,F.mul(c,a))}
    }next.forEach(insert);
   }basis=[...nb.values()];maxBasis=Math.max(maxBasis,basis.length);
  }
  for(let w of basis){let c=0;for(let [id,a] of w){let {b,p}=states[id];if(p.every((v,i)=>v===blocks[b].goal[i]))c=F.add(c,a)}if(c)return true}
  return false;
 }
 function witness(){
  if(!identity())return null;
  let x=[];for(let e=0;e<m;e++){let ok=false;for(let a=0;a<q;a++){x[e]=a;if(identity(x)){ok=true;break}}assert(ok,"witness failed")}
  assert(h(transfer(G,x,F)),"witness wrong");return x;
 }return {identity,witness,stats:()=>({maxBasis,maxStates:states.length})};
}
const threshold=(F,k)=>T=>T.length-rank(T.map((r,i)=>r.map((v,j)=>F.sub(i===j?1:0,v))),F)>=k;
function direct(n,E,F){
 let best=0;for(let a=0;a<F.q**E.length;a++){
  let z=a,A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1:0));
  for(let [u,v] of E){A[u][v]=F.neg(z%F.q);z=Math.floor(z/F.q)}best=Math.max(best,n-rank(A,F));
 }return best;
}
function regression(){
 let graphs=0,tests=0,assignments=0,targets=0,witnesses=0,splitDags=0,maxBasis=0,maxStates=0;
 function check(n,E,q,expected=null,extract=false){
  let F=field(q),S=fvs(n,E),G=split(n,E,S),best=expected===null?direct(n,E,F):expected;
  if(expected===null)assignments+=q**E.length;assert(best<=S.length);
  for(let k=1;k<=S.length;k++){
   let P=program(G,F,threshold(F,k)),yes=P.identity();assert(yes===(best>=k),"threshold mismatch "+JSON.stringify({n,E,q,k,best}));
   if(extract&&yes&&k===best){assert(P.witness()!==null);witnesses++}
   let st=P.stats();maxBasis=Math.max(maxBasis,st.maxBasis);maxStates=Math.max(maxStates,st.maxStates);tests++;
  }graphs++;
 }
 for(let q of [2,3,4])for(let n=1;n<=3;n++){
  let all=[];for(let u=0;u<n;u++)for(let v=0;v<n;v++)if(u!==v)all.push([u,v]);
  for(let m=0;m<2**all.length;m++)check(n,all.filter((_,i)=>m>>i&1),q,null,m%17===0);
 }
 let seed=0x5bc0321;function rand(k){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%k}
 for(let i=0;i<160;i++){let E=[];for(let u=0;u<4;u++)for(let v=0;v<4;v++)if(u!==v&&rand(11)<5)E.push([u,v]);check(4,E,2,null,i%13===0)}
 for(let [n,best] of [[7,3],[8,2],[11,2]]){let E=[];for(let u=0;u<n;u++)for(let d of [1,3])E.push([u,(u+d)%n]);check(n,E,2,best,true)}
 let K=[];for(let u=0;u<4;u++)for(let v=0;v<4;v++)if(u!==v)K.push([u,v]);check(4,K,2,3,true);
 for(let q of [2,3,4]){
  let F=field(q),G={N:6,t:2,src:[0,1],snk:[4,5],arcs:[[0,2],[1,2],[2,3],[3,4],[3,5]]},reachable=new Set;
  for(let a=0;a<q**G.arcs.length;a++){let z=a,x=[];for(let _ of G.arcs){x.push(z%q);z=Math.floor(z/q)}reachable.add(transfer(G,x,F).flat().join(","))}
  for(let a=0;a<q**4;a++){
   let z=a,T=Array.from({length:2},()=>Array(2).fill(0));for(let i=0;i<2;i++)for(let j=0;j<2;j++){T[i][j]=z%q;z=Math.floor(z/q)}
   let key=T.flat().join(","),P=program(G,F,Y=>Y.flat().join(",")===key);assert(P.identity()===reachable.has(key),"target mismatch");targets++;
  }

 }
 function targetSweep(G,q){
  let F=field(q),reachable=new Set;
  for(let a=0;a<q**G.arcs.length;a++){let z=a,x=[];for(let _ of G.arcs){x.push(z%q);z=Math.floor(z/q)}reachable.add(transfer(G,x,F).flat().join(","))}
  let witnessed=false;
  for(let a=0;a<q**4;a++){
   let z=a,T=Array.from({length:2},()=>Array(2).fill(0));
   for(let i=0;i<2;i++)for(let j=0;j<2;j++){T[i][j]=z%q;z=Math.floor(z/q)}
   let key=T.flat().join(","),P=program(G,F,Y=>Y.flat().join(",")===key),yes=P.identity();
   assert(yes===reachable.has(key),"shared-path target mismatch "+JSON.stringify({G,q,key}));
   if(yes&&!witnessed){assert(P.witness()!==null,"shared-path witness extraction");witnessed=true;witnesses++}
   targets++;
  }
  splitDags++;
 }
 // Extra DAGs exercise shared paths, a merge followed by a split, and direct terminal arcs.
 const sharedFan={N:6,t:2,src:[0,1],snk:[4,5],arcs:[[0,2],[0,3],[1,2],[1,3],[2,4],[2,5],[3,4],[3,5]]};
 const mergeFan={N:7,t:2,src:[0,1],snk:[5,6],arcs:[[0,2],[1,2],[2,3],[2,4],[3,5],[3,6],[4,5],[4,6]]};
 const directTerminal={N:5,t:2,src:[0,1],snk:[3,4],arcs:[[0,2],[0,3],[1,2],[1,4],[2,3],[2,4]]};
 for(const G of [sharedFan,mergeFan,directTerminal])targetSweep(G,2);
 return {graphs,tests,assignments,targets,witnesses,splitDags,maxBasis,maxStates};
}

console.log('PASS fixed-nullity54',JSON.stringify(regression()));

'use strict';
function regression(){
 const assert=(x,m)=>{if(!x)throw Error(m)};
 const key=(a,b)=>a<b?`${a},${b}`:`${b},${a}`;
 function quotient(n,B){
  const p=Array.from({length:n},(_,i)=>i), out=Array.from({length:n},()=>[]);
  function find(x){while(p[x]!==x){p[x]=p[p[x]];x=p[x]}return x}
  for(const [u,v] of B)out[u].push(v);
  for(const L of out)for(let j=1;j<L.length;j++)p[find(L[j])]=find(L[0]);
  const c=p.map((_,i)=>find(i)), e=new Set();let loop=false;
  for(const [u,v] of B){if(c[u]===c[v])loop=true;else e.add(key(c[u],c[v]))}
  return {c,e,loop};
 }
 function verify(H,n,B,C,bounded,oriented,regular){
  const q=quotient(n,B);assert(!q.loop,"loop");
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)assert((q.c[i]===q.c[j])===(C[i]===C[j]),"class");
  const map=new Map(C.map((x,i)=>[x,q.c[i]]));
  const e=new Set(H.map(([u,v])=>key(map.get(u),map.get(v))));
  assert(e.size===q.e.size&&[...e].every(x=>q.e.has(x)),"quotient edges");
  const ins=Array(n).fill(0),outs=Array(n).fill(0), a=new Set(B.map(([u,v])=>`${u},${v}`));
  assert(a.size===B.length,"duplicate arc");
  for(const [u,v] of B){assert(u!==v,"self");if(oriented)assert(!a.has(`${v},${u}`),"opposite");ins[v]++;outs[u]++}
  if(bounded)assert(ins.every(x=>x<=2)&&outs.every(x=>x<=2),"degree");
  if(regular)assert(ins.every(x=>x===2)&&outs.every(x=>x===2),"regular");
 }
 function euler(n,E){
  const adj=Array.from({length:n},()=>[]),used=Array(E.length).fill(false),ori=[],tours=[];
  E.forEach(([u,v],i)=>{adj[u].push([i,v]);adj[v].push([i,u])});
  for(let s=0;s<n;s++){
   while(adj[s].length&&used[adj[s].at(-1)[0]])adj[s].pop();
   if(!adj[s].length)continue;
   const stack=[[s,-1]], rev=[];
   while(stack.length){const u=stack.at(-1)[0];while(adj[u].length&&used[adj[u].at(-1)[0]])adj[u].pop();if(!adj[u].length){const [,e]=stack.pop();if(e>=0)rev.push(e)}else{const [e,v]=adj[u].pop();used[e]=true;ori[e]=[u,v];stack.push([v,e])}}
   const t=rev.reverse();for(let j=0;j<t.length;j++)assert(ori[t[j]][1]===ori[t[(j+1)%t.length]][0],"Euler order");tours.push(t);
  }
  assert(used.every(Boolean),"Euler missed edge");return {ori,tours};
 }
 function balanced(n,E){const d=Array(n).fill(0);for(const [u,v] of E){d[u]++;d[v]++}return euler(n+1,E.concat(d.flatMap((x,i)=>x%2?[[i,n]]:[]))).ori.slice(0,E.length)}
 function minimal(n,E){
  const keep=Array(n).fill(true),live=E.map(()=>true),ori=[];
  for(;;){let u=-1;for(let i=0;i<n;i++)if(keep[i]&&E.reduce((s,e,j)=>s+(live[j]&&e.includes(i)?1:0),0)<=1){u=i;break}if(u<0)break;keep[u]=false;E.forEach(([a,b],j)=>{if(live[j]&&(a===u||b===u)){ori[j]=[u,a===u?b:a];live[j]=false}})}
  const ids=E.map((_,i)=>i).filter(i=>live[i]), O=balanced(n,ids.map(i=>E[i]));ids.forEach((i,j)=>ori[i]=O[j]);return ori;
 }
 function make(n,O,bounded){
  const groups=Array.from({length:n},()=>[]),inc=Array.from({length:n},()=>[]),C=O.map(e=>e[0]);
  O.forEach(([u,v],i)=>{groups[u].push(i);inc[v].push(i)});
  for(let v=0;v<n;v++)if(!groups[v].length){groups[v].push(C.length);C.push(v)}
  const B=[];
  for(let v=0;v<n;v++){
   const L=groups[v],I=inc[v],s=L.length;
   if(!bounded){assert(s===1||I.length,"no incoming row");I.forEach((r,j)=>(j===0?L:[L[0]]).forEach(w=>B.push([r,w])))}
   else{assert(s-1<=I.length&&I.length<=s+1,"balance");I.forEach((r,j)=>{if(j<s-1)B.push([r,L[j]],[r,L[j+1]]);else B.push([r,L[j===s-1?0:s-1]])})}
  }return {B,C,n:C.length};
 }
 function regular(n,E,oriented){const {ori,tours}=euler(n,E);assert(tours.length===1,"not connected");const T=tours[0],groups=Array.from({length:n},()=>[]);ori.forEach(([u],i)=>groups[u].push(i));const next=[];for(const L of groups){assert(L.length>=2,"small class");L.forEach((e,i)=>next[e]=L[(i+1)%L.length])}const B=[];T.forEach((e,i)=>{const f=T[(i+1)%T.length];B.push([e,f],[e,next[f]])});verify(E,E.length,B,ori.map(e=>e[0]),true,oriented,true);return B}
 function treeCount(n,E){const adj=Array.from({length:n},()=>[]);for(const [u,v] of E){adj[u].push(v);adj[v].push(u)}const seen=new Set();let t=0;for(let u=0;u<n;u++)if(!seen.has(u)){const Q=[u];seen.add(u);let d=0;for(const v of Q){d+=adj[v].length;for(const w of adj[v])if(!seen.has(w)){seen.add(w);Q.push(w)}}if(d===2*(Q.length-1))t++}return t}
 function expand(n,E){let H=E.map(e=>e.slice()),N=n;const p=Array.from({length:n},(_,i)=>i);function f(x){return p[x]===x?x:p[x]=f(p[x])}for(const [u,v] of E)p[f(u)]=f(v);const reps=[...new Set(p.map((_,i)=>f(i)))];for(let j=1;j<reps.length;j++)H.push([reps[j-1],reps[j]]);for(const [u,v] of H.slice()){const w=N++;H.push([u,w],[v,w])}const old=N;for(let v=0;v<old;v++){const L=[v,N++,N++,N++,N++,N++];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if(Math.floor(i/2)!==Math.floor(j/2))H.push([L[i],L[j]])}return {n:N,H}}
 function color(q,k){if(q.loop)return false;const V=[...new Set(q.c)],A=new Map(V.map(v=>[v,[]]));for(const e of q.e){const [u,v]=e.split(",").map(Number);A.get(u).push(v);A.get(v).push(u)}V.sort((a,b)=>A.get(b).length-A.get(a).length);const c=new Map();function rec(i){if(i===V.length)return true;const v=V[i];for(let a=0;a<k;a++)if(A.get(v).every(w=>c.get(w)!==a)){c.set(v,a);if(rec(i+1))return true;c.delete(v)}return false}return rec(0)}
 let graphs=0,cliques=0,matrixCases=0,patternCases=0;
 for(let n=1;n<=5;n++){
  const K=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)K.push([i,j]);
  for(let s=0;s<2**K.length;s++){
   const H=K.filter((_,i)=>s>>i&1),m=H.length,t=treeCount(n,H),a=make(n,minimal(n,H),false),b=make(n,balanced(n,H),true);
   verify(H,a.n,a.B,a.C,false,true,false);assert(a.n===m+t&&a.B.length===m+a.n-n,"sharp order/arcs");verify(H,b.n,b.B,b.C,true,true,false);
   const x=expand(n,H);regular(x.n,x.H,true);graphs++;
  }
 }
 for(let k=3;k<=25;k++){
  const K=[];for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)K.push([i,j]);
  const a=make(k,balanced(k,K),true);verify(K,a.n,a.B,a.C,true,true,false);assert(a.n===k*(k-1)/2&&a.B.length===k*(k-2),"clique sharp");
  const M=K.slice();if(k===3)M.push(...K);else if(!(k%2))for(let i=0;i<k;i+=2)M.push([i,i+1]);assert(M.length===k*Math.max(2,Math.ceil((k-1)/2)),"regular size");regular(k,M,k%2===1&&k>=5);cliques++;
 }
 for(const [q,n] of [[2,4],[3,4],[4,3],[5,3]]){
  const P=[];for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j)P.push([i,j]);const lim=2**P.length,S=new Uint8Array(lim),count=q**P.length;
  const mul=q===4?((a,b)=>{let r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&4)a^=7}return r}):((a,b)=>a*b%q);
  const sub=q===4?((a,b)=>a^b):((a,b)=>(a-b+q)%q);
  const inv=a=>{for(let b=1;b<q;b++)if(mul(a,b)===1)return b;throw Error("inverse")};
  for(let z=0;z<count;z++){
   const A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>+(i===j)));let x=z,s=0;
   P.forEach(([u,v],i)=>{const a=x%q;x=Math.floor(x/q);A[u][v]=a;if(a)s|=1<<i});
   let r=0;for(let j=0;j<n;j++){let i=r;while(i<n&&!A[i][j])i++;if(i===n)continue;[A[i],A[r]]=[A[r],A[i]];const b=inv(A[r][j]);for(let h=j;h<n;h++)A[r][h]=mul(A[r][h],b);for(let t=r+1;t<n;t++){const c=A[t][j];for(let h=j;h<n;h++)A[t][h]=sub(A[t][h],mul(c,A[r][h]))}r++}
   if(r<=2)S[s]=1;matrixCases++;
  }
  for(let i=0;i<P.length;i++)for(let s=0;s<lim;s++)if(s>>i&1)S[s]|=S[s^(1<<i)];
  for(let s=0;s<lim;s++){const B=P.filter((_,i)=>!(s>>i&1));assert(Boolean(S[s])===color(quotient(n,B),q+1),`rank mismatch q=${q}, mask=${s}`);patternCases++}
 }
 return {graphs,cliques,matrixCases,patternCases,status:"PASS"};
}
console.log(JSON.stringify(regression()));

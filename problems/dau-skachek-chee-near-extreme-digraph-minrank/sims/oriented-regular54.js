'use strict';
function test(){
 const assert=(x,m)=>{if(!x)throw Error(m)};
 function euler(n,E){const A=Array.from({length:n},()=>[]);E.forEach(([u,v],i)=>A[u].push(i));const s=[[-1,0]],rev=[];while(s.length){const [i,u]=s.at(-1);if(A[u].length){const j=A[u].pop();s.push([j,E[j][1]])}else{if(i>=0)rev.push(i);s.pop()}}const T=rev.reverse();assert(T.length===E.length,"Euler length");T.forEach((e,i)=>assert(E[e][1]===E[T[(i+1)%T.length]][0],"Euler order"));return T}
 function verify(k,C,B,T){
  const n=C.length,ins=Array(n).fill(0),out=Array.from({length:n},()=>[]),edges=new Set(),A=new Set(),p=Array.from({length:n},(_,i)=>i);
  function f(x){return p[x]===x?x:p[x]=f(p[x])}
  for(const [u,v] of B){assert(C[u]!==C[v],"class loop");assert(!A.has(`${u},${v}`)&&!A.has(`${v},${u}`),"digon or duplicate");A.add(`${u},${v}`);ins[v]++;out[u].push(v);edges.add([C[u],C[v]].sort((a,b)=>a-b).join(","))}
  assert(ins.every(x=>x===2)&&out.every(L=>L.length===2),"degree");
  out.forEach(L=>p[f(L[0])]=f(L[1]));
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)assert((f(i)===f(j))===(C[i]===C[j]),"quotient");
  assert(edges.size===k*(k-1)/2,"clique");
  assert(T.length===n&&new Set(T).size===n,"cycle size");T.forEach((u,i)=>assert(A.has(`${u},${T[(i+1)%n]}`),"Hamilton cycle"));
 }
 function lift(k,E){const T=euler(k,E),L=Array.from({length:k},()=>[]),next=[],B=[];E.forEach(([u],i)=>L[u].push(i));L.forEach(S=>S.forEach((u,i)=>next[u]=S[(i+1)%S.length]));T.forEach((u,i)=>{const v=T[(i+1)%T.length];B.push([u,v],[u,next[v]])});verify(k,E.map(e=>e[0]),B,T);return E.length}
 function construct(k){
  if(k===3)return lift(3,[[0,1],[0,1],[1,2],[1,2],[2,0],[2,0]]);
  if(k===4){const C=[0,0,1,1,2,2,3,3,3],B=[];for(let i=0;i<3;i++){const j=(i+1)%3;B.push([2*i,2*j],[2*i,2*j+1],[6+i,2*i],[6+i,2*i+1]);for(let h=0;h<3;h++)if(h!==i)B.push([2*i+1,6+h])}verify(4,C,B,[6,0,3,8,4,1,7,2,5]);return 9}
  if(k%2){const E=[];for(let i=0;i<k;i++)for(let j=1;j<=(k-1)/2;j++)E.push([i,(i+j)%k]);return lift(k,E)}
  const s=k/2,T=[],d=Array(s).fill(0);
  // A near-regular tournament: cyclic regular tournament on s+1, remove vertex s.
  const modulus=s%2?s:s+1;for(let i=0;i<s;i++)for(let j=i+1;j<s;j++){const a=j-i<=(modulus-1)/2?[i,j]:[j,i];T.push(a);d[a[0]]++}
  const order=Array.from({length:s},(_,i)=>i).sort((a,b)=>d[a]-d[b]);const pos=[];order.forEach((v,i)=>pos[v]=i);
  const E=[];for(const [u,v] of T)E.push([pos[u],pos[v]],[s+pos[v],s+pos[u]]);
  for(let i=0;i<s;i++)for(let j=0;j<s;j++){
   if(i===j){E.push([i,s+j],[i,s+j]);continue}
   const diff=(j-i+s)%s,h=Math.floor(s/2),base=s%2?(s-3)/2:h-2;
   const extra=!(s%2)&&i<h&&j===(i-1+h)%h;
   if((diff>=1&&diff<=base)||extra)E.push([i,s+j]);else E.push([s+j,i]);
  }
  const inD=Array(k).fill(0),outD=Array(k).fill(0),A=new Set();for(const [u,v] of E){inD[v]++;outD[u]++;assert(!A.has(`${v},${u}`),"quotient digon");A.add(`${u},${v}`)}
  assert(inD.every(x=>x===s)&&outD.every(x=>x===s),"balanced even clique");return lift(k,E)
 }
 const sizes={2:construct(3)};for(let k=3;k<=100;k++){const n=construct(k);assert(n===(k===4?9:k*Math.max(2,Math.ceil((k-1)/2))),"wrong order");sizes[k]=n}
 // Exhaust all tournament orientations with one matching duplicated, k=4.
 const K=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];let feasible=0;
 for(let mask=0;mask<64;mask++){const a=Array(4).fill(0);for(let i=0;i<6;i++){const [u,v]=K[i],x=mask>>i&1?v:u;a[x]+=(i===0||i===5)?2:1}if(a.every(x=>x===2))feasible++}
 assert(feasible===0,"unexpected n8 solution");
 return {status:"PASS",cases:Object.keys(sizes).length,exceptional:{2:6,3:6,4:9},k100:sizes[100],k4Orientations:64};
}
console.log(JSON.stringify(test()));

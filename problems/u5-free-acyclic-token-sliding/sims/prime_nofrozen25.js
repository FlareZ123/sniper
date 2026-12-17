function assert(x,msg="assertion"){if(!x)throw Error(msg)}

function range(n){return Array.from({length:n},(_,i)=>i)}

function comb(A,k){if(k===0)return [[]];const out=[];for(let i=0;i+k<=A.length;i++)for(const r of comb(A.slice(i+1),k-1))out.push([A[i],...r]);return out}

function pop(s){let k=0;while(s){s&=s-1;k++}return k}

function prime(A){
 const n=A.length;
 for(let a=0;a<n;a++)for(let b=a+1;b<n;b++){
  const M=new Set([a,b]);let changed=true;
  while(changed&&M.size<n){changed=false;for(let v=0;v<n;v++)if(!M.has(v)){
   const z=A[v][M.values().next().value];if([...M].some(u=>A[v][u]!==z)){M.add(v);changed=true}
  }}
  if(M.size<n)return false
 }
 return true
}

function triangle(A,a,b,c){return A[a][b]&&A[b][c]&&A[c][a]||A[b][a]&&A[c][b]&&A[a][c]}

function scc(A){
 const n=A.length,seen=new Uint8Array(n),order=[],rev=range(n).map(()=>[]);
 for(let i=0;i<n;i++)for(const j of A[i])rev[j].push(i);
 for(let i=0;i<n;i++)if(!seen[i]){
  const st=[[i,0]];seen[i]=1;
  while(st.length){const p=st.at(-1),v=p[0];if(p[1]<A[v].length){const w=A[v][p[1]++];if(!seen[w]){seen[w]=1;st.push([w,0])}}else{order.push(v);st.pop()}}
 }
 seen.fill(0);const out=[];
 for(const i of order.reverse())if(!seen[i]){const q=[i];seen[i]=1;for(let z=0;z<q.length;z++)for(const j of rev[q[z]])if(!seen[j]){seen[j]=1;q.push(j)}out.push(q)}
 return [out,rev]
}

function literal(A,k){
 const n=A.length,tri=comb(range(n),3).filter(t=>triangle(A,...t)).map(t=>t.reduce((s,j)=>s|(1<<j),0));
 const legal=s=>tri.every(t=>(s&t)!==t);
 const X=comb(range(n),k).map(t=>t.reduce((s,j)=>s|(1<<j),0)).filter(legal).sort((a,b)=>a-b);
 const I=new Map(X.map((s,i)=>[s,i])),G=X.map(()=>[]),E=[];
 for(let i=0;i<X.length;i++){
  const s=X[i];if(range(n).some(j=>!(s&(1<<j))&&legal(s|(1<<j))))E.push(i);
  for(let u=0;u<n;u++)if((s>>>u)&1)for(let v=0;v<n;v++)if(!((s>>>v)&1)&&A[u][v]){
   const j=I.get(s^(1<<u)^(1<<v));if(j!==undefined)G[i].push(j)
  }
 }
 const [C,R]=scc(G);
 function allReach(g){const q=E.slice(),seen=new Set(q);for(let z=0;z<q.length;z++)for(const j of g[q[z]])if(!seen.has(j)){seen.add(j);q.push(j)}return seen.size===X.length}
 return {X,G,R,C,E,allForward:allReach(R),allReverse:allReach(G)}
}

function three(sizes,orders){
 let start=0;const C=sizes.map(w=>{const L=range(w).map(i=>start+i);start+=w;return L});
 const A=range(start).map(()=>range(start).map(()=>false));let z=0;
 for(const L of C)for(const [i,j] of comb(L,2))A[i][j]=true;
 for(const [a,b] of comb(range(3),2)){
  const O=new Set(orders[z++]);let x=0,y=0;const L=range(sizes[a]+sizes[b]).map(i=>O.has(i)?C[a][x++]:C[b][y++]);
  for(const [i,j] of comb(L,2))A[i][j]=true
 }
 return A
}

function smaller(){
 const out=[];
 for(let n=3;n<=7;n++){
  let N=0,P=0,levels=0;
  for(let a=1;3*a<=n;a++)for(let b=a;2*b<=n-a;b++){
   const S=[a,b,n-a-b],O=comb(range(3),2).map(([i,j])=>comb(range(S[i]+S[j]),S[i]));
   for(const x of O[0])for(const y of O[1])for(const z of O[2]){
    N++;const A=three(S,[x,y,z]);if(!prime(A))continue;P++;
    for(let k=1;k<=n;k++){const q=literal(A,k);if(!q.X.length)continue;levels++;
     assert(q.C.length===1||q.G.some(L=>!L.length)||q.R.some(L=>!L.length),JSON.stringify({n,S,k,A}))
    }
   }
  }
  out.push({n,representations:N,primeRepresentations:P,levels})
 }
 return out
}

function family(p){
 const a=3*p,m=2*p+1,n=a+2*m+1,z=n-1;
 const A=range(n).map(()=>range(n).map(()=>false));
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
  let f;
  if(j<a)f=j>=i+2;
  else if(j===z)f=i<a?i!==a-3:(i-a)%2===1;
  else f=true;
  A[i][j]=f;A[j][i]=!f
 }
 const colors=range(n).map(i=>i<a?i%3:i===z?1:(i-a)%2===0?0:2);
 return {A,colors,k:2*m+1,a,m,z}
}

function binom(n,k){let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;return r}

function regression(){
 const M=[222,28,248,208,128,219,146,2],A=M.map(x=>range(8).map(i=>!!((x>>>i)&1)));
 assert(prime(A));const q=literal(A,5),cycles=q.C.map(L=>L.map(i=>q.X[i]).sort((a,b)=>a-b)).sort((a,b)=>a.length-b.length);
 assert(q.X.length===19&&q.C.length===2&&JSON.stringify(cycles[0])==="[217,220,248]");
 assert(q.G.every(x=>x.length)&&q.R.every(x=>x.length)&&q.allForward&&q.allReverse);
 assert(literal(A,6).X.length===3&&literal(A,7).X.length===0);
 const small=smaller(),families=[];
 for(let p=1;p<=12;p++){
  const {A,colors,k,a,m,z}=family(p),n=A.length;
  assert(prime(A),`nonprime ${p}`);
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let h=j+1;h<n;h++)if(triangle(A,i,j,h))assert(new Set([colors[i],colors[j],colors[h]]).size===3);
  if(p<=2){
   const q=literal(A,k),count=range(2*p).reduce((s,j)=>s+binom(2*m,j),0);
   assert(q.C.length===count&&q.E.length===q.X.length&&q.X.every(s=>!((s>>>z)&1)));
   assert(q.G.every(x=>x.length)&&q.R.every(x=>x.length));
   families.push({p,n,k,states:q.X.length,scc:q.C.length})
  }
 }
 return {witness:{states:q.X.length,scc:cycles.map(x=>x.length),noFrozenBoth:true,augmentationBoth:true},small,families,primeFamilyChecks:12}
}
console.log(JSON.stringify(regression()));

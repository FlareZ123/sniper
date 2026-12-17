function assert(x,msg="assertion"){if(!x)throw Error(msg)}

function combinations(A,k){
 if(k===0)return [[]]; const R=[];for(let i=0;i+k<=A.length;i++)for(const p of combinations(A.slice(i+1),k-1))R.push([A[i],...p]);return R
}

function triangle(A,x,y,z){return (A[x][y]&&A[y][z]&&A[z][x])||(A[y][x]&&A[z][y]&&A[x][z])}

function trans(A,V){return !combinations(V,3).some(t=>triangle(A,...t))}

function mink(a,b){const out=new Set();for(const x of a)for(const y of b)out.add(x+y);return out}

function union(a,b){for(const x of b)a.add(x);return a}

function range(n){return Array.from({length:n},(_,i)=>i)}

function eq(a,b){return a.size===b.size&&[...a].every(x=>b.has(x))}

function reference(A,S,B){
 const n=A.length,SS=new Set(S),Q=[];
 const inds=m=>range(n).filter(i=>(m>>>i)&1);
 for(let m=0;m<(1<<n);m++){const V=inds(m);if(trans(A,V)&&!range(n).some(j=>!((m>>>j)&1)&&trans(A,[...V,j])))Q.push(m)}
 const MM=new Set(Q),rev=new Map(Q.map(m=>[m,[]])),ex=new Set();
 for(const m of Q)for(const i of S)if((m>>>i)&1)for(let j=0;j<n;j++)if(!((m>>>j)&1)&&A[i][j]){
  const t=m^(1<<i)^(1<<j);if(!trans(A,inds(t)))continue;
  if(!SS.has(j)||!MM.has(t))ex.add(m);else rev.get(t).push(m)
 }
 const q=[...ex],vis=new Set(q);for(let z=0;z<q.length;z++)for(const u of rev.get(q[z]))if(!vis.has(u)){vis.add(u);q.push(u)}
 const out=new Set();for(const m of Q)if(!vis.has(m)){let p=new Set([0]);for(const i of inds(m))p=mink(p,B[i]);union(out,p)}
 return [out,Q.length,Q.length-vis.size]
}

function scan(A,C,S,B){
 const n=A.length,s=S.length,K=1<<s,SS=new Set(S),H=new Set(range(n).filter(i=>!SS.has(i)));
 const col=[],pos=[];C.forEach((L,c)=>L.forEach((v,i)=>{col[v]=c;pos[v]=i}));
 const t=C.map(L=>range(n).map(u=>{const i=L.findIndex(v=>A[u][v]);return i<0?L.length:i}));
 const pfx=C.map(L=>{const p=[0];for(const v of L)p.push(p.at(-1)+ +H.has(v));return p});
 const exists=(c,a,b,self)=>a<b&&pfx[c][b]-pfx[c][a]- +(self>=0&&col[self]===c&&a<=pos[self]&&pos[self]<b)>0;
 const pairs=combinations(range(s),2),pairmask=range(n).map(h=>pairs.reduce((m,[a,b],j)=>m|(triangle(A,h,S[a],S[b])?1n<<BigInt(j):0n),0n));
 const sets=range(K).map(m=>range(s).filter(j=>(m>>>j)&1));
 const internally=sets.map(V=>trans(A,V.map(j=>S[j])));
 const contained=range(K).map(m=>pairs.reduce((p,[a,b],j)=>p|(((m>>>a)&1)&&((m>>>b)&1)?1n<<BigInt(j):0n),0n));
 const bit=(m,j)=>(m>>BigInt(j))&1n;
 function gap(last,heads,prev,nxt,add,slide){
  const pre=C.map((L,c)=>Math.max(0,...last.filter(v=>v>=0).map(v=>t[c][v])));
  const end=C.map((L,c)=>Math.min(L.length,...heads.filter(v=>v>=0).map(v=>t[c][v])));
  const before=S.map(u=>prev>=0&&A[u][prev]),after=S.map(u=>nxt>=0&&A[nxt][u]);
  for(let m=0;m<K;m++){
   const V=sets[m];if(!internally[m]||V.some(j=>before[j]&&after[j]))continue;
   const E=V.filter(j=>before[j]),L=V.filter(j=>after[j]),M=V.filter(j=>!before[j]&&!after[j]);
   M.sort((a,b)=>a===b?0:A[S[a]][S[b]]?-1:1);
   for(let c=0;c<3;c++)for(let i=0;i<=M.length;i++){
    const a=Math.max(pre[c],...[...E,...M.slice(0,i)].map(j=>t[c][S[j]]));
    const b=Math.min(end[c],...[...L,...M.slice(i)].map(j=>t[c][S[j]]));
    if(exists(c,a,b,nxt))add|=1n<<BigInt(m);
    for(let u=0;u<s;u++)if(!((m>>>u)&1)&&exists(c,Math.max(a,t[c][S[u]]),b,nxt))slide|=1n<<BigInt(m*s+u)
   }
  }
  return [add,slide]
 }
 function terminal(W,P,add,slide){
  const ok=sets.map((V,m)=>internally[m]&&!(P&contained[m])&&V.every(j=>W[j]!==2));
  const M=range(K).filter(m=>ok[m]&&!bit(add,m)&&!range(s).some(j=>!((m>>>j)&1)&&ok[m|(1<<j)]));
  const Z=new Set(M),rev=new Map(M.map(m=>[m,[]])),ex=new Set();
  for(const m of M)for(const i of sets[m]){
   const d=m^(1<<i);if(bit(slide,d*s+i))ex.add(m);
   for(let j=0;j<s;j++)if(!((m>>>j)&1)&&A[S[i]][S[j]]){
    const t=d|(1<<j);if(!ok[t])continue;
    if(!Z.has(t))ex.add(m);else rev.get(t).push(m)
   }
  }
  const q=[...ex],vis=new Set(q);for(let z=0;z<q.length;z++)for(const u of rev.get(q[z]))if(!vis.has(u)){vis.add(u);q.push(u)}
  return new Set(M.filter(m=>!vis.has(m)).map(m=>sets[m].length))
 }
 const memo=new Map();
 function dp(last,heads,W,P,add,slide){
  const key=[last.join(","),heads.join(","),W.join(""),P,add,slide].join("|");
  if(memo.has(key))return memo.get(key);
  const old=last.filter(v=>v>=0),active=heads.filter(v=>v>=0);
  const prev=old.find(v=>old.every(u=>u===v||A[u][v]))??-1;
  const nxt=active.find(v=>active.every(u=>u===v||A[v][u]))??-1;
  let out=new Set();
  if(active.length&&(nxt<0||old.some(u=>!A[u][nxt]))){memo.set(key,out);return out}
  [add,slide]=gap(last,heads,prev,nxt,add,slide);
  if(nxt<0)out=terminal(W,P,add,slide);
  else{
   const c=col[nxt],l=last.slice();l[c]=nxt;
   const w=W.map((v,j)=>v===2||(v===1&&A[nxt][S[j]])?2:v===1||!A[nxt][S[j]]?1:0);
   for(const v of [-1,...C[c].slice(pos[nxt]+1).filter(v=>H.has(v))]){
    const h=heads.slice();h[c]=v;union(out,mink(B[nxt],dp(l,h,w,P|pairmask[nxt],add,slide)))
   }
  }
  memo.set(key,out);return out
 }
 const out=new Set(),opts=C.map(L=>[-1,...L.filter(v=>H.has(v))]);
 for(const a of opts[0])for(const b of opts[1])for(const c of opts[2])union(out,dp([-1,-1,-1],[a,b,c],range(s).map(()=>0),0n,0n,0n));
 return [out,memo.size]
}

function cyclic(A,S,B){
 const n=A.length,r=(n-1)/2,SS=new Set(S),rev=range(n).map(()=>[]),ex=[];
 for(let a=0;a<n;a++)if(SS.has((a+r)%n)){
  const v=(a+n-1)%n;if(!SS.has(v))ex.push(a);else rev[v].push(a)
 }
 const q=ex.slice(),vis=new Set(q);for(let z=0;z<q.length;z++)for(const u of rev[q[z]])if(!vis.has(u)){vis.add(u);q.push(u)}
 const out=new Set();for(let a=0;a<n;a++)if(!vis.has(a)){let p=new Set([0]);for(let j=0;j<=r;j++)p=mink(p,B[(a+j)%n]);union(out,p)}
 return out
}

function regression(){
 let seed=25;const rand=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;
 function shuffle(A){for(let i=A.length-1;i>0;i--){const j=rand(i+1);[A[i],A[j]]=[A[j],A[i]]}return A}
 function three(sizes){
  let start=0;const C=sizes.map(w=>{const L=range(w).map(i=>start+i);start+=w;return L});
  const A=range(start).map(()=>range(start).map(()=>false));
  for(const L of C)for(const [i,j] of combinations(L,2))A[i][j]=true;
  for(const [a,b] of combinations(range(3),2)){
   const M=shuffle([...C[a].map(()=>a),...C[b].map(()=>b)]),p=[0,0,0];
   const L=M.map(c=>C[c][p[c]++]);for(const [i,j] of combinations(L,2))A[i][j]=true
  }
  return [A,C]
 }
 let instances=0,states=0,sealed=0,dpstates=0,cyclicCases=0;
 for(let n=1;n<=10;n++)for(let z=0;z<100;z++){
  const p=[0,rand(n+1),rand(n+1),n].sort((a,b)=>a-b);
  const [A,C]=three(range(3).map(i=>p[i+1]-p[i]));
  const S=shuffle(range(n)).slice(0,rand(Math.min(n,4)+1)).sort((a,b)=>a-b);
  const B=range(n).map(i=>S.includes(i)?new Set([1]):new Set([2,...range(5).map(x=>x+3).filter(()=>rand(7)<3)]));
  const [x,d]=scan(A,C,S,B),[y,m,e]=reference(A,S,B);
  assert(eq(x,y),JSON.stringify({n,S,C,x:[...x],y:[...y]}));instances++;states+=m;sealed+=e;dpstates+=d
 }
 for(let n=3;n<=13;n+=2){
  const A=range(n).map(i=>range(n).map(j=>{const d=(j-i+n)%n;return d>0&&d<=(n-1)/2}));
  for(let z=0;z<100;z++){
   const S=range(n).filter(()=>rand(7)<3),B=range(n).map(i=>new Set(S.includes(i)?[1]:[2,3]));
   assert(eq(cyclic(A,S,B),reference(A,S,B)[0]));cyclicCases++
  }
 }
 return {instances,states,sealed,dpstates,cyclicCases}
}
console.log(JSON.stringify(regression()));

// Independent Agent7 exact all-order motif automata and local connector enumeration.
function audit(){
const motifs={E:[[0,1],[1,0]],T:[[0,1,1],[1,0,1],[1,1,0]],Q:[[0,2,1,1],[2,0,1,1],[1,1,0,2],[1,1,2,0]]};
const assert=(ok,msg)=>{if(!ok)throw Error(msg)};
function successors(s,p,m){
 let D=motifs[m],k=s.length,n=D.length-1,ans=new Map();
 for(let x=0;x<k**n;x++){
  let a=Array.from({length:n},(_,i)=>Math.floor(x/k**i)%k);
  if(a.some((c,j)=>p[c]+D[0][j+1]<=s[c]))continue;
  if(a.some((c,i)=>a.some((d,j)=>j<i&&c===d&&D[i+1][j+1]<=s[c])))continue;
  let q=s.map((r,i)=>Math.min(r,p[i]+D[0][1]));a.forEach((c,j)=>q[c]=Math.min(q[c],D[1][j+1]));ans.set(q.join(","),q);
 }
 return ans.values();
}
function automaton(s,ms,extra=[]){
 let P=[],I=new Map(),R=Object.fromEntries(ms.map(m=>[m,[]]));
 const add=p=>{let key=p.join(",");if(!I.has(key)){I.set(key,P.length);P.push(p)}return I.get(key)};
 for(let i=0;i<s.length;i++)add(s.map((r,j)=>i===j?0:r));extra.forEach(add);
 for(let i=0;i<P.length;i++)for(let m of ms){let row=0n;for(let q of successors(s,P[i],m))row|=1n<<BigInt(add(q));R[m].push(row)}
 return {P,I,R};
}
function image(x,R){let y=0n;for(let i=0;x!==0n;i++,x>>=1n)if(x&1n)y|=R[i];return y}
const mul=(A,B)=>A.map(a=>image(a,B));
const diagonal=A=>A.some((x,i)=>(x&(1n<<BigInt(i)))!==0n);
const key=A=>A.toString();
function unique(A){return [...new Map(A.map(x=>[key(x),x])).values()]}
function closure(A,G,combine){let Q=unique(A),S=new Set(Q.map(key));for(let a of Q)for(let b of G){let c=combine(a,b),k=key(c);if(!S.has(k)){S.add(k);Q.push(c)}}return Q}
function powers(E){let A=[E],keys=new Set([key(E)]);while(true){let a=mul(A.at(-1),E),k=key(a);if(keys.has(k)){assert(k===key(A.at(-1)),"edge powers not eventually fixed");return A}keys.add(k);A.push(a)}}
let results=[];
for(let s of [[1,2,3,3],[1,2,2,4],[2,2,2,2,4],[1,2,3,4,5]]){
 let {P,R}=automaton(s,["E","T"]),E=powers(R.E),G=unique(E.slice(1).map(e=>mul(R.T,e))),S=closure(G,G,mul),bad=E.slice(1).flatMap((e,i)=>diagonal(mul(R.T,e))?[]:[i+2]);
 assert(S.every(a=>G.every(b=>diagonal(mul(a,b)))),"triangle multi-block");
 assert(JSON.stringify(bad)===JSON.stringify(s.join(",")==="1,2,3,3"||s.length===5&&s[0]===1?[2]:[]),"triangle exceptions");
 results.push({kind:"triangle",s,states:P.length,edgePowers:E.length,generators:G.length,semigroup:S.length,bad});
}
for(let s of [[1,2,3,4],[2,2,2,2,4]]){
 let {P,R}=automaton(s,["E","T","Q"]),E=powers(R.E),G=unique(E.slice(1).map(e=>mul(R.Q,e))),S=closure(G,G,mul),bad1=E.slice(1).flatMap((e,i)=>diagonal(mul(R.Q,e))?[]:[i+2]),bad2=G.flatMap((a,i)=>G.flatMap((b,j)=>diagonal(mul(a,b))?[]:[[i+2,j+2]]));
 let triples=unique(G.flatMap(a=>G.flatMap(b=>G.map(c=>mul(mul(a,b),c)))));
 if(s[0]===2){assert(key(bad1)==="2,3"&&key(bad2)==="2,2","square exceptions");let K=new Set(triples.map(key));assert(triples.every(a=>diagonal(a)&&G.every(b=>K.has(key(mul(a,b))))),"square triple closure");}
 else assert(S.every(diagonal),"square all products");
 let I=0n,F=0n;
 P.forEach((p,i)=>{
  let z=p.indexOf(0);
  for(let b=0;b<s.length;b++)for(let c=0;c<b;c++)if(z!==b&&z!==c&&p.every((r,j)=>r===(j===z?0:j===b||j===c?1:s[j])))I|=1n<<BigInt(i);
  if(p.filter((r,j)=>r===s[j]).length>=2)F|=1n<<BigInt(i);
 });
 let sets=closure(E.slice(1).map(e=>image(I,e)),G,image);
 assert(sets.every(a=>(a&F)!==0n),"square endpoint");
 results.push({kind:"square",s,states:P.length,edgePowers:E.length,generators:G.length,semigroup:S.length,bad1,bad2,endpointSets:sets.length,triples:triples.length});
}
{
 let s=[2,2,2,2,3],seed=[0,1,2].map(z=>s.map((_,i)=>i===z?0:i===3?2:1));
 let {P,I,R}=automaton(s,["E","T"],seed),E=powers(R.E),G=unique(E.map(e=>mul(e,R.T))),initial=unique(seed.flatMap(q=>E.slice(1).map(e=>image(1n<<BigInt(I.get(key(q))),mul(e,R.T))))),sets=closure(initial,G,image);
 for(let z=0;z<3;z++){
  let F=0n;P.forEach((q,i)=>{if(q[z]===0&&q.slice(0,3).every((r,j)=>j===z||r===2)&&q[4]===3)F|=1n<<BigInt(i)});
  assert(sets.every(a=>E.slice(1).every(e=>(image(a,e)&F)!==0n)),"branching terminal");
 }
 let H=unique(E.map(e=>mul(R.T,e))),S=closure(H,H,mul);
 assert(!diagonal(H[0])&&E.slice(1).every(e=>diagonal(mul(R.T,e)))&&S.every(a=>H.every(b=>diagonal(mul(a,b)))),"branching cycle");
 results.push({kind:"branching",states:P.length,powers:E.length,initial:initial.length,sets:sets.length,semigroup:S.length});
}
const perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]];
function connector(L,a,b,ca,cb){
 let A=[...a],B=[...b],s=[2,2,2,2,3];if(ca!==null)A[ca]=4;if(cb!==null)B[cb]=4;
 for(let x=0;x<4**(L-1);x++){
  let w=[A[0],...Array.from({length:L-1},(_,i)=>Math.floor(x/4**i)%4),B[0]];
  if(w.some((c,i)=>w.some((d,j)=>j<i&&c===d&&i-j<=s[c])))continue;
  if(w.some((c,i)=>i>0&&A.slice(1).includes(c)&&i+1<=s[c]))continue;
  if(w.some((c,i)=>i<L&&B.slice(1).includes(c)&&L-i+1<=s[c]))continue;
  if(A.slice(1).some(c=>B.slice(1).includes(c)&&L+2<=s[c]))continue;
  return true;
 }return false;
}
let n=0;for(let a of perms)for(let b of perms){
 let [p,m]=a,[q,l]=b;
 assert(connector(2,a,b,1,1)===(p!==q),"length 2");
 assert(connector(3,a,b,1,1)===(m!==q||l!==p),"length 3");
 assert(connector(4,a,b,1,1)===(p===q||m!==l),"length 4");
 assert(connector(3,a,b,0,1)&&connector(4,a,b,0,1),"chosen F-F");
 assert(connector(3,a,b,0,null)===(p!==q)&&connector(4,a,b,0,null),"chosen F-N");n+=7;
}results.push({kind:"connector",cases:n});
return results;
}
console.log(JSON.stringify(audit(),null,2));

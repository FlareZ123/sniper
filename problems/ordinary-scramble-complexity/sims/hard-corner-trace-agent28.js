// Exhaustive small-graph corroboration of hard-corner trace deciders.
// Node.js, no dependencies; explicit vertex-cover and orientation oracle.
function run() {
 const pop=x=>{let p=0;while(x){x&=x-1;p++}return p};
 const assert=(x,msg)=>{if(!x)throw Error(msg)};
 let seed=281542026;const rand=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;
 let graphs=0,thresholds=0,yes=0,hardPairs=0,zeroTransversal=0,positiveTransversal=0,maxZ=0,maxMarkers=0,lowSlack=0,hardGraphYes=0,sharedPortCases=0;
 const examples=[];
 function graph(n,edges,label) {
  const full=(1<<n)-1,N=full+1,adj=Array(n).fill(0);
  for(const [u,v,w] of edges){assert(w>0,"weight");adj[u]|=1<<v;adj[v]|=1<<u}
  function components(U){const C=[];while(U){let A=U&-U,B=A;while(B){const p=B&-B;B^=p;const i=31-Math.clz32(p);const a=adj[i]&U&~A;A|=a;B|=a}C.push(A);U&=~A}return C}
  if(components(full).length!==1)return;
  graphs++;const cap=Array.from({length:N},(_,s)=>edges.reduce((a,[u,v,w])=>a+(((s>>u)^(s>>v))&1)*w,0));
  const order=Array.from({length:N},(_,x)=>x).sort((a,b)=>pop(a)-pop(b)||a-b);
  const vcCache=new Map();
  function vc(part){
   const key=part.filter(Boolean).sort((a,b)=>a-b).join(",");
   if(vcCache.has(key))return vcCache.get(key);
   const id=Array(n);part.forEach((s,j)=>{for(let v=0;v<n;v++)if(s&(1<<v))id[v]=j});
   const cross=edges.filter(([u,v])=>id[u]!==id[v]).map(([u,v])=>(1<<u)|(1<<v));
   const ans=pop(order.find(H=>cross.every(e=>H&e)));vcCache.set(key,ans);return ans;
  }
  const pairs=[];
  for(let S=1;S<full;S++)if(cap[S]<n)for(let T=S+1;T<full;T++)if(cap[S]===cap[T]){
   const I=S&T;if(cap[I]>cap[S]||I===S||I===T)continue;
   const q=Math.min(vc([I,S&~T,full^S]),vc([I,T&~S,full^T]));
   // Average edge-count partition estimate, even though hitting counts vertices.
   assert(2*q<=2*cap[S]+cap[I],"three-cover bound");
   if(q>cap[S])pairs.push([cap[S],q,S^T]);
  }
  function oracle(h,r){
   const splits=Array.from({length:N},(_,s)=>s).filter(s=>!(s&1)&&cap[s]<r);
   const Cset=new Set();const req=[];
   for(let H=0;H<N;H++)if(pop(H)===h-1){
    const choices=components(full^H).map(C=>{
     let a=0n,b=0n;
     for(let i=0;i<splits.length;i++){const S=splits[i],p=1n<<BigInt(i);
      if(!(C&~S))a|=p;else if(!(C&S))b|=p;
     }
     return {a,b,C};
    });
    const key=choices.map(c=>`${c.a}/${c.b}`).sort().join(",");
    if(!Cset.has(key)){Cset.add(key);req.push(choices)}
   }
   function search(a,b,rest){
    let best=null,idx=-1;
    const todo=[];
    for(const choices of rest){
     if(choices.some(c=>(c.a&~a)===0n&&(c.b&~b)===0n))continue;
     const feasible=choices.filter(c=>!(c.a&b)&&!(c.b&a));
     if(!feasible.length)return null;
     if(!best||feasible.length<best.length){best=feasible;idx=todo.length}
     todo.push(feasible);
    }
    if(!todo.length)return a;
    const tail=todo.filter((_,i)=>i!==idx);
    for(const c of best){const sol=search(a|c.a,b|c.b,tail);if(sol!==null)return sol}
    return null;
   }
   const a=search(0n,0n,req);if(a===null)return null;
   const lookup=new Map(splits.map((s,i)=>[s,!!(a&(1n<<BigInt(i)))]));
   const allowed=S=>S&1?!lookup.get(full^S):lookup.get(S);
   for(const H of order.filter(x=>pop(x)===h-1)){
    assert(components(full^H).some(C=>splits.every(S=>allowed(S)?!!(C&S):!!(C&(full^S)))),"oracle witness");
   }
   return allowed;
  }
  for(let h=2;h<=n;h++)for(let r=2;r<=h;r++){
   thresholds++;
   const ds=[...new Set(pairs.filter(([a,q])=>a<r&&q>=h).map(p=>p[2]))];
   hardPairs+=ds.length;
   const Z=order.find(z=>ds.every(s=>s&z)),z=pop(Z);maxZ=Math.max(maxZ,z);
   if(z===0)zeroTransversal++;else positiveTransversal++;
   if(3*(r-1)<2*h){assert(z===0,"slack must imply no dangerous pairs");lowSlack++}
   const allow=oracle(h,r);if(!allow)continue;yes++;if(z>0)hardGraphYes++;
   const shores=Array.from({length:N},(_,s)=>s).filter(s=>cap[s]<r);
   for(const S of shores)for(const T of shores)if((S&T)===S&&allow(S))assert(allow(T),"upward");
   let marks=Z,depth=0;
   function refine(group,dep){
    depth=Math.max(depth,dep);
    const A=group.filter(allow),B=group.filter(s=>!allow(s));
    if(!A.length||!B.length)return;
    const a=Math.min(...A.map(s=>cap[s])),b=Math.min(...B.map(s=>cap[s]));
    const AA=A.filter(s=>cap[s]===a),BB=B.filter(s=>cap[s]===b);
    const I=AA.reduce((p,s)=>p&s,full),U=BB.reduce((p,s)=>p|s,0);
    assert(group.includes(I)&&allow(I)&&cap[I]===a,"allowed lattice");
    assert(group.includes(U)&&!allow(U)&&cap[U]===b,"forbidden lattice");
    const v=(I&~U)&-(I&~U);assert(v,"separator");
    marks|=v;
    refine(group.filter(s=>s&v),dep+1);refine(group.filter(s=>!(s&v)),dep+1);
   }
   const traceClasses=new Map();
   for(const S of shores){const q=S&Z;if(!traceClasses.has(q))traceClasses.set(q,[]);traceClasses.get(q).push(S)}
   for(const group of traceClasses.values())refine(group,0);
   assert(depth<=2*(r-1)+1,"depth bound");
   const mm=new Map();for(const S of shores){const tr=S&marks;if(mm.has(tr))assert(mm.get(tr)===allow(S),"trace decision");else mm.set(tr,allow(S))}
   maxMarkers=Math.max(maxMarkers,pop(marks));
   if(z===0&&3*(r-1)>=2*h&&shores.some(s=>3*cap[s]>=2*h))sharedPortCases++;
   if(z>0&&examples.length<6)examples.push({label,n,h,r,z,marks:pop(marks)});
  }
 }
 for(let n=2;n<=5;n++){
  const es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j,1]);
  for(let m=0;m<1<<es.length;m++)graph(n,es.filter((_,j)=>m&(1<<j)),"simple-exhaustive");
 }
 for(let n=5;n<=7;n++)for(let j=0;j<90;j++){
  const es=[];for(let i=0;i<n;i++)for(let l=i+1;l<n;l++)if(rand(5)<2)es.push([i,l,1+rand(3)]);
  graph(n,es,"weighted-seeded");
 }
 for(let n=3;n<=7;n++)for(let w=1;w<=4;w++)graph(n,Array.from({length:n},(_,i)=>[i,(i+1)%n,w]),"weighted-cycle");
 return {graphs,thresholds,yes,hardPairs,zeroTransversal,positiveTransversal,maxZ,maxMarkers,lowSlack,hardGraphYes,sharedPortCases,examples};
}
console.log(JSON.stringify(run(),null,2));

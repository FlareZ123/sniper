// Agent 33. Diagnostics for the witness-preserving contraction lemma.
// This is not an implementation of the complete FPT decision algorithm.
function run() {
 const assert=(x,msg)=>{if(!x)throw Error(msg)};
 let state=332026;const rnd=n=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n};
 const conn=(n,E,A)=>{if(!A.length)return false;const allowed=new Set(A),vis=new Set([A[0]]);let more=true;while(more){more=false;for(const [u,v] of E)if(allowed.has(u)&&allowed.has(v)&&vis.has(u)!==vis.has(v)){vis.add(u);vis.add(v);more=true}}return vis.size===A.length};
 const sw=(W)=>{let N=W.length;if(N<2)return Infinity;W=W.map(r=>r.slice());let best=Infinity,act=Array.from({length:N},(_,i)=>i);while(act.length>1){let prev=-1,last=-1,used=new Set,weight=Array(N).fill(0);for(let i=0;i<act.length;i++){last=act.filter(x=>!used.has(x)).reduce((a,b)=>weight[a]>=weight[b]?a:b);if(i===act.length-1){best=Math.min(best,weight[last]);for(const x of act)if(x!==last&&x!==prev)W[prev][x]=W[x][prev]=W[prev][x]+W[last][x];act=act.filter(x=>x!==last);break}used.add(last);prev=last;for(const x of act)if(!used.has(x))weight[x]+=W[last][x]}}return best};
 let graphs=0,triangles=0,nontrivial=0,protectedCases=0,greedySteps=0,minChecks=0,coordinateChecks=0;
 function check(n,E,C,t,B){
  triangles++;let sizes=[0,0,0];C.forEach(c=>sizes[c]++);
  const crossing=[];E.forEach(([u,v],i)=>{if(C[u]!==C[v])crossing.push(i)});
  let pairs=[0,0,0];for(let i of crossing){let [u,v]=E[i];pairs[C[u]+C[v]-1]++}assert(pairs.every(x=>x===t),"triangular counts");
  assert(sizes.every((x,c)=>conn(n,E,Array.from({length:n},(_,i)=>i).filter(i=>C[i]===c))),"cell connectivity");
  const red=new Set();for(const i of crossing)for(const start of E[i]){
   let vis=new Set([start]),goal=Math.min(B+1,sizes[C[start]]);
   while(vis.size<goal){let j=E.findIndex(([u,v])=>C[u]===C[start]&&C[v]===C[start]&&vis.has(u)!==vis.has(v));assert(j>=0,"tree growth");red.add(j);E[j].forEach(v=>vis.add(v))}
  }
  assert(red.size<=6*t*B,"red budget");
  const specified=[...crossing,...red];assert(new Set(specified).size===specified.length,"disjoint colors");
  let bits=[],codes=specified.map(()=>0);
  while(new Set(codes).size<specified.length){let a=0,b=1;outer:for(a=0;a<codes.length;a++)for(b=a+1;b<codes.length;b++)if(codes[a]===codes[b])break outer;
   let k=0;while(((specified[a]>>>k)&1)===((specified[b]>>>k)&1))k++;assert(!bits.includes(k),"fresh coordinate");bits.push(k);codes=specified.map(i=>bits.reduce((s,j,l)=>s+(((i>>>j)&1)*2**l),0))
  }assert(bits.length<=Math.max(0,specified.length-1),"coordinate count");coordinateChecks++;
  if(n<=3*B)return;nontrivial++;
  let p=Array.from({length:n},(_,i)=>i);const root=i=>{while(p[i]!==i)i=p[i];return i};function join(a,b){a=root(a);b=root(b);if(a!==b)p[a]=b}
  for(let i=0;i<E.length;i++)if(red.has(i)||(C[E[i][0]]===C[E[i][1]]&&rnd(5)===0))join(...E[i]);
  let nodes=()=>{let M=new Map;for(let i=0;i<n;i++){let a=root(i);if(!M.has(a))M.set(a,[]);M.get(a).push(i)}return M};
  let N=nodes(),protect=new Set;
  for(let [a,A] of N)if(sizes[C[A[0]]]<=B){assert(A.length===sizes[C[A[0]]],"small cell spanned");protect.add(a)}
  assert(protect.size<=2,"protected count");if(protect.size)protectedCases++;
  for(let i of crossing)for(let v of E[i])assert(protect.has(root(v))||N.get(root(v)).length>B,"large endpoint");
  while(true){N=nodes();let a=[...N.keys()].find(a=>!protect.has(a)&&N.get(a).length<=B);if(a===undefined)break;
   let b=-1;for(let [u,v] of E){u=root(u);v=root(v);if(u===a&&v!==a&&!protect.has(v)){b=v;break}if(v===a&&u!==a&&!protect.has(u)){b=u;break}}
   assert(b!==-1&&C[N.get(a)[0]]===C[N.get(b)[0]],"safe greedy neighbor");join(a,b);greedySteps++
  }
  N=nodes();let old=new Map([...N].map(([a,A])=>[a,A.slice()])),large=[...N.keys()].filter(a=>!protect.has(a));assert(large.length>0,"large root");
  while(protect.size){let found=false;for(let [u,v] of E){u=root(u);v=root(v);if(u===v)continue;if(!protect.has(u)&&protect.has(v))[u,v]=[v,u];if(protect.has(u)&&!protect.has(v)){join(u,v);protect.delete(u);found=true;break}}assert(found,"protected attachment")}
  N=nodes();let roots=[...N.keys()],idx=new Map(roots.map((x,i)=>[x,i])),W=roots.map(()=>roots.map(()=>0)),D=new Map;
  for(let a of large){let j=root(a),c=C[old.get(a)[0]];assert(!D.has(j)||D.get(j)===c,"large color preserved");D.set(j,c)}
  assert(N.size===large.length&&[...N.values()].every(A=>A.length>B),"quotient weights");
  for(let [u,v] of E){let a=idx.get(root(u)),b=idx.get(root(v));if(a!==b){W[a][b]++;W[b][a]++}}
  assert(sw(W)>=t,"quotient mincut");minChecks++;
  const colors=roots.map(x=>D.get(x));for(let c of new Set(colors)){let cap=0;for(let i=0;i<W.length;i++)if(colors[i]===c)for(let j=0;j<W.length;j++)if(colors[j]!==c)cap+=W[i][j];assert(cap<=2*t,"projected cut bound")}
 }
 function testGraph(n,E){
   let V=Array.from({length:n},(_,i)=>i);if(!conn(n,E,V))return;graphs++;
   let maxB=Array(5).fill(1);
   for(let mask=1;mask<(1<<(n-1));mask++){let A=V.filter(i=>mask>>i&1),B=V.filter(i=>!(mask>>i&1));if(!conn(n,E,A)||!conn(n,E,B))continue;let cut=E.filter(([u,v])=>(mask>>u&1)!==(mask>>v&1)).length;for(let t=cut+1;t<=4;t++)maxB[t]=Math.max(maxB[t],Math.min(A.length,B.length))}
   for(let code=0;code<3**(n-1);code++){let C=[0],x=code;for(let i=1;i<n;i++){C.push(x%3);x=Math.floor(x/3)}if(C.indexOf(1)<0||C.indexOf(2)<C.indexOf(1))continue;let cnt=[0,0,0];for(let [u,v] of E)if(C[u]!==C[v])cnt[C[u]+C[v]-1]++;let t=cnt[0];if(t<1||t>4||!cnt.every(v=>v===t))continue;if([0,1,2].every(c=>conn(n,E,V.filter(i=>C[i]===c))))check(n,E,C,t,maxB[t])}
 }
 for(let n=3;n<=5;n++){let all=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)all.push([i,j]);for(let m=0;m<2**all.length;m++)testGraph(n,all.filter((e,i)=>(m>>i)&1))}
 for(let z=0;z<250;z++){let n=6+rnd(3),E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rnd(7)<3){E.push([i,j]);if(rnd(6)===0)E.push([i,j])}testGraph(n,E)}
 for(let t=2;t<=10;t++){let n=6*t,E=[],C=Array.from({length:n},(_,i)=>Math.floor(i/(2*t)));for(let c=0;c<3;c++)for(let i=0;i<2*t;i++)for(let j=i+1;j<2*t;j++)E.push([2*t*c+i,2*t*c+j]);for(let c=0;c<3;c++)for(let i=0;i<t;i++)E.push([2*t*c+t+i,2*t*((c+1)%3)+i]);let F=[];for(let [u,v] of E){let w=n++;C.push(C[u]);F.push([u,w],[w,v])}check(n,F,C,t,1)}
 return {graphs,triangles,nontrivial,protectedCases,greedySteps,minChecks,coordinateChecks};
}
console.log(JSON.stringify(run()));

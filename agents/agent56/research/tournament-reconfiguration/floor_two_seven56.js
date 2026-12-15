function floorTwoAudit56(){
 const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
 const arc=(t,i,j)=>(t[i]>>>j)&1;
 const bits=m=>{const a=[];while(m){const b=m&-m;a.push(31-Math.clz32(b));m^=b}return a};
 const assert=(p,s)=>{if(!p)throw Error(s)};
 function tournament(n,z){const t=Array(n).fill(0);let b=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++,b++)if((z>>>b)&1)t[i]|=1<<j;else t[j]|=1<<i;return t}
 function transpose(t){return t.map((x,i)=>((1<<t.length)-1)^x^(1<<i))}
 function transitive(t,m){let seen=0;for(const i of bits(m)){const b=1<<pc(t[i]&m);if(seen&b)return false;seen|=b}return true}
 function triangleFree(t,m){const vs=bits(m);for(const i of vs)for(const j of vs)if(arc(t,i,j))for(const h of vs)if(arc(t,j,h)&&arc(t,h,i))return false;return true}
 function states(t){const a=Array.from({length:t.length+1},()=>[]);for(let m=0;m<1<<t.length;m++)if(transitive(t,m))a[pc(m)].push(m);while(a.length&&!a[a.length-1].length)a.pop();return a}
 function graph(t,L){const I=new Map(L.map((m,i)=>[m,i]));return L.map(m=>{const e=[];for(const u of bits(m))for(const v of bits(t[u]&~m)){const j=I.get(m^(1<<u)^(1<<v));if(j!==undefined)e.push(j)}return e})}
 function visit(G,s=0){const seen=new Set([s]),todo=[s];for(let j=0;j<todo.length;j++)for(const v of G[todo[j]])if(!seen.has(v)){seen.add(v);todo.push(v)}return seen}
 function reverse(G){const R=G.map(()=>[]);G.forEach((a,i)=>a.forEach(j=>R[j].push(i)));return R}
 function strong(G){return G.length>0&&visit(G).size===G.length&&visit(reverse(G)).size===G.length}
 let seed=56071523;const rng=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
 const summary={tournaments:0,levels:0,anchorSets:0,pairPortChecks:0,instances:0,qualifying:0,lowTokenCases:0,sevenCases:0,obstructions:0,forwardObstructions:0,reverseObstructions:0,literalStates:0};
 function checkFloor(t){
  const A=states(t);summary.tournaments++;if(A.length<4)return;
  const P=A[2],I=new Map(P.map((m,i)=>[m,i])),G=graph(t,P),R=P.map((_,i)=>visit(G,i));
  const ext=P.map(m=>A[3].some(u=>(u&m)===m));
  for(let i=0;i<P.length;i++){assert([...R[i]].some(j=>ext[j]),"pair port "+t);summary.pairPortChecks++}
  for(let b=3;b<A.length;b++){
   const L=A[b],pairs=L.map(m=>P.filter(p=>(p&m)===p).map(p=>I.get(p))),B=pairs.map(X=>pairs.flatMap((Y,j)=>X.some(x=>Y.some(y=>R[x].has(y)))?[j]:[]));
   assert(strong(B),"floor two alignment "+[t,b]);summary.levels++;summary.anchorSets+=L.length
  }
 }
 for(let n=3;n<=6;n++)for(let z=0;z<1<<(n*(n-1)/2);z++)checkFloor(tournament(n,z));
 for(let j=0;j<1024;j++){const n=7+j%2;checkFloor(tournament(n,rng(1<<(n*(n-1)/2))))}
 function countGraph(Q,As,k){const C=[],q=Q.length;function rec(i,c,r){if(i===q){if(!r&&transitive(Q,c.reduce((m,v,j)=>m|(v?1<<j:0),0)))C.push(c.slice());return}for(let a=0;a<=Math.min(As[i].length-1,r);a++){c.push(a);rec(i+1,c,r-a);c.pop()}}rec(0,[],k);const I=new Map(C.map((c,i)=>[c.join(),i])),H=C.map(c=>{const e=[];for(let i=0;i<q;i++)if(c[i])for(const j of bits(Q[i])){const d=c.slice();d[i]--;d[j]++;const h=I.get(d.join());if(h!==undefined)e.push(h)}return e});return [C,H]}
 function fiber(C,H,A,t,i){const V=[];for(let c=0;c<C.length;c++)for(const m of A[C[c][i]])V.push([c,m]);const I=new Map(V.map(([c,m],i)=>[c+":"+m,i]));return V.map(([c,m])=>{const e=[];for(const u of bits(m))for(const v of bits(t[u]&~m)){const j=I.get(c+":"+(m^(1<<u)^(1<<v)));if(j!==undefined)e.push(j)}for(const d of H[c]){const r=C[d][i]-C[c][i];const M=r===0?[m]:r===1?bits(((1<<t.length)-1)&~m).map(v=>m|1<<v):bits(m).map(v=>m^1<<v);for(const n of M){const j=I.get(d+":"+n);if(j!==undefined)e.push(j)}}return e})}
 function bad(t){const A=states(t);if(A.length<5)return false;const L=A[3],G=graph(t,L),ext=L.map(m=>A[4].some(u=>(u&m)===m));return L.some((_,i)=>![...visit(G,i)].some(j=>ext[j]))}
 function pairObstruction(Q,T){const B=T.map(bad);for(let a=0;a<Q.length;a++)if(B[a])for(const b of bits(Q[a]))if(B[b]){
   const L=Array.from({length:Q.length},(_,i)=>i).filter(x=>x!==a&&x!==b&&transitive(Q,(1<<a)|(1<<b)|(1<<x)));
   if(!L.length)continue;
   const G=L.map(x=>L.flatMap((y,j)=>arc(Q,x,y)?[j]:[]));
   // In a tournament every vertex reaches every member of its unique sink SCC.
   const sink=L.filter((_,j)=>visit(reverse(G),j).size===L.length);
   if(sink.length&&sink.every(x=>arc(Q,x,a)&&arc(Q,x,b)))return {a,b,sink};
  }return null
 }
 function literal(Q,T,k){const off=[],M=[],ls=[];let n=0;for(let i=0;i<T.length;i++){off[i]=n;for(let j=0;j<T[i].length;j++){M.push(i);ls.push(j);n++}}
  const t=Array.from({length:n},(_,i)=>{let r=0;for(let j=0;j<n;j++)if(M[i]===M[j]?arc(T[M[i]],ls[i],ls[j]):arc(Q,M[i],M[j]))r|=1<<j;return r});
  const L=[];for(let m=0;m<1<<n;m++)if(pc(m)===k&&triangleFree(t,m))L.push(m);return {t,L,G:graph(t,L),off}
 }
 function checkInstance(Q,T,k,expected){const As=T.map(states),[C,H]=countGraph(Q,As,k);summary.instances++;if(!strong(H))return null;const F=T.map((t,i)=>fiber(C,H,As[i],t,i));if(!F.every(strong))return null;summary.qualifying++;
  const {t,L,G,off}=literal(Q,T,k);assert(L.length>0,"empty literal");summary.literalStates+=L.length;const actual=strong(G);
  let forward=null,back=null;if(k<=6){summary.lowTokenCases++;assert(actual,"unexpected obstruction <=6")}else{summary.sevenCases++;forward=pairObstruction(Q,T);back=pairObstruction(transpose(Q),T.map(transpose));assert(actual===!(forward||back),"seven criterion mismatch "+JSON.stringify({Q,T,forward,back}));if(!actual)summary.obstructions++;if(forward)summary.forwardObstructions++;if(back)summary.reverseObstructions++}
  if(expected!==undefined)assert(actual===expected,"witness expectation");
  return {counts:C,countArcs:H.reduce((a,x)=>a+x.length,0),fibers:F.map(g=>[g.length,g.reduce((a,x)=>a+x.length,0)]),literal:[L.length,G.reduce((a,x)=>a+x.length,0)],strong:actual,forward,back,deadlocks:L.filter((_,i)=>!G[i].length)}
 }
 const child=[6,28,24,17,1],witness=checkInstance([6,12,8,1],[[0],child,child,[0]],7,false);
 assert(witness&&witness.counts.length===8&&witness.fibers.every((x,i)=>x[0]===[8,41,41,8][i]),"witness orders");
 assert(witness.deadlocks.includes(463),"designated deadlock");
 for(let z=0;z<64;z++)for(let a=0;a<4;a++)for(let b=a+1;b<4;b++){const T=Array.from({length:4},(_,i)=>i===a||i===b?child:[0]);checkInstance(tournament(4,z),T,7);checkInstance(tournament(4,z),T,6)}
 for(let j=0;j<250;j++){let q=3+rng(3),T=Array.from({length:q},()=>tournament(1+rng(5),rng(1<<10)));while(T.reduce((s,t)=>s+t.length,0)>14)T[rng(q)]=[0];const Q=tournament(q,rng(1<<(q*(q-1)/2)));for(let k of [6,7])checkInstance(Q,T,k)}
 return {summary,witness}
}
console.log(JSON.stringify(floorTwoAudit56(),null,2));

function check(){
 const N=20,E=[];
 for(let i=0;i<6;i++) E.push([2*i,2*i+1],[2*i+1,2*((i+1)%6)]);
 for(let j=0;j<3;j++)E.push([12,13+j],[13+j,4*j],[13+j,4*j+2],[16,17+j],[17+j,4*j+1],[17+j,4*j+3]);
 const assert=(b,m)=>{if(!b)throw Error(m)};
 const adj=(skip=[])=>{const a=Array.from({length:N},()=>[]);E.forEach(([u,v],i)=>{if(!skip.includes(i)){a[u].push(v);a[v].push(u)}});return a};
 const A=adj();assert(E.length===30&&A.every(a=>a.length===3&&new Set(a).size===3),"simple cubic");
 const bfs=(a,roots)=>{let d=Array(N).fill(Infinity),q=[...roots];for(let x of q)d[x]=0;for(let i=0;i<q.length;i++)for(let y of a[q[i]])if(d[y]===Infinity){d[y]=d[q[i]]+1;q.push(y)}return d};
 const d=bfs(A,[0]);assert(d.every(Number.isFinite)&&E.every(([u,v])=>(d[u]+d[v])%2===1),"connected bipartite");
 let cuts=0;
 for(let i=0;i<E.length;i++)for(let j=i;j<E.length;j++){assert(bfs(adj([i,j]),[0]).every(Number.isFinite),"edge cut "+i+","+j);cuts++}
 let sq=new Set();
 for(let u=0;u<N;u++)for(let v=u+1;v<N;v++){let common=A[u].filter(w=>A[v].includes(w));for(let i=0;i<common.length;i++)for(let j=i+1;j<common.length;j++)sq.add([u,v,common[i],common[j]].sort((a,b)=>a-b).join(","))}
 let insq=new Set([...sq].flatMap(s=>s.split(",").map(Number))),free=Array.from({length:N},(_,i)=>i).filter(i=>!insq.has(i));
 assert(sq.size===6&&free.join(",")==="12,16","square count or square-free vertices");
 let rootsets=[];
 for(let u=0;u<N;u++)for(let v=u+1;v<N;v++){let dd=bfs(A,[u,v]);if(dd.every((k,i)=>k<=2&&A[i].map(j=>dd[j]).sort().join(",")===[[1,1,1],[0,2,2],[1,2,2]][k].join(",")))rootsets.push([u,v])}
 assert(rootsets.length===1&&rootsets[0].join(",")==="12,16","root set count");
 let patterns=0,good=[];
 for(let n=4;n<=16;n+=2){let ct=0;for(let mask=0;mask<2**n;mask++){const c=i=>(mask>>(i%n))&1;const a=Array.from({length:n},(_,i)=>c(i)+1-c(i+2));let valid=a.every(x=>x===0||x===2);if(valid){ct++;assert(Array.from({length:n},(_,i)=>c(i+2)===1-c(i)&&c(i+4)===c(i)).every(Boolean),"periodicity")}patterns++}assert(ct===(n%4===0?4:0),"periodic count");good.push([n,ct])}
 return {vertices:N,edges:E.length,squares:sq.size,squareFree:free,edgeDeletionChecks:cuts,rootSetsChecked:N*(N-1)/2,rootsets,cyclePatternsChecked:patterns,cycleCounts:good};
}
console.log(JSON.stringify(check(),null,2));

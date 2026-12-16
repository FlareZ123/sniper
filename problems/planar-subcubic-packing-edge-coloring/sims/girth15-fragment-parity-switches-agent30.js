// Node.js, exact seeded local switch regression.
let seed=0x9b68ca31;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function check(x,msg){if(!x)throw Error(msg)}
let trees=0,switches=0,assignments=0,maxk=0;
for(let trial=0;trial<8000;trial++){
 const n=2+rnd(26), adj=Array.from({length:n},()=>[]), edges=[];
 for(let i=1;i<n;i++){let p=rnd(i);if(adj[p].length===3){let cand=Array.from({length:i},(_,j)=>j).filter(j=>adj[j].length<3);p=cand[rnd(cand.length)]}let e=edges.length;edges.push([p,i]);adj[p].push([i,e]);adj[i].push([p,e])}
 const cap=adj.map(a=>3-a.length);const rootCandidates=Array.from({length:n},(_,i)=>i).filter(i=>cap[i]>0);const root=rootCandidates[rnd(rootCandidates.length)];cap[root]--;
 const path=(u,v)=>{let stack=[[u,-1,[]]];while(stack.length){let [x,p,pa]=stack.pop();if(x===v)return pa;for(let [y,e]of adj[x])if(y!==p)stack.push([y,x,pa.concat(e)])}throw Error("path")};
 let chords=[],used=new Set();
 for(let j=0;j<60;j++){
   let u=rnd(n),v=rnd(n);if(u===v||cap[u]<=0||cap[v]<=0)continue;
   let pa=path(u,v);if(pa.length<3||pa.length%2===0||pa.some(e=>used.has(e)))continue;
   cap[u]--;cap[v]--;pa.forEach(e=>used.add(e));chords.push({u,v,cut:pa[rnd(pa.length)]});if(chords.length===6)break;
 }
 if(!chords.length)continue;
 trees++;switches+=chords.length;maxk=Math.max(maxk,chords.length);
 for(let mask=0;mask<(1<<chords.length);mask++){
  const cuts=new Set(chords.filter((_,i)=>mask>>i&1).map(ch=>ch.cut));let comp=Array(n).fill(-1),nc=0;
  for(let i=0;i<n;i++)if(comp[i]<0){let st=[i];comp[i]=nc;while(st.length){let u=st.pop();for(let [v,e]of adj[u])if(!cuts.has(e)&&comp[v]<0){comp[v]=nc;st.push(v)}}nc++}
  let graph=Array.from({length:nc},()=>[]);for(let e of cuts){let[u,v]=edges[e];graph[comp[u]].push(comp[v]);graph[comp[v]].push(comp[u])}
  let dist=Array(nc).fill(-1),st=[comp[root]];dist[comp[root]]=0;for(let i=0;i<st.length;i++)for(let v of graph[st[i]])if(dist[v]<0){dist[v]=dist[st[i]]+1;st.push(v)}
  let roots=Array(nc).fill(-1);roots[comp[root]]=root;
  for(let i=0;i<chords.length;i++)if(mask>>i&1){let{u,v}=chords[i];check(Math.abs(dist[comp[u]]-dist[comp[v]])===1,"not adjacent");let w=dist[comp[u]]>dist[comp[v]]?u:v;check(roots[comp[w]]===-1,"duplicate");roots[comp[w]]=w}
  check(roots.every(x=>x>=0),"missing root");
  let labels=Array(n).fill(-1);labels[root]=0;let q=[root];for(let i=0;i<q.length;i++)for(let[v,e]of adj[q[i]])if(labels[v]<0){labels[v]=labels[q[i]]^(cuts.has(e)?0:1);q.push(v)}
  for(let i=0;i<chords.length;i++)if(mask>>i&1)check(labels[chords[i].u]===labels[chords[i].v],"selected odd chord not equal");
  let count=Array(n).fill(0);for(let c=0;c<nc;c++){let t=[roots[c]],seen=new Set(t);count[t[0]]++;for(let i=0;i<t.length;i++)for(let[v,e]of adj[t[i]])if(!cuts.has(e)&&!seen.has(v)){seen.add(v);count[v]++;t.push(v)}}check(count.every(x=>x===1),"port count");assignments++;
 }
}
function rank(n,edges){const p=Array.from({length:n},(_,i)=>i);function f(x){while(p[x]!==x)x=p[x];return x}let r=0;for(let[u,v]of edges){u=f(u);v=f(v);if(u!==v){p[u]=v;r++}}return r}
check(rank(2,[[0,1],[0,1]])===1&&rank(3,[[0,2],[1,2]])===2,"fragment rank");
console.log({trees,switches,assignments,maxk});

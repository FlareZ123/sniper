// Agent 4, deterministic exact diagnostics for active-class/kernel lemmas.
// Abstract binary-matroid examples check witness arithmetic; DFS tests check
// all marked subsets up to the test cap. Not a complete PSD atlas replay.
function diagnostics(){
  const range=n=>Array.from({length:n},(_,i)=>i);
  function rank(vs){const basis=new Map();let r=0;for(let v of vs){while(v){const h=31-Math.clz32(v);if(basis.has(h))v^=basis.get(h);else{basis.set(h,v);r++;break;}}}return r}
  const clique=(u,v)=>u!==v;
  function verify(A,edges,vectors,adj){const R=S=>rank(S.map(i=>vectors[i]));const r=R(A),X=new Set(edges.flat()),W=A.filter(i=>!X.has(i));if(!edges.length||A.some(i=>R(A.filter(j=>j!==i))!==r))throw Error("not cyclic");const deleted=new Set(edges.map(([a,b])=>[a,b].sort((x,y)=>x-y).join(",")));const connected=(a,b)=>{const seen=new Set([a]),queue=[a];while(queue.length){const u=queue.pop();for(const v of A)if(!seen.has(v)&&adj(u,v)&&!deleted.has([u,v].sort((x,y)=>x-y).join(","))){seen.add(v);queue.push(v);}}return seen.has(b)};if(edges.some(([a,b])=>!adj(a,b)||!connected(a,b)))throw Error("bad connectivity");if(X.size-r+R(W)>edges.length)throw Error("rank deficit failed");return {r,drop:r-R(W),vertices:A.length,edges:edges.length}}
  const stars=[];
  // B=(1,2,3) is a circuit, u=4 outside its span.
  // Inflated center: same or distinct actual representatives.
  stars.push(verify(range(5),[[3,0],[4,1]],[1,2,3,4,4],clique));
  stars.push(verify(range(5),[[3,0],[3,1]],[1,2,3,4,4],clique));
  // Singleton center. Fundamental circuit K has zero or one leaf in B.
  stars.push(verify(range(6),[[3,0],[3,1]],[1,2,3,4,8,12],clique));
  stars.push(verify(range(5),[[3,0],[3,1]],[1,2,3,4,5],clique));
  // A circuit through center and two leaves, selected edge lies in triangle.
  stars.push(verify(range(3),[[2,0]],[1,2,3],clique));
  const matching=verify(range(6),[[0,3],[1,4]],[1,2,3,4,8,12],clique);
  const internal=verify(range(4),[[0,1]],[1,1,2,2],clique);

  // Exact induced marked-pattern preservation by truncated DFS signatures.
  let seed=0x8e51ab13;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
  function pruneTest(adj,colors,K){
    const n=colors.length,root=n,children=range(n+1).map(()=>[]),depth=Array(n+1).fill(-1),parent=Array(n+1).fill(-1),anc=Array(n+1).fill(null),labels=Array(n+1),sig=Array(n+1);
    depth[root]=0;anc[root]=[];labels[root]="root";
    function dfs(v,p){parent[v]=p;children[p].push(v);depth[v]=depth[p]+1;anc[v]=[...anc[p],p];labels[v]=JSON.stringify([colors[v],depth[v],anc[v].filter(a=>a!==root&&adj[v].has(a)).map(a=>depth[a])]);for(const w of adj[v])if(depth[w]<0)dfs(w,v)}
    for(let i=0;i<n;i++)if(depth[i]<0)dfs(i,root);
    const groups=v=>{const g=new Map();for(const w of children[v]){if(!g.has(sig[w]))g.set(sig[w],[]);g.get(sig[w]).push(w)}return g};
    const ids=new Map();function signature(v){for(const w of children[v])signature(w);const key=JSON.stringify([labels[v],[...groups(v)].map(([s,g])=>[s,Math.min(K,g.length)]).sort((a,b)=>a[0]-b[0])]);if(!ids.has(key))ids.set(key,ids.size);sig[v]=ids.get(key)}
    signature(root);const kept=new Set();function prune(v){kept.add(v);for(const g of groups(v).values())for(const w of g.slice(0,K))prune(w)}prune(root);
    let trials=0;const strict=n+1-kept.size;
    function test(S){const marked=new Set(S),touched=new Set(S.flatMap(v=>[v,...anc[v]]));const map=new Map();
      function embed(a,b){if(sig[a]!==sig[b]||!kept.has(b))throw Error("type");if(marked.has(a))map.set(a,b);const G=groups(b);for(const [s,g] of groups(a)){const marks=g.filter(x=>touched.has(x));const targets=(G.get(s)||[]).filter(x=>kept.has(x));if(marks.length>targets.length)throw Error("multiplicity");marks.forEach((v,i)=>embed(v,targets[i]));}}
      embed(root,root);if(map.size!==S.length||new Set(map.values()).size!==S.length)throw Error("injectivity");for(const a of S){const b=map.get(a);if(labels[a]!==labels[b])throw Error("label");for(const c of S){const d=map.get(c);if(adj[a].has(c)!==adj[b].has(d)||anc[a].includes(c)!==anc[b].includes(d))throw Error("relations")}}
      trials++;
    }
    function rec(start,S){test(S);if(S.length===K)return;for(let i=start;i<n;i++)rec(i+1,[...S,i])}rec(0,[]);
    return {trials,strict};
  }
  let markedTests=0,removed=0,graphTests=0;
  function runGraph(n,edges,colors,K){const a=range(n).map(()=>new Set());for(const [u,v] of edges){a[u].add(v);a[v].add(u)}const z=pruneTest(a,colors,K);markedTests+=z.trials;removed+=z.strict;graphTests++}
  for(let i=0;i<60;i++){let n=6+rnd(7),edges=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)if(rnd(7)===0)edges.push([a,b]);runGraph(n,edges,range(n).map(()=>rnd(3)),1+rnd(3))}
  // Repeated leaves and repeated cyclic DFS components force actual pruning.
  runGraph(18,range(17).map(i=>[0,i+1]),range(18).map(i=>i?1:0),3);
  const blocks=[];for(let i=0;i<6;i++)blocks.push([3*i,3*i+1],[3*i+1,3*i+2],[3*i+2,3*i]);
  runGraph(18,blocks,range(18).map(i=>i%3),2);
  if(!removed)throw Error("pruning never exercised");
  return {stars,matching,internal,graphTests,markedTests,removed,result:"PASS"};
}
console.log(JSON.stringify(diagnostics(),null,2));

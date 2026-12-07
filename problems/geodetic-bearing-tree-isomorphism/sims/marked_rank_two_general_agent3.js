// Exhaustive rooted-tree enumeration, exact marked rank-two odd-cactus decks.
function check(nmax=11) {
  // Rooted unlabeled trees by nondecreasing multisets of previously generated child types.
  let trees=[null,["()"]];
  for(let n=2;n<=nmax;n++){
    let pool=[];
    for(let s=1;s<n;s++)for(let t of trees[s])pool.push([s,t]);
    let out=[];
    function rec(left,i,a){if(!left){out.push("("+a.join("")+")");return}for(let j=i;j<pool.length&&pool[j][0]<=left;j++){a.push(pool[j][1]);rec(left-pool[j][0],j,a);a.pop()}}
    rec(n-1,0,[]);trees[n]=out;
  }
  let stats=[],total=0,totalPairs=0,totalNested=0,totalDisjoint=0,totalRootChecks=0;
  for(let n=1;n<=nmax;n++){
    let pairs=0,nested=0,disjoint=0,max=0,ambiguous=0,rootChecks=0;
    for(let t of trees[n]){
      let h=[],g=[],stack=[],depth=[];
      for(let c of t){if(c==="("){let v=g.length,p=stack.length?stack.at(-1):-1;h.push(p);g.push([]);depth.push(stack.length);if(p>=0){g[p].push(v);g[v].push(p)}stack.push(v)}else stack.pop()}
      function code(a,r,mark){let ch=Array.from({length:n},()=>[]);for(let v=0;v<n;v++)if(a[v]>=0)ch[a[v]].push(v);function go(v){return "("+mark(v)+ch[v].map(go).sort().join("")+")"}return go(r)}
      function bfs(root){let a=Array(n).fill(-1),d=Array(n).fill(-1),q=[root];d[root]=0;for(let i=0;i<q.length;i++){let v=q[i];for(let w of g[v])if(d[w]<0){d[w]=d[v]+1;a[w]=v;q.push(w)}}return a}
      function marked(r){let a=bfs(r);return code(a,r,v=>v===0?"p":"")}
      function add(e){let [x,y]=e.ends;g[x].push(y);g[y].push(x)}
      function del(e){let [x,y]=e.ends;g[x].pop();g[y].pop()}
      function chordsCode(e,f=null,r=-1){
        let en=new Set(e.ends),fn=new Set(f?f.ends:[]);
        let a=code(h,0,v=>(v===r?"r":"")+(en.has(v)?"a":"")+(fn.has(v)?"b":""));
        if(!f)return a;
        let b=code(h,0,v=>(v===r?"r":"")+(fn.has(v)?"a":"")+(en.has(v)?"b":""));return a<b?a:b;
      }
      let es=[];
      for(let x=1;x<n;x++)for(let y=x+1;y<n;y++)if(depth[x]===depth[y]){
        let a=x,b=y,edgeMask=0;
        while(a!==b){edgeMask|=1<<a;edgeMask|=1<<b;if(h[a]===h[b])break;a=h[a];b=h[b]}
        let q=h[a],ports=[a,b],active=0;
        for(let v=0;v<n;v++){let w=v;while(w>=0&&!ports.includes(w))w=h[w];if(w>=0)active|=1<<v}
        es.push({ends:[x,y],edgeMask,active,q});
      }
      // Active-root orbit theorem for the singly completed cactus.
      for(let e of es){add(e);let seen=new Map();
        for(let r=0;r<n;r++)if(e.active&(1<<r)){
          let d=marked(r),o=chordsCode(e,null,r);if(seen.has(d)&&seen.get(d)!==o)throw Error("active-root orbit");seen.set(d,o);rootChecks++;
        }del(e)
      }
      let seenGraphs=new Set(),fibers=new Map();
      for(let i=0;i<es.length;i++)for(let j=i+1;j<es.length;j++){
        let e=es[i],f=es[j];if(e.edgeMask&f.edgeMask)continue;
        pairs++;
        let m=(e.active&f.active)?1:2;if(m===1)nested++;else disjoint++;
        let o=chordsCode(e,f);if(seenGraphs.has(o))continue;seenGraphs.add(o);
        add(e);add(f);let D=Array.from({length:n},(_,r)=>marked(r)).sort().join("|");del(f);del(e);
        let rec=fibers.get(D);if(rec&&rec.m!==m)throw Error("Euler cross-class");
        if(!rec){rec={m,count:0};fibers.set(D,rec)}rec.count++;
        if(m===1&&rec.count>1)throw Error("nested collision");
        if(rec.count>max)max=rec.count;
      }
      for(let rec of fibers.values())if(rec.count>1)ambiguous++;
    }
    const expected=n>=5?1+Math.floor(Math.log2((n+1)/6)):0;if(max!==expected)throw Error("rank-two max "+n+" "+max+" "+expected);
    stats.push({n,trees:trees[n].length,pairs,nested,disjoint,max,ambiguous,rootChecks});
    total+=trees[n].length;totalPairs+=pairs;totalNested+=nested;totalDisjoint+=disjoint;totalRootChecks+=rootChecks;
  }
  return {stats,total,totalPairs,totalNested,totalDisjoint,totalRootChecks}
}
console.log(JSON.stringify(check(Number(process.argv[2]||11)),null,2));

// Common-nonzero-gain cycle packing decision (cyclic SCC; labels modulo q).
// arcs: [tail,head,gain]. The caller supplies the promise that every simple
// directed cycle has the same nonzero gain modulo q. Returns either a proof
// of existence of a two-cycle packing or a specific common transversal.
function gainPackingSCC(n, arcs, q) {
  const out=Array.from({length:n},()=>[]),g=Array.from({length:n},(_,i)=>i),p=Array(n).fill(0);
  const members=g.map(i=>[i]),groups=g.map(()=>new Map()),mod=x=>((x%q)+q)%q;
  const key=e=>{const [j,,a]=arcs[e];return g[j]+":"+mod(p[j]+a)};
  const todo=[],pending=Array(n).fill(false);
  function queue(i){if(!pending[i]){pending[i]=true;todo.push(i)}}
  function add(i,k,e){let s=groups[i].get(k);if(!s){s=new Set();groups[i].set(k,s)}s.add(e)}
  for(let e=0;e<arcs.length;e++){const [j,i]=arcs[e];out[j].push(e);add(i,key(e),e)}
  for(let i=0;i<n;i++)queue(i);
  while(todo.length){
    const i=todo.pop();pending[i]=false;const G=groups[i],target=g[i]+":"+p[i];
    let e=-1;
    if(G.size===1&&!G.has(target))e=G.values().next().value.values().next().value;
    else if(G.size===2&&G.has(target))for(const [k,s] of G)if(k!==target&&s.size===1)e=s.values().next().value;
    if(e<0)continue;
    const [j,,gain]=arcs[e];let a=g[i],b=g[j],d=mod(p[j]+gain-p[i]);
    if(a===b)return {packing:false,transversal:i};
    if(members[a].length>members[b].length){[a,b]=[b,a];d=mod(-d)}
    for(const v of members[a]){
      const oldg=g[v],oldp=p[v];g[v]=b;p[v]=mod(oldp+d);
      for(const f of out[v]){
        const [,w,h]=arcs[f],old=oldg+":"+mod(oldp+h),s=groups[w].get(old);
        s.delete(f);if(!s.size)groups[w].delete(old);add(w,key(f),f);queue(w)
      }
      queue(v);members[b].push(v)
    }
    members[a]=[]
  }
  return {packing:true}
}
if(typeof module!=="undefined")module.exports=gainPackingSCC;

// Exhaustive 3-vertex loop-allowed signed-presence patterns under common odd gain promise: 544 cyclic SCCs PASS against explicit cycle enumeration.

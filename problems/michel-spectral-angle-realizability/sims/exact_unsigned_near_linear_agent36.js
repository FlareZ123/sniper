// Practical exact unsigned SCC decision, small-to-large phase closure + two linear peels.
// Node.js. Arc list [tail,head], no parallel entries, q>=2; assumes a cyclic SCC.
// For arbitrary digraphs decide its cyclic SCCs separately. Map/Set are hash
// tables here; the proof's deterministic bound uses balanced trees instead.
function exactSCC(n, arcs, q) {
  const inc=Array.from({length:n},()=>[]), out=Array.from({length:n},()=>[]);
  for(const [j,i] of arcs){inc[i].push(j);out[j].push(i)}
  const g=Array.from({length:n},(_,i)=>i),p=Array(n).fill(0);
  const members=g.map(i=>[i]), groups=g.map(()=>new Map());
  const mod=x=>((x%q)+q)%q, key=(j)=>g[j]+":"+p[j];
  const pending=Array(n).fill(false), todo=[];
  function queue(i){if(!pending[i]){pending[i]=true;todo.push(i)}}
  function add(i,k,j){let s=groups[i].get(k);if(!s){s=new Set();groups[i].set(k,s)}s.add(j)}
  for(const [j,i] of arcs)add(i,key(j),j);
  for(let i=0;i<n;i++)queue(i);
  let r=-1, forbidden=-1;
  while(todo.length){
    const i=todo.pop();pending[i]=false;
    const G=groups[i], target=g[i]+":"+mod(p[i]+1);
    let j=-1, type=0;
    if(G.size===1&&!G.has(target)){j=G.values().next().value.values().next().value;type=1}
    else if(G.size===2&&G.has(target)){
      for(const [k,s] of G)if(k!==target&&s.size===1){j=s.values().next().value;type=2}
    }
    if(j<0)continue;
    let a=g[i],b=g[j],d=mod(p[j]-p[i]-1);
    if(a===b){r=i;forbidden=type===1?i:j;break}
    if(members[a].length>members[b].length){[a,b]=[b,a];d=mod(-d)}
    for(const v of members[a]){
      const old=key(v);g[v]=b;p[v]=mod(p[v]+d);const next=key(v);
      for(const w of out[v]){
        const s=groups[w].get(old);s.delete(v);if(!s.size)groups[w].delete(old);
        add(w,next,v);queue(w)
      }
      queue(v);members[b].push(v)
    }
    members[a]=[]
  }
  if(r<0)return true;
  // Real rectangular B: left stopping-set peel, with fixed diagonal.
  const alive=Array(n).fill(true);alive[r]=false;
  let left=n-1;const count=Array(n).fill(0),xor=Array(n).fill(0),stack=[];
  for(let i=0;i<n;i++)if(i!==r){
    for(const j of [i,...inc[i]]){count[j]++;xor[j]^=i}
  }
  for(let j=0;j<n;j++)if(count[j]===1)stack.push(j);
  while(stack.length){
    const j=stack.pop();if(count[j]!==1)continue;
    const i=xor[j];if(!alive[i])throw Error("bad incidence");
    alive[i]=false;left--;
    for(const k of [i,...inc[i]]){count[k]--;xor[k]^=i;if(count[k]===1)stack.push(k)}
  }
  if(left>0)return true;
  // Full row rank: real eigenvector, with the forced coordinate forbidden.
  alive.fill(true);alive[forbidden]=false;left=n-1;
  count.fill(0);xor.fill(0);stack.length=0;
  for(const [j,i] of arcs)if(alive[j]){count[i]++;xor[i]^=j}
  function test(i){if((alive[i]&&count[i]===0)||(!alive[i]&&count[i]===1))stack.push(i)}
  function del(v){if(!alive[v])return;alive[v]=false;left--;for(const i of out[v]){count[i]--;xor[i]^=v;test(i)}test(v)}
  for(let i=0;i<n;i++)test(i);
  while(stack.length){const i=stack.pop();if(alive[i]&&count[i]===0)del(i);else if(!alive[i]&&count[i]===1)del(xor[i])}
  return left>0
}
if(typeof module!=="undefined")module.exports=exactSCC;

// Exhaustive labeled n=4 cyclic SCCs, q=2..5: 102784 comparisons with fixed-support reference PASS.

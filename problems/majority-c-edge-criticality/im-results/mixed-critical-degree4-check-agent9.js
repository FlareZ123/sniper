// Exact connected-cohesive subset DP; connected classes suffice by splitting disconnected classes.
function verify4(){
 const cases=[{name:"planar triangle",h:3,H:[[0,1],[1,2],[0,2]],L:9,a:[2,2,2]},{name:"single bridge",h:2,H:[[0,1]],L:5,a:[1,1]},{name:"even pendant leaves",h:2,H:[[0,1]],L:5,a:[1,2]}];
 function check(p,msg){if(!p)throw Error(msg)}
 function maxPart(n,edges,b){
  const adj=new Int32Array(n);for(const [u,v] of edges){adj[u]|=1<<v;adj[v]|=1<<u}
  const N=1<<n,pc=new Uint8Array(N),byRoot=Array.from({length:n},()=>[]);for(let s=1;s<N;s++)pc[s]=pc[s>>1]+(s&1);
  for(let s=1;s<N;s++){
   let ok=true;for(let t=s;t;t&=t-1){const v=31-Math.clz32(t&-t);if(pc[adj[v]&s]<b[v]){ok=false;break}}if(!ok)continue;
   const root=s&-s;let reached=root,front=root;while(front){const x=front&-front;front^=x;const u=31-Math.clz32(x),add=adj[u]&s&~reached;reached|=add;front|=add}if(reached!==s)continue;
   byRoot[31-Math.clz32(root)].push(s)
  }
  const memo=new Int16Array(N).fill(-1000);memo[0]=0;
  function dp(s){if(memo[s]!==-1000)return memo[s];let best=-500;for(const t of byRoot[31-Math.clz32(s&-s)])if((s&t)===t)best=Math.max(best,1+dp(s^t));memo[s]=best;return best}
  return dp(N-1)
 }
 function bridge(h,H,k){const seen=new Set([H[k][0]]);let more=true;while(more){more=false;for(let j=0;j<H.length;j++)if(j!==k){const [u,v]=H[j];if(seen.has(u)!==seen.has(v)){seen.add(u);seen.add(v);more=true}}}return !seen.has(H[k][1])}
 const out=[];
 for(const {name,h,H,L,a} of cases){const total=a.reduce((s,x)=>s+x,0),n=h+L+total;check(total<=L-2,"two unassigned hubs");const d=Array(h).fill(0);for(const [u,v] of H){d[u]++;d[v]++}
  const ed=H.map(x=>x.slice()),leaves=Array(n).fill(0);for(let i=0;i<h;i++){check(a[i]>=d[i],"private size");leaves[i]=a[i]-d[i]}
  for(let i=0;i<L;i++)ed.push([h+i,h+(i+1)%L]);let p=0;for(let v=0;v<h;v++)for(let j=0;j<a[v];j++,p++){ed.push([v,h+L+p],[h+p,h+L+p]);leaves[h+L+p]=1}
  for(let i=p;i<L;i++)leaves[h+i]=1;
  let N=n;const graph=ed.map(x=>x.slice());for(let i=0;i<n;i++)for(let j=0;j<leaves[i];j++)graph.push([i,N++]);
  function evalM(g){const D=Array(N).fill(0),F=Array(n).fill(0),core=[];for(const [u,v] of g){D[u]++;D[v]++;if(u<n&&v<n)core.push([u,v]);else F[u]++}return maxPart(n,core,D.slice(0,n).map((x,i)=>Math.ceil(x/2)-F[i]))+D.slice(n).filter(x=>!x).length}
  const base=evalM(graph),r=(L-1)/2;check(base===r+1,name+" base");let down=0,neutral=0,up=0;
  for(let k=0;k<graph.length;k++){const y=evalM(graph.filter((_,j)=>j!==k)),target=k<H.length?(bridge(h,H,k)?base:base-1):base+1;check(y===target,name+" deleted "+graph[k]+": got "+y+" want "+target);if(y<base)down++;else if(y===base)neutral++;else up++}
  out.push({name,n:N,m:graph.length,base,down,neutral,up})
 }return out
}
console.log(JSON.stringify(verify4(),null,2));

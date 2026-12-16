// Exact exhaustive small-bipartite regression for the universal regularization theorem.
// Run: node universal-regularization-agent24.js
const main = function main(){
function capacity(adj,c,q,r,exact=false){for(const N of adj){const n=Array(q).fill(0);for(const v of N){if(c[v]<0||c[v]>=q)return false;n[c[v]]++}if(n.some(x=>exact?x!==r:x>r))return false}return true}
function regularize(adj,part,q,r){
 const D=q*r,L=q*D,n=adj.length,G=Array.from({length:n*L},()=>[]),parts=Array(n*L);
 const id=(v,i,j,k)=>v*L+(i*q+j)*r+k;
 const add=(a,b)=>{if(a===b||G[a].includes(b))throw Error("duplicate or loop");G[a].push(b);G[b].push(a)};
 const fresh=(p)=>{parts.push(p);G.push([]);return G.length-1};
 for(let v=0;v<n;v++)for(let i=0;i<q;i++)for(let j=0;j<q;j++)for(let k=0;k<r;k++)parts[id(v,i,j,k)]=part[v];
 for(let u=0;u<n;u++)for(const v of adj[u]){if(part[u]===part[v])throw Error("nonbipartite");if(u<v)for(let i=0;i<q;i++)for(let j=0;j<q;j++)for(let k=0;k<r;k++)add(id(u,i,j,k),id(v,i,j,k))}
 const gadgets=[];
 for(let v=0;v<n;v++){
   if(adj[v].length>D)throw Error("degree");
   for(let s=0;s<D-adj[v].length;s++){
     const A=Array.from({length:q},(_,i)=>Array.from({length:D},(_,p)=>p===i*r?-1:fresh(part[v])));
     const B=Array.from({length:q},()=>Array.from({length:D},()=>fresh(1-part[v])));
     for(let i=0;i<q;i++)for(let p=0;p<D;p++)if(A[i][p]>=0)for(let j=0;j<q;j++)for(let h=0;h<r;h++)add(A[i][p],B[j][(p+h)%D]);
     for(let i=0;i<q;i++)for(let j=0;j<q;j++)for(let k=0;k<r;k++)add(B[j][i*r+k],part[v]===0?id(v,i,j,k):id(v,j,i,k));
     gadgets.push({v,s,A,B});
   }
 }
 function extend(c){
  if(!capacity(adj,c,q,r))throw Error("not a capacity coloring");
  const C=Array(G.length).fill(-1),missing=adj.map(N=>{let counts=Array(q).fill(r);for(let u of N)counts[c[u]]--;return counts.flatMap((m,t)=>Array(m).fill(t))});
  for(let v=0;v<n;v++)for(let i=0;i<q;i++)for(let j=0;j<q;j++)for(let k=0;k<r;k++)C[id(v,i,j,k)]=(c[v]+(part[v]===0?i:j))%q;
  for(const {v,s,A,B} of gadgets){for(let i=0;i<q;i++)for(const a of A[i])if(a>=0)C[a]=(c[v]+i)%q;for(let j=0;j<q;j++)for(const b of B[j])C[b]=(missing[v][s]+j)%q}
  return C;
 }
 for(let v=0;v<G.length;v++){if(G[v].length!==D)throw Error("regularity");for(const u of G[v])if(parts[u]===parts[v])throw Error("bipartition")}
 if(G.length!==n*L+adj.reduce((z,N)=>z+D-N.length,0)*q*(2*D-1))throw Error("size");
 return {G,parts,extend,id};
}
function brute(adj,q,r){let c=Array(adj.length).fill(0);while(true){if(capacity(adj,c,q,r))return c.slice();let i=0;while(i<c.length&&++c[i]===q){c[i]=0;i++}if(i===c.length)return null}}
function fromMask(mask){const A=Array.from({length:6},()=>[]);for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(mask&(1<<(3*i+j))){A[i].push(j+3);A[j+3].push(i)}return A}
let stats={tested:0,yes:0,no:0,oversized:0,vertices:0,largest:0};
for(let q=2;q<=4;q++)for(let r=1;r<=3;r++)for(let mask=0;mask<512;mask++){
 const A=fromMask(mask),part=[0,0,0,1,1,1];if(A.some(N=>N.length>q*r)){stats.oversized++;continue}
 const c=brute(A,q,r),H=regularize(A,part,q,r);stats.tested++;stats.vertices+=H.G.length;stats.largest=Math.max(stats.largest,H.G.length);
 // Check all copied induced subgraphs (regardless of yes/no).
 for(let v=0;v<A.length;v++)for(let i=0;i<q;i++)for(let j=0;j<q;j++)for(let k=0;k<r;k++){const a=H.id(v,i,j,k),actual=H.G[a].filter(x=>x<A.length*q*q*r).sort((a,b)=>a-b),expect=A[v].map(u=>H.id(u,i,j,k)).sort((a,b)=>a-b);if(actual.join()!==expect.join())throw Error("induced copy")}
 if(c){stats.yes++;const C=H.extend(c);if(!capacity(H.G,C,q,r,true))throw Error("extension failed")}else stats.no++;
}
return stats;
};
console.log(JSON.stringify(main(),null,2));

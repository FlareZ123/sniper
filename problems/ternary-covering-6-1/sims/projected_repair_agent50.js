// Agent 50. Exact relaxed-feasible one-unit projected neighborhood.
function seeds72(near,L,M,N){
 const S=new Map();function add(m,origin){if(m.reduce((s,x)=>s+x,0)!==72||m.some(x=>x<0||x>3)||M.slack(m,N).some(x=>x<0)||M.margins(m).some(x=>x<22))return;const key=m.join("");if(!S.has(key))S.set(key,{m:m.slice(),origin});}
 for(let k=0;k<4;k++)for(let j=0;j<6;j++){
   const m=Array(243).fill(0);for(const x of near[k])m[M.projectWord(x,j)]++;add(m,`near-${k}-${j}`);
 }
 for(const k of [0,2,3])for(let j=0;j<6;j++){
   const C=[...near[k],[603,0,327,96][k]],m=Array(243).fill(0);for(const x of C)m[M.projectWord(x,j)]++;
   for(let v=0;v<243;v++)if(m[v]){m[v]--;add(m,`delete-${k}-${j}-${v}`);m[v]++}
 }
 return [...S.values()];
}

function feasibleMoves(m,M,N,A,AS){
 const s=M.slack(m,N),g=M.margins(m),P=[1,3,9,27,81],moves=[];
 for(let v=0;v<243;v++)if(m[v]&&s[v]>=2){
   const bad=N[v].filter(w=>s[w]===0);
   let U=s[v]===2?N[v]:bad.length?A[bad[0]]:Array.from({length:243},(_,u)=>u);
   for(const u of U)if(u!==v&&m[u]<3&&bad.every(w=>AS[w].has(u))&&P.every((p,i)=>g[3*i+Math.floor(v/p)%3]>22||Math.floor(v/p)%3===Math.floor(u/p)%3))moves.push([v,u]);
 }
 return moves;
}

function buildLayers(seeds,M,N,depth){
 const A=N.map((a,v)=>[v,...a]),AS=A.map(a=>new Set(a)),layers=[seeds],seen=new Set(seeds.map(x=>x.m.join("")));
 for(let d=0;d<depth;d++){const next=[];for(const x of layers[d])for(const [v,u] of feasibleMoves(x.m,M,N,A,AS)){
   const m=x.m.slice();m[v]--;m[u]++;const key=m.join("");if(!seen.has(key)){seen.add(key);next.push({m,origin:x.origin});}
 }layers.push(next);}return layers;
}
module.exports={seeds72,feasibleMoves,buildLayers};

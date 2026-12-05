// Exhaustive exact verification using integer bit masks and graph traversal.
function diagnostic(){
 const n=13,N=1<<n,all=N-1;
 const E1=[[0,1],[0,8],[1,2],[1,6],[2,3],[2,5],[3,4],[6,7],[8,9],[8,12],[9,10],[10,11]],E2=[[0,1],[0,6],[0,12],[1,2],[2,3],[2,5],[3,4],[6,7],[6,10],[7,8],[8,9],[10,11]];
 const pop=x=>{let k=0;while(x){x&=x-1;k++}return k};
 function profile(E){const a=Array(n).fill(all);for(let v=0;v<n;v++)a[v]^=1<<v;for(const [v,w] of E){a[v]^=1<<w;a[w]^=1<<v}
  let joint=new Map(),marg=new Map();for(let s=0;s<N;s++){let j=pop(s),t=all^s,c=0,e=0,u=0,x=0,f=0,remaining=s;
   while(remaining){c++;let frontier=remaining&-remaining;remaining^=frontier;while(frontier){let b=frontier&-frontier;frontier^=b;let v=31-Math.clz32(b),fresh=a[v]&remaining;frontier|=fresh;remaining^=fresh}}
   for(let v=0;v<n;v++){if(s&(1<<v)){e+=pop(a[v]&s);x+=pop(a[v]&t)}else{if(!(a[v]&s))u++;f+=pop(a[v]&t)}}
   const ranks=[c,e/2-j+c,u,x-(n-j)+u,f/2],key=[j,...ranks].join(",");joint.set(key,(joint.get(key)||0)+1);
   ranks.forEach((v,i)=>{const k=[j,i,v].join(",");marg.set(k,(marg.get(k)||0)+1)});
  }return {joint,marg}
 }
 const a=profile(E1),b=profile(E2);const same=(x,y)=>x.size===y.size&&[...x].every(([k,v])=>y.get(k)===v);
 if(!same(a.joint,b.joint)||!same(a.marg,b.marg))throw Error("profile mismatch");
 return {vertices:n,complementEdges:n*(n-1)/2-E1.length,coloringsEach:N,jointBins:a.joint.size,marginalBins:a.marg.size,positiveMarginalBins:[...a.marg.keys()].filter(k=>!k.endsWith(",0")).length,jointCount:[...a.joint.values()].reduce((s,k)=>s+k,0),marginalCount:[...a.marg.values()].reduce((s,k)=>s+k,0)};
}
console.log(JSON.stringify(diagnostic(), null, 2));

function runWeighted(t,n){
 const N=t*n, all=(1<<N)-1, edges=[],adj=new Int32Array(N),deg=new Int16Array(N),weight=Array.from({length:N},()=>new Int8Array(N)),counts={};
 for(let i=0;i<n;i++)for(let j=0;j<t;j++){edges.push([i*t+j,((i+1)%n)*t+j]);if(j===0&&i!==n-1)edges.push([i*t+j,((i+1)%n)*t+j]);for(let z=j+1;z<t;z++)edges.push([i*t+j,i*t+z]);}
 for(const[u,v]of edges){adj[u]|=1<<v;adj[v]|=1<<u;deg[u]++;deg[v]++;weight[u][v]++;weight[v][u]++;}
 const caps=new Int16Array(1<<(N-1));let productive=0,bonds=0,maxSmall=0;
 function pc(x){let z=0;while(x){x&=x-1;z++;}return z;}
 function conn(mask){let seen=mask&-mask,front=seen;while(front){let bit=front&-front;front^=bit;let v=31-Math.clz32(bit),add=adj[v]&mask&~seen;seen|=add;front|=add;}return seen===mask;}
 for(let s=1;s<caps.length;s++){let bit=s&-s,v=31-Math.clz32(bit),r=s^bit,inner=0;for(let z=r&adj[v];z;z&=z-1)inner+=weight[v][31-Math.clz32(z&-z)];caps[s]=caps[r]+deg[v]-2*inner;if(caps[s]>2*t+1||!conn(s)||!conn(all^s))continue;bonds++;
   const states=Array.from({length:n},(_,i)=>(s>>(i*t))&((1<<t)-1));
   const wholly=states.every(x=>x===0||x===(1<<t)-1);
   let pA=0,pB=0;
   for(const[u,v]of edges)if(((s>>u)^(s>>v))&1){if(s>>u&1){pA|=1<<u;pB|=1<<v;}else{pA|=1<<v;pB|=1<<u;}}
   let ga=pc(pA),gb=pc(pB);if(ga===1)ga=0;if(gb===1)gb=0;
   const prod=pc(all^s)>ga&&pc(s)>gb;
   if(wholly){
     if(caps[s]!==2*t+1||states[0]===states[n-1])throw Error("wrong full cut");
     const transitions=states.filter((x,i)=>x!==states[(i+1)%n]).length;if(transitions!==2)throw Error("not interval");
     if(prod){productive++;if(pc(pA)!==2*t||pc(pB)!==2*t)throw Error("ports");}
   }else{
     let small=s,st=states;
     if(states.some(x=>x===(1<<t)-1)){small=all^s;st=states.map(x=>((1<<t)-1)^x);}
     const support=st.map((x,i)=>x?i:-1).filter(x=>x>=0);
     if(st.some(x=>x===(1<<t)-1))throw Error("short full fiber");
     if(t>=3){if(support.length>2)throw Error("short classification");if(support.length===2&&!((support[1]-support[0]===1)||(support[1]-support[0]===n-1)))throw Error("nonadjacent");}
     else{if(support.length>3||new Set(st.filter(x=>x)).size!==1)throw Error("binary short");const transitions=st.filter((x,i)=>x!==st[(i+1)%n]).length;if(transitions!==2)throw Error("binary nonarc");}
     let outside=0;for(const[u,v]of edges)if(((small>>u)^(small>>v))&1)outside|=1<<((small>>u&1)?v:u);
     if(pc(outside)<pc(small))throw Error("anchor injection");
     if(prod)throw Error("productive short");
   }
   counts[caps[s]]=(counts[caps[s]]??0)+1;maxSmall=Math.max(maxSmall,Math.min(pc(s),pc(all^s)));
 }
 return {t,n,vertices:N,bonds,counts,productive,maxSmall,expectedMaxSmall:t*Math.floor(n/2)};
}

const results = [runWeighted(2, 6), runWeighted(3, 7)];
console.log(JSON.stringify({ allPassed: true, results }, null, 2));

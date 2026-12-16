// Agent46: constructive threshold edge-domatic theorem diagnostic.
// Node.js, no dependencies. Run: node line_graph_domatic_agent46.js
'use strict';

function assert(ok,msg){if(!ok)throw new Error(msg);}

function edgeColour(n,edges,k) {
  const col=Array(edges.length).fill(-1), at=Array.from({length:n},()=>new Map());
  const other=(e,v)=>edges[e][0]===v?edges[e][1]:edges[e][0];
  const set=(e,c)=>{
    const [u,v]=edges[e],old=col[e];
    if(old>=0){assert(at[u].get(old)===e&&at[v].get(old)===e,"bad incidence");at[u].delete(old);at[v].delete(old);}
    if(c>=0){assert(!at[u].has(c)&&!at[v].has(c),"improper colour");at[u].set(c,e);at[v].set(c,e);}
    col[e]=c;
  };
  const missing=v=>{for(let c=0;c<k;c++)if(!at[v].has(c))return c;throw new Error("no missing colour");};
  for(let e=0;e<edges.length;e++){
    const [u,v]=edges[e], fan=[v], spokes=[e], seen=new Set(fan);
    for(;;){
      const last=fan[fan.length-1];
      let next=-1;
      for(const [c,f] of at[u])if(!at[last].has(c)&&!seen.has(other(f,u))){next=f;break;}
      if(next<0)break;
      const w=other(next,u);fan.push(w);spokes.push(next);seen.add(w);
    }
    const a=missing(u),b=missing(fan[fan.length-1]);
    let t=fan.length-1;
    if(at[u].has(b)){
      const j=spokes.indexOf(at[u].get(b));
      assert(j>=1,"fan not maximal");
      const path=[],old=[];
      let w=u,c=b;
      while(at[w].has(c)){
        const f=at[w].get(c);path.push(f);old.push(c);
        w=other(f,w);c=c===a?b:a;
        assert(path.length<=edges.length,"alternating path cycles");
      }
      for(const f of path)set(f,-1);
      path.forEach((f,i)=>set(f,old[i]===a?b:a));
      if(!at[fan[j-1]].has(b))t=j-1;
    }
    assert(!at[u].has(b)&&!at[fan[t]].has(b),"target colour not free");
    const old=spokes.slice(0,t+1).map(f=>col[f]);
    for(let i=0;i<=t;i++)set(spokes[i],-1);
    for(let i=0;i<t;i++)set(spokes[i],old[i+1]);
    set(spokes[t],b);
  }
  return col;
}

function domatic(n,edges) {
  assert(edges.length>0,"nonempty edge set required");
  const adj=Array.from({length:n},()=>[]);
  edges.forEach(([u,v],e)=>{assert(u<v,"ordered simple endpoints required");adj[u].push(e);adj[v].push(e);});
  const degree=adj.map(a=>a.length),other=(e,v)=>edges[e][0]===v?edges[e][1]:edges[e][0];
  let k=Infinity;
  for(const [u,v] of edges)k=Math.min(k,Math.max(degree[u],degree[v]));
  if(k===1)return {k,col:Array(edges.length).fill(0)};
  const I=degree.map(d=>d<k);
  for(const [u,v] of edges)assert(!(I[u]&&I[v]),"low-degree vertices not independent");
  for(let v=0;v<n;v++)if(!I[v]&&adj[v].every(e=>!I[other(e,v)]))I[v]=true;
  const select=adj.map((a,v)=>new Set(I[v]?[]:a.filter(e=>!I[other(e,v)]).slice(0,k-1)));
  const split=[],orig=[];let N=n;
  edges.forEach(([u,v],e)=>{
    if(!I[u]&&!I[v]){split.push([select[u].has(e)?u:N++,select[v].has(e)?v:N++]);orig.push(e);}
  });
  const col=Array(edges.length).fill(-1),proper=edgeColour(N,split,k);
  orig.forEach((e,i)=>col[e]=proper[i]);
  for(let v=0;v<n;v++)if(!I[v]){
    const seen=new Set(adj[v].filter(e=>col[e]>=0).map(e=>col[e]));
    const ext=adj[v].filter(e=>I[other(e,v)]);
    let j=0;
    for(let c=0;c<k;c++)if(!seen.has(c)){assert(j<ext.length,"insufficient private completion edges");col[ext[j++]]=c;}
    while(j<ext.length)col[ext[j++]]=0;
  }
  return {k,col};
}

function verify(n,edges,result){
  const {k,col}=result,sets=Array.from({length:n},()=>new Set());
  assert(col.length===edges.length,"bad length");
  for(let e=0;e<edges.length;e++){
    const [u,v]=edges[e],c=col[e];assert(Number.isInteger(c)&&c>=0&&c<k,"uncoloured edge");
    sets[u].add(c);sets[v].add(c);
  }
  for(const [u,v] of edges)assert(new Set([...sets[u],...sets[v]]).size===k,"not dominating");
}

function runDiagnostics(){
  let exhaustive=0,random=0,tight=0;
  for(let n=2;n<=6;n++){
    const pairs=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)pairs.push([u,v]);
    for(let mask=1;mask<(1<<pairs.length);mask++){
      const es=pairs.filter((_,i)=>mask&(1<<i));
      verify(n,es,domatic(n,es));exhaustive++;
    }
  }
  let seed=0x9e3779b9;
  const rand=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)/4294967296;};
  for(let t=0;t<1200;t++){
    const n=7+Math.floor(rand()*74), p=[.03,.08,.2,.4,.7,.95][t%6],es=[];
    for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(rand()<p)es.push([u,v]);
    if(!es.length)es.push([0,1]);
    verify(n,es,domatic(n,es));random++;
  }
  for(let d=0;d<=100;d++){
    const p=Math.floor((d+2)/2),q=Math.ceil((d+2)/2),es=[];
    for(let u=0;u<p;u++)for(let v=p;v<p+q;v++)es.push([u,v]);
    const out=domatic(p+q,es);verify(p+q,es,out);assert(out.k===q,"not sharp");tight++;
  }
  return {exhaustive,random,tight,seed:"0x9e3779b9",status:"PASS"};
}

if (require.main === module) console.log(JSON.stringify(runDiagnostics()));
module.exports={edgeColour,domatic,verify,runDiagnostics};

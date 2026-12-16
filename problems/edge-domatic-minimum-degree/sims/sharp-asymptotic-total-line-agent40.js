"use strict";
// Tests the finite path-pair reduction, not the external asymptotic coloring theorem.
let seed=0x40a3d8f1;
function random(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296;}
function assert(b,msg){if(!b)throw Error(msg);}
function shuffle(a){for(let i=a.length-1;i>0;i--){let j=Math.floor(random()*(i+1));[a[i],a[j]]=[a[j],a[i]]}return a;}
function reduction(n,edges){
  const adj=Array.from({length:n},()=>[]), keys=new Set();
  for(let i=0;i<edges.length;i++){
    const [u,v]=edges[i],key=Math.min(u,v)*n+Math.max(u,v);
    assert(u!==v&&!keys.has(key),"simple root");keys.add(key);
    adj[u].push(i);adj[v].push(i);
  }
  const d=adj.map(a=>a.length),S=Math.min(...edges.map(([u,v])=>d[u]+d[v]));
  if(S<64)return null;
  const C=d.map(x=>x>=Math.ceil(S/2)),low=d.map(x=>x<Math.floor(S/4)),m=Math.floor(S/8)-1,M=Math.ceil(3*S/4),h=Math.floor(3*S/8)-10;
  const sel=adj.map((a,v)=>new Set(C[v]?shuffle([...a]).slice(0,M):[]));
  const tail=Array(edges.length).fill(-1),head=Array(edges.length).fill(-1);
  // Balanced orientation after splitting distinguished and other incidences.
  const g=Array.from({length:2*n},()=>[]),split=[];
  function add(a,b,orig){const i=split.length;split.push({a,b,orig});g[a].push(i);g[b].push(i);}
  edges.forEach(([u,v],i)=>{
    assert(C[u]||C[v],"cover");assert(!(low[u]&&low[v]),"low independence");
    if(low[u]||low[v]){tail[i]=low[u]?u:v;head[i]=low[u]?v:u;}
    else add(2*u+(sel[u].has(i)?0:1),2*v+(sel[v].has(i)?0:1),i);
  });
  const odd=g.map((a,i)=>a.length%2?i:-1).filter(i=>i>=0);
  for(let i=0;i<odd.length;i+=2)add(odd[i],odd[i+1],-1);
  const used=new Uint8Array(split.length),ptr=new Int32Array(2*n);
  function next(v){while(ptr[v]<g[v].length&&used[g[v][ptr[v]]])ptr[v]++;return ptr[v]===g[v].length?-1:g[v][ptr[v]++];}
  for(let v=0;v<2*n;v++){
    for(let i=next(v);i>=0;i=next(v)){
      let a=v;
      while(i>=0){used[i]=1;const e=split[i],b=e.a===a?e.b:e.a;
        if(e.orig>=0){tail[e.orig]=a>>1;head[e.orig]=b>>1;}
        a=b;i=next(a);
      }
      assert(a===v,"Euler walk closed");
    }
  }
  const incoming=Array.from({length:n},()=>[]);
  for(let i=0;i<edges.length;i++){
    assert(tail[i]>=0&&head[i]>=0&&edges[i].includes(tail[i])&&edges[i].includes(head[i])&&tail[i]!==head[i],"orientation");
    incoming[head[i]].push(i);
  }
  for(let v=0;v<n;v++)if(!low[v])assert(incoming[v].length>=m,"incoming lower bound");
  for(let v=0;v<n;v++)if(C[v]&&!adj[v].some(i=>low[edges[i][0]===v?edges[i][1]:edges[i][0]]))
    assert(incoming[v].filter(i=>sel[v].has(i)).length<=Math.ceil(sel[v].size/2),"distinguished balance");
  // Odd-center matching into eight slots per selected tail.
  const dropped=new Set(),pending=[];
  incoming.forEach((a,w)=>{if(a.length%2){const i=a.find(i=>!sel[tail[i]].has(i));if(i!==undefined)dropped.add(i);else pending.push(w);}});
  const slot=new Int32Array(8*n).fill(-1),choice=new Int32Array(n).fill(-1);
  function augment(w,seen){for(const i of incoming[w]){const v=tail[i];
    for(let j=8*v;j<8*v+8;j++)if(!seen[j]){
      seen[j]=1;
      if(slot[j]<0||augment(slot[j],seen)){slot[j]=w;choice[w]=i;return true;}
    }
  }return false;}
  for(const w of pending)assert(augment(w,new Uint8Array(8*n)),"odd center matching");
  for(const w of pending)dropped.add(choice[w]);
  for(let v=0;v<n;v++)if(C[v])assert([...sel[v]].filter(i=>dropped.has(i)).length<=9,"bounded lost incidences");
  // Pair at each center, augment length-three paths in the dense allowed graph.
  const history=new Map(),hyperedges=[],paired=new Set(),key=(u,v)=>Math.min(u,v)*n+Math.max(u,v);
  let largestPair=0,largeCenter=0;
  for(let w=0;w<n;w++){
    const a=incoming[w].filter(i=>!dropped.has(i)),s=a.length;
    assert(s%2===0,"even center");if(!s)continue;largeCenter=Math.max(largeCenter,s);
    const ok=(i,j)=>i!==j&&(!sel[tail[a[i]]].has(a[i])||!sel[tail[a[j]]].has(a[j])||(history.get(key(tail[a[i]],tail[a[j]]))||0)<19);
    const mate=new Int32Array(s).fill(-1);
    function pair(i,j){mate[i]=j;mate[j]=i;}
    for(let i=0;i<s;i++)if(mate[i]<0)for(let j=i+1;j<s;j++)if(mate[j]<0&&ok(i,j)){pair(i,j);break;}
    while(mate.includes(-1)){
      const u=mate.indexOf(-1),v=mate.indexOf(-1,u+1);assert(v>=0,"unmatched parity");let done=false;
      for(let x=0;x<s&&!done;x++){const y=mate[x];if(y>=0&&ok(u,x)&&ok(v,y)){pair(u,x);pair(v,y);done=true;}}
      assert(done,"length-three augmentation");
    }
    for(let i=0;i<s;i++)if(i<mate[i]){
      const e=a[i],f=a[mate[i]],u=tail[e],v=tail[f];
      assert(!paired.has(e)&&!paired.has(f)&&u!==v&&head[e]===w&&head[f]===w,"disjoint adjacent pairs");paired.add(e);paired.add(f);
      if(sel[u].has(e)&&sel[v].has(f)){
        const k=key(u,v),count=(history.get(k)||0)+1;history.set(k,count);largestPair=Math.max(largestPair,count);assert(count<=19,"tail multiplicity");
      }
      const H=[];if(sel[u].has(e))H.push(u);if(sel[v].has(f))H.push(v);if(sel[w].has(e)||sel[w].has(f))H.push(w);
      if(H.length)hyperedges.push(H.sort((a,b)=>a-b));
    }
  }
  assert(paired.size+dropped.size===edges.length,"complete partition of edge labels");
  const hd=new Int32Array(n),co=new Map(),triple=new Set();let cd=0;
  for(const H of hyperedges){assert(H.length<=3&&new Set(H).size===H.length,"rank");
    if(H.length===3){const k=H.join(",");assert(!triple.has(k),"distinct triples");triple.add(k);}
    for(let i=0;i<H.length;i++){hd[H[i]]++;for(let j=i+1;j<H.length;j++){let k=key(H[i],H[j]),c=(co.get(k)||0)+1;co.set(k,c);cd=Math.max(cd,c);}}
  }
  let min=Infinity;for(let v=0;v<n;v++)if(C[v])min=Math.min(min,hd[v]);
  assert(min>=h,"hypergraph degree");assert(cd<=20,"hypergraph codegree");
  return {S,h,min,cd,largestPair,largeCenter,edges:edges.length,centers:pending.length};
}
function complete(n,missing=false){let e=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(!missing||u!==0||v!==1)e.push([u,v]);return [n,e];}
function bipart(a,b){let e=[];for(let u=0;u<a;u++)for(let v=a;v<a+b;v++)e.push([u,v]);return [a+b,e];}
function circulant(n,r){let e=[];for(let u=0;u<n;u++)for(let j=1;j<=r;j++){let v=(u+j)%n;e.push([Math.min(u,v),Math.max(u,v)]);}return [n,e];}
function randomGraph(n,p){let e=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(random()<p)e.push([u,v]);return [n,e];}
function attachments(n,a){let [_,e]=complete(n);for(let u=n;u<n+a;u++){const r=1+Math.floor(random()*Math.min(n,Math.max(1,Math.floor(n/3))));for(const v of shuffle(Array.from({length:n},(_,i)=>i)).slice(0,r))e.push([v,u]);}return [n+a,e];}
const cases=[];
for(const n of [34,35,40,50,64,80,100,150])for(const missing of [false,true])cases.push(complete(n,missing));
for(const [a,b] of [[1,63],[1,200],[2,62],[2,160],[3,80],[7,59],[12,60],[15,100],[24,40],[31,33],[32,32],[50,60],[60,120],[100,100]])cases.push(bipart(a,b));
for(const [n,r] of [[100,16],[100,18],[150,20],[150,25],[200,30],[201,35]])cases.push(circulant(n,r));
for(let i=0;i<40;i++)cases.push(randomGraph(100+Math.floor(random()*101),.55+random()*.4));
for(let i=0;i<30;i++)cases.push(attachments(63+Math.floor(random()*51),10+Math.floor(random()*70)));
let result={tested:0,skipped:0,edges:0,maxCodegree:0,maxTailPair:0,maxCenterSize:0,oddMatchingCenters:0,minDegreeSlack:Infinity};
for(const [n,e] of cases){
  let x=reduction(n,e);if(!x){result.skipped++;continue;}result.tested++;result.edges+=x.edges;result.maxCodegree=Math.max(result.maxCodegree,x.cd);result.maxTailPair=Math.max(result.maxTailPair,x.largestPair);result.maxCenterSize=Math.max(result.maxCenterSize,x.largeCenter);result.oddMatchingCenters+=x.centers;result.minDegreeSlack=Math.min(result.minDegreeSlack,x.min-x.h);
}
console.log(JSON.stringify(result));

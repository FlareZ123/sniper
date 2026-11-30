"use strict";
// Exact finite residual certificate for ordinary scramble at k=5.
// No dependencies; run: node half-truncated-cube-residual-agent46.js
function assert(ok,msg){if(!ok)throw new Error(msg);}
function pop(x){x-=(x>>>1)&0x55555555;x=(x&0x33333333)+((x>>>2)&0x33333333);return(((x+(x>>>4))&0x0F0F0F0F)*0x01010101)>>>24;}
const n=16, full=(1<<n)-1;
const edges=[[0,8],[8,9],[9,0],[0,1],[8,2],[9,4],[3,10],[10,11],[11,3],[3,1],[10,2],[11,7],[5,12],[12,13],[13,5],[5,1],[12,4],[13,7],[6,14],[14,15],[15,6],[6,2],[14,4],[15,7]];
const triangles=[[0,8,9],[3,10,11],[5,12,13],[6,14,15]];
const odd=[1,2,4,7];
const eliminationOrder=[0,3,5,6,8,10,9,12,14,11,13,1,2,4,7,15];
function connected(S,adj){let seen=S&-S,fr=seen;while(fr){const b=fr&-fr;fr^=b;const z=adj[31-Math.clz32(b)]&S&~seen;seen|=z;fr|=z;}return seen===S;}
function cutCapacity(S,es){return es.reduce((s,[u,v])=>s+(((S>>>u)^(S>>>v))&1),0);}
function vertexMask(xs){return xs.reduce((s,x)=>s|(1<<x),0);}
function internalClasses(S,L){
 const vs=[];for(let v=0;v<n;v++)if((S>>>v)&1)vs.push(v);
 const ids=new Map(vs.map((v,i)=>[v,i])),es=edges.filter(([u,v])=>ids.has(u)&&ids.has(v)).map(([u,v])=>[ids.get(u),ids.get(v)]);
 const all=(1<<vs.length)-1;let cls=[all];
 for(let T=1;T<all;T+=2)if(cutCapacity(T,es)<L){const next=[];for(const C of cls){const a=C&T,b=C&(all^T);if(a)next.push(a);if(b)next.push(b);}cls=next;}
 return cls.map(C=>vs.filter((v,i)=>(C>>>i)&1)).sort((a,b)=>b.length-a.length||a[0]-b[0]);
}
function main(){
 const adj=Array(n).fill(0);for(const[u,v]of edges){adj[u]|=1<<v;adj[v]|=1<<u;}
 assert(adj.every(x=>pop(x)===3),"cubic");
 const cap=new Uint8Array(1<<n),bonds=[];let mincut=Infinity;
 for(let S=1;S<=full;S++){const b=S&-S,v=31-Math.clz32(b),R=S^b;cap[S]=cap[R]+3-2*pop(adj[v]&R);
 if(!(S&1)||S===full)continue;mincut=Math.min(mincut,cap[S]);if(cap[S]<5&&connected(S,adj)&&connected(full^S,adj))bonds.push({S,c:cap[S],size:pop(S)});}
 assert(mincut===3,"edge connectivity");
 const counts={"singleton":0,"adjacent_pair":0,"triangle":0,"triangle_plus_neighbor":0,"coordinate":0},productive=[];
 const tms=triangles.map(vertexMask);
 for(const b of bonds){
 const sizes=[b.size,n-b.size];let small=sizes[0]<=sizes[1]?b.S:full^b.S,sz=Math.min(...sizes),type;
 if(sz===1)type="singleton";
 else if(sz===2){assert(edges.some(([u,v])=>vertexMask([u,v])===small),"adjacent pair");type="adjacent_pair";}
 else if(sz===3){assert(tms.includes(small),"triangle shore");type="triangle";}
 else if(sz===4){assert(tms.some(T=>!(T&~small)&&pop(small^T)===1&&odd.some(v=>(small^T)===(1<<v))),"triangle plus odd vertex");type="triangle_plus_neighbor";}
 else{assert(sz===8&&b.c===4,"coordinate shore");type="coordinate";}
 counts[type]++;
 const sides=[b.S,full^b.S],anchors=sides.map(T=>new Map());
 for(let i=0;i<2;i++)for(const[u,v]of edges)if(((sides[i]>>>u)^(sides[i]>>>v))&1){const a=((sides[i]>>>u)&1)?u:v;anchors[i].set(a,(anchors[i].get(a)||0)+1);}
 const g=anchors.map(A=>A.size===1?0:A.size);
 const strict=sizes[1]>g[0]&&sizes[0]>g[1];
 if(strict){assert(type==="coordinate","only coordinate bonds productive");const directions=[];
 for(let i=0;i<2;i++){const A=anchors[i],L=b.c-Math.min(...A.values()),q=2*A.size-1,classes=internalClasses(sides[1-i],L);
 assert(A.size===4&&L===3&&q===7,"profile constants");assert(classes[0].length===2,"internal 3-edge classes");
 directions.push({retainedMask:sides[i],removedMask:sides[1-i],anchors:[...A.keys()].sort((a,b)=>a-b),p:A.size,L,q,internalClasses:classes,MExcluded:true,EExcludedByMaximumDegree:3});}
 productive.push({mask:b.S,complement:full^b.S,capacity:b.c,directions});
 }
 }
 assert(JSON.stringify(counts)===JSON.stringify({singleton:16,adjacent_pair:24,triangle:4,triangle_plus_neighbor:12,coordinate:3}),"complete classification counts");
 assert(productive.length===3&&bonds.length===59,"bond counts");
 function canonical(s){
 const parent=Array.from({length:n},(_,i)=>i),find=x=>parent[x]===x?x:parent[x]=find(parent[x]);
 const large=bonds.filter(b=>b.size>s&&n-b.size>s);
 for(const[u,v]of edges)if(!large.some(b=>((b.S>>>u)^(b.S>>>v))&1))parent[find(u)]=find(v);
 const ps=new Map();for(let v=0;v<n;v++){const r=find(v);if(!ps.has(r))ps.set(r,[]);ps.get(r).push(v);}
 const parts=[...ps.values()].sort((a,b)=>a[0]-b[0]),id=Array(n);parts.forEach((xs,i)=>xs.forEach(v=>id[v]=i));
 const weights=new Map();for(const[u,v]of edges)if(id[u]!==id[v]){const a=Math.min(id[u],id[v]),b=Math.max(id[u],id[v]),key=a+","+b;weights.set(key,(weights.get(key)||0)+1);}
 return {s,largeBonds:large.length,parts,edges:[...weights].map(([key,w])=>[...key.split(",").map(Number),w]).sort((a,b)=>a[0]-b[0]||a[1]-b[1])};
 }
 const q7=canonical(7),q8=canonical(8),q6=canonical(6);
 const expectedParts=[[0,8,9],[1],[2],[3,10,11],[4],[5,12,13],[6,14,15],[7]];
 assert(JSON.stringify(q7.parts)===JSON.stringify(expectedParts),"canonical parts at s7");
 const cube=[];for(let u=0;u<8;u++)for(const bit of [1,2,4])if(u<(u^bit))cube.push([u,u^bit,1]);cube.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
 assert(JSON.stringify(q7.edges)===JSON.stringify(cube),"canonical quotient exactly cube");
 assert(q6.parts.length===8&&q8.parts.length===1,"threshold endpoints");
 const fa=adj.slice();let active=full,width=0;const elimination=[];
 for(const v of eliminationOrder){const ns=fa[v]&active,neighbors=[];for(let u=0;u<n;u++)if((ns>>>u)&1)neighbors.push(u);width=Math.max(width,neighbors.length);elimination.push({v,laterNeighbors:neighbors});
 for(const u of neighbors)fa[u]|=ns&~(1<<u);active^=1<<v;}
 assert(active===0&&width===3,"width3 elimination certificate");
 
 const hittingSet=vertexMask(odd),remainingComponents=[];
 let rem=full^hittingSet;
 while(rem){let C=rem&-rem,front=C;while(front){const bit=front&-front;front^=bit;const add=adj[31-Math.clz32(bit)]&rem&~C;C|=add;front|=add;}remainingComponents.push(C);rem^=C;}
 assert(remainingComponents.length===4&&remainingComponents.every(C=>tms.includes(C)&&pop(C)===3&&cap[C]===3),"four-vertex upper certificate");
 const lowerEggVertices=[[1,0],[2,8],[4,9],[7,11]],lowerEggs=lowerEggVertices.map(vertexMask);
 assert(lowerEggs.every(E=>connected(E,adj)),"connected lower eggs");
 assert(lowerEggs.every((E,i)=>lowerEggs.every((F,j)=>i===j||!(E&F))),"disjoint lower eggs");
 let minimumEggCut=Infinity;for(let S=1;S<full;S++)if(lowerEggs.some(E=>!(E&~S))&&lowerEggs.some(E=>!(E&S)))minimumEggCut=Math.min(minimumEggCut,cap[S]);
 assert(minimumEggCut===4,"lower scramble cut order");
 const forced=bonds.filter(b=>Math.min(b.size,n-b.size)<5).map(b=>b.size<5?full^b.S:b.S),balanced=bonds.filter(b=>b.size===8).map(b=>b.S),deletions=[];
 for(let H=0;H<=full;H++)if(pop(H)===4){let rs=full^H,cs=[];while(rs){let C=rs&-rs,fr=C;while(fr){const bit=fr&-fr;fr^=bit;const add=adj[31-Math.clz32(bit)]&rs&~C;C|=add;fr|=add;}cs.push(C);rs^=C;}deletions.push({H,cs});}
 const orientationChecks=[];for(let orientation=0;orientation<8;orientation++){const shores=balanced.map((S,i)=>(orientation>>>i)&1?S:full^S);let obstructions=0;for(const{H,cs}of deletions)if(!cs.some(C=>forced.every(S=>C&S)&&shores.every(S=>C&S)))obstructions++;
 assert(obstructions===10,"targeted orientation obstruction count");assert(!remainingComponents.some(C=>forced.every(S=>C&S)&&shores.every(S=>C&S)),"common H defeats every orientation");orientationChecks.push({orientation,shores,obstructions,commonH:hittingSet});}
 const exactScrambleCertificate={ordinary:4,disjoint:4,upperHittingSet:odd,componentsAfterDeletion:remainingComponents.map(C=>({vertices:Array.from({length:n},(_,i)=>i).filter(v=>(C>>>v)&1),boundary:cap[C]})),lowerEggs:lowerEggVertices,hittingNumber:4,minimumEggCut,targetedDecision:{forcedCutOrientations:forced.length,balancedCuts:balanced,deletions:deletions.length,orientations:orientationChecks}};
 return{construction:"Inflate the four even-parity vertices of the cube to triangles",n,edges,triangles,odd,minimumCut:mincut,cheapBondCounts:counts,totalCheapBonds:bonds.length,productiveBonds:productive,canonicalAtSix:q6,canonicalAtSeven:q7,canonicalAtEight:q8,sigma:8,eliminationOrder,elimination,width,exactScrambleCertificate,scope:"Finite NO profile residual with sn=dsn=4, tw<=3, and sigma=8; does not disprove an unspecified universal constant bound",allChecksPassed:true};
}
console.log(JSON.stringify(main(),null,2));

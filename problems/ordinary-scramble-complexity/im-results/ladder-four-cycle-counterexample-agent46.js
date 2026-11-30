function oracle(n, edges, k, allowed=null) {
 const all=(1<<n)-1;
 function pc(x){let z=0;while(x){x&=x-1;z++;}return z;}
 if(n<k || (allowed!==null&&pc(allowed)<k))return false;
 const adj=new Int32Array(n),deg=new Int16Array(n),w=Array.from({length:n},()=>new Int16Array(n));
 for(const [u,v]of edges){adj[u]|=1<<v;adj[v]|=1<<u;deg[u]++;deg[v]++;w[u][v]++;w[v][u]++;}
 const caps=new Int16Array(1<<(n-1)),cuts=[];
 for(let s=1;s<caps.length;s++){const bit=s&-s,v=31-Math.clz32(bit),r=s^bit;let inner=0;for(let z=r&adj[v];z;z&=z-1){const u=31-Math.clz32(z&-z);inner+=w[v][u];}caps[s]=caps[r]+deg[v]-2*inner;if(caps[s]<k)cuts.push(s);}
 const reqCache=new Map();
 function requirements(e){if(reqCache.has(e))return reqCache.get(e);let p=0n,q=0n;for(let i=0;i<cuts.length;i++){if((e&cuts[i])===e)p|=1n<<BigInt(i);else if(!(e&cuts[i]))q|=1n<<BigInt(i);}const a=[p,q];reqCache.set(e,a);return a;}
 function comps(s){let out=[];while(s){let comp=s&-s,front=comp;s^=comp;while(front){let bit=front&-front;front^=bit;let v=31-Math.clz32(bit),x=adj[v]&s;s^=x;comp|=x;front|=x;}out.push(comp);}return out;}
 const clausesMap=new Map();let impossible=false;
 function process(h){let opts=new Map();for(const e of comps(all^h)){if(allowed!==null&&!(e&allowed))continue;const [p,q]=requirements(e);if(p===0n&&q===0n)return;opts.set(p+","+q,[p,q]);}if(opts.size===0){impossible=true;return;}let vals=[...opts.values()];vals=vals.filter(([p,q])=>!vals.some(([r,s])=>(r!==p||s!==q)&&((r&p)===r)&&((s&q)===s)));let key=vals.map(x=>x.join(",")).sort().join(";");clausesMap.set(key,vals);}
 function combos(start,left,h){if(impossible)return;if(!left){process(h);return;}for(let v=start;v<=n-left;v++)combos(v+1,left-1,h|(1<<v));}
 combos(0,k-1,0);if(impossible)return false;
 const clauses=[...clausesMap.values()].sort((a,b)=>a.length-b.length),cache=new Map();
 function solve(p,q){let key=p+","+q;if(cache.has(key))return cache.get(key);let best=null;for(const cl of clauses){if(cl.some(([r,s])=>(r&p)===r&&(s&q)===s))continue;const opts=cl.filter(([r,s])=>!(r&q)&&!(s&p));if(!opts.length){cache.set(key,false);return false;}if(best===null||opts.length<best.length){best=opts;if(best.length===1)break;}}
 let ans=best===null||best.some(([r,s])=>solve(p|r,q|s));cache.set(key,ans);return ans;}
 return solve(0n,0n);
}

function ladder(na,ae,anchors,len){let edges=ae.slice();for(let i=0;i<len;i++){edges.push([na+i,na+len+i]);if(i){edges.push([na+i-1,na+i],[na+len+i-1,na+len+i]);}}let ports=[0,len,len-1,2*len-1];for(let j=0;j<4;j++)edges.push([anchors[j],na+ports[j]]);return [na+2*len,edges];}

function main() {
const na=6, ae=[];
for(const [u,v] of [[0,1],[0,2],[1,2],[3,4],[3,5],[4,5],[2,5]])ae.push([u,v],[u,v]);
const anchors=[0,3,1,4];
function cut(edges,mask){return edges.reduce((a,[u,v])=>a+(((mask>>u)^(mask>>v))&1),0);}
function mask(vs){return vs.reduce((a,v)=>a|(1<<v),0);}
function assert(x,msg){if(!x)throw Error(msg);}
const [n2,e2]=ladder(na,ae,anchors,2), [n3,e3]=ladder(na,ae,anchors,3);
const T=mask([0,1,2,6,7]), ATop=mask([0,1,2]);
assert(cut(e2,T)===4 && cut(e2,ATop)===4,"L2 cheap cuts");
assert(e2.filter(([u,v])=>u===0||v===0).every(([u,v])=>(T>>u&1)&&(T>>v&1)),"0 has no outside-T neighbor");
assert(e3.filter(([u,v])=>u===2||v===2).every(([u,v])=>u<na&&v<na),"2 has no ladder neighbor");
const certificates=[{"S":[2,5],"T":[0,6],"flow":5,"paths":[[2,0],[2,0],[2,1,0],[2,1,0],[5,3,9,6]]},{"S":[0,6],"T":[1,8],"flow":5,"paths":[[0,1],[0,1],[0,2,1],[0,2,1],[6,7,8]]},{"S":[0,6],"T":[3,9],"flow":5,"paths":[[6,9],[0,2,5,3],[0,2,5,3],[6,7,10,9],[0,1,8,11,4,3]]},{"S":[0,6],"T":[4,11],"flow":5,"paths":[[0,1,8,11],[0,2,5,4],[0,2,5,4],[6,7,10,11],[6,9,3,4]]}];
for(const cert of certificates){
 assert(cert.paths.length===5,"five paths");
 const use=new Map(), caps=new Map();
 function key(u,v){return u<v?u+","+v:v+","+u;}
 for(const[u,v]of e3){const k=key(u,v);caps.set(k,(caps.get(k)||0)+1);}
 for(const path of cert.paths){assert(cert.S.includes(path[0])&&cert.T.includes(path[path.length-1]),"path endpoints");assert(new Set(path).size===path.length,"simple path");for(let i=1;i<path.length;i++){const k=key(path[i-1],path[i]);use.set(k,(use.get(k)||0)+1);}}
 for(const[k,c]of use)assert(c<=(caps.get(k)||0),"edge-disjoint path occurrences");
}
const eggs3=[[2,5],[0,6],[1,8],[3,9],[4,11]].map(mask);
const eggs2=[[0],[1],[3],[4]].map(mask);
function minEggCut(n,edges,eggs){let best=Infinity;for(let s=1;s<(1<<(n-1));s++)if(eggs.some(e=>(e&s)===e)&&eggs.some(e=>!(e&s)))best=Math.min(best,cut(edges,s));return best;}
const min2=minEggCut(n2,e2,eggs2),min3=minEggCut(n3,e3,eggs3);
assert(min2===4&&min3===5,"exact egg cuts");
const decisions=[];
for(const [length,k,expected] of [[2,4,true],[2,5,false],[3,5,true],[3,6,false]]){
 const [n,edges]=ladder(na,ae,anchors,length);
 const ordinary=oracle(n,edges,k),directed=oracle(n,edges,k,(1<<na)-1);
 assert(ordinary===expected&&directed===expected,"exact scramble oracle");
 decisions.push({length,k,ordinary,directed,expected});
}
function terminalProfile(length){
 const [n,edges]=ladder(4,[],[0,1,2,3],length),profile=[];
 for(let s=0;s<16;s++){let best=Infinity;for(let b=0;b<(1<<(2*length));b++)best=Math.min(best,cut(edges,s|(b<<4)));profile.push(best);}
 return profile;
}
const terminalProfiles=[terminalProfile(2),terminalProfile(3)];
for(let s=0;s<16;s++){let bits=0;for(let q=s;q;q&=q-1)bits++;const expected=Math.min(bits,4-bits);assert(terminalProfiles.every(p=>p[s]===expected),"equal terminal mincut profiles");}
return {allPassed:true,terminalProfiles,retainedVertices:na,retainedEdges:ae,cornerAnchors:anchors,
 lowerWitnesses:[{length:2,eggs:eggs2,eggCut:min2},{length:3,eggs:eggs3,eggCut:min3}],
 pathCertificates:certificates,decisions,
 conclusion:"sn(G_2)=4 and sn(G_3)=5; the all-m>=3 extension is analytic"};
}

console.log(JSON.stringify(main(),null,2));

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

function deletionProfiles(m){
 const n=2*m,adj=Array(n).fill(0);for(let i=0;i<m;i++){adj[i]|=1<<(m+i);adj[m+i]|=1<<i;if(i){adj[i]|=1<<(i-1);adj[i-1]|=1<<i;adj[m+i]|=1<<(m+i-1);adj[m+i-1]|=1<<(m+i);}}
 const ports=[0,m-1,m,2*m-1],all=(1<<n)-1,profiles={};
 function pc(x){let z=0;while(x){x&=x-1;z++;}return z;}
 for(let h=0;h<=all;h++){const budget=pc(h);if(budget>4)continue;const D=ports.reduce((a,p,i)=>a|((h>>p&1)<<i),0);let rem=all^h,parts=[];
 while(rem){let comp=rem&-rem,front=comp;rem^=comp;while(front){let bit=front&-front;front^=bit;let add=adj[31-Math.clz32(bit)]&rem;rem^=add;comp|=add;front|=add;}const part=ports.reduce((a,p,i)=>a|((comp>>p&1)<<i),0);if(part)parts.push(part);}
 parts.sort((a,b)=>a-b);const key=D+":"+parts.join(",");profiles[key]=Math.min(profiles[key]??Infinity,budget);
 }
 return profiles;
}

function main(){
function assert(x,msg){if(!x)throw Error(msg);}
function mask(vs){return vs.reduce((a,v)=>a|(1<<v),0);}
function pc(x){let z=0;while(x){x&=x-1;z++;}return z;}
function cut(edges,s){return edges.reduce((a,[u,v])=>a+(((s>>u)^(s>>v))&1),0);}
function core(b){let e=[];for(const[u,v]of [[0,1],[0,2],[1,2],[3,4],[3,5],[4,5]])e.push([u,v],[u,v]);for(let z=0;z<b;z++)e.push([2,5]);return e;}
function graph(m,b){return ladder(6,core(b),[0,3,1,4],m);}
function checkPaths(m,b,certificates){
 const [n,edges]=graph(m,b);
 for(const cert of certificates){
  assert(cert.paths.length===5,"five paths");const used=new Map(),caps=new Map();
  function key(u,v){return u<v?u+","+v:v+","+u;}
  for(const[u,v]of edges){const k=key(u,v);caps.set(k,(caps.get(k)||0)+1);}
  for(const path of cert.paths){assert(cert.S.includes(path[0])&&cert.T.includes(path[path.length-1]),"path endpoints");assert(new Set(path).size===path.length,"simple path");for(let j=1;j<path.length;j++){const k=key(path[j-1],path[j]);used.set(k,(used.get(k)||0)+1);}}
  for(const[k,c]of used)assert(c<=(caps.get(k)||0),"edge-disjoint occurrences");
 }
}
const pathsBridge2=[{"S":[2,5],"T":[0,6],"flow":5,"paths":[[2,0],[2,0],[2,1,0],[2,1,0],[5,3,9,6]]},{"S":[0,6],"T":[1,8],"flow":5,"paths":[[0,1],[0,1],[0,2,1],[0,2,1],[6,7,8]]},{"S":[0,6],"T":[3,9],"flow":5,"paths":[[6,9],[0,2,5,3],[0,2,5,3],[6,7,10,9],[0,1,8,11,4,3]]},{"S":[0,6],"T":[4,11],"flow":5,"paths":[[0,1,8,11],[0,2,5,4],[0,2,5,4],[6,7,10,11],[6,9,3,4]]}];
const pathsBridge1=[{"S":[2,5],"T":[0,6,7],"paths":[[2,0],[2,0],[2,1,0],[2,1,0],[5,3,10,6]]},{"S":[0,6,7],"T":[1,8,9],"paths":[[0,1],[0,1],[0,2,1],[0,2,1],[7,8]]},{"S":[0,6,7],"T":[3,10,11],"paths":[[6,10],[7,11],[0,2,5,3],[0,1,9,13,4,3],[7,8,12,11]]},{"S":[0,6,7],"T":[4,12,13],"paths":[[7,8,12],[6,10,3,4],[0,2,5,4],[0,1,9,13],[7,11,12]]}];
checkPaths(3,2,pathsBridge2);checkPaths(4,1,pathsBridge1);
const cases=[
 {b:1,m:2,value:3,eggs:[[0],[1],[2]]},
 {b:1,m:3,value:4,eggs:[[0,6],[1,8],[3,9],[4,11]]},
 {b:1,m:4,value:5,eggs:[[2,5],[0,6,7],[1,8,9],[3,10,11],[4,12,13]]},
 {b:2,m:2,value:4,eggs:[[0],[1],[3],[4]]},
 {b:2,m:3,value:5,eggs:[[2,5],[0,6],[1,8],[3,9],[4,11]]}
],results=[];
for(const c of cases){
 const[n,e]=graph(c.m,c.b),eggMasks=c.eggs.map(mask);let union=0;for(const egg of eggMasks){assert(!(union&egg),"disjoint eggs");union|=egg;}
 let minimum=Infinity;
 for(let s=1;s<(1<<(n-1));s++)if(eggMasks.some(x=>(x&s)===x)&&eggMasks.some(x=>!(x&s)))minimum=Math.min(minimum,cut(e,s));
 assert(eggMasks.length===c.value&&minimum>=c.value,"lower witness");
 const top=mask([0,1,2,...Array.from({length:c.m},(_,i)=>6+i)]),H=mask([2,...Array.from({length:c.m},(_,i)=>6+i)]);
 assert(cut(e,top)===c.m+c.b&&cut(e,7)===c.b+2,"upper cut capacities");
 assert(e.filter(([u,v])=>u===0||u===1||v===0||v===1).every(([u,v])=>((H|3)>>u&1)&&((H|3)>>v&1)),"top two core vertices isolated by H");
 const decisions=[];
 for(const k of[c.value,c.value+1]){const ordinary=oracle(n,e,k),directed=oracle(n,e,k,63);assert(ordinary===(k===c.value)&&directed===(k===c.value),"exact threshold");decisions.push({k,ordinary,directed});}
 results.push({...c,vertices:n,edgeOccurrences:e.length,eggMasks,minimumEggCut:minimum,decisions});
}
function terminalProfile(length){
 const[n,e]=ladder(4,[],[0,1,2,3],length),profile=[];
 for(let s=0;s<16;s++){let best=Infinity;for(let b=0;b<(1<<(2*length));b++)best=Math.min(best,cut(e,s|(b<<4)));profile.push(best);}
 return profile;
}
const terminalProfiles=[2,3,4].map(m=>({m,profile:terminalProfile(m)}));
for(const {profile}of terminalProfiles)for(let s=0;s<16;s++)assert(profile[s]===Math.min(pc(s),4-pc(s)),"terminal cut profile");
const expected={};
for(let D=0;D<16;D++){const R=15^D,d=pc(D);expected[D+":"+(R?R:"")]=d;const L=R&5,Q=R&10;if(L&&Q){const parts=[L,Q].sort((a,b)=>a-b);expected[D+":"+parts.join(",")]=d===0?2:d+1;}}
function canonical(x){return JSON.stringify(Object.keys(x).sort().map(k=>[k,x[k]]));}
const deletionSignatures=[3,4].map(m=>({m,signature:deletionProfiles(m)}));
for(const {signature}of deletionSignatures)assert(canonical(signature)===canonical(expected),"exact minimum deletion profile");
return{allPassed:true,conclusion:"sn=dsn(G_m,b)=min(m+b,5) for b=1,2; finite thresholds checked, infinite extension analytic",cases:results,pathsBridge1,pathsBridge2,terminalProfiles,deletionSignatureCount:Object.keys(expected).length,deletionSignatures};
}

console.log(JSON.stringify(main(),null,2));

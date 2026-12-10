// Published cubic vertex-transitive census, exact positive horizontal cycle test.
// Input: kguo-sagecode/cubic-vertextransitive-graphs, cubicvt4-300g6.txt
// commit 68c592d4790ab1737f04d86d3102c4999bbc6c09.
// Blob 47d0d932617d217d3ff008b60889acc66024cfab.
// First 395 lines cover all even orders from 4 to 78.
const fs=require("fs");
const data=fs.readFileSync(process.argv[2],"utf8").trim().split(/\r?\n/).slice(0,395);
const expected=[1,2,2,3,4,3,4,5,7,3,11,5,6,10,10,5,12,5,12,10,7,5,32,9,10,13,16,7,38,7,26,11,12,11,37,9,11,14];
function decode(s){
 if(s[0]!==":")throw Error("not sparse6");const a=[...s.slice(1)].map(c=>c.charCodeAt(0)-63);let n=a[0],off=1;if(n===63){if(a[1]===63)throw Error("unsupported large n");n=a[1]*4096+a[2]*64+a[3];off=4;}
 const k=Math.max(1,Math.ceil(Math.log2(n))), adj=Array.from({length:n},()=>[]);let pos=off*6,v=0;const bit=()=>a[pos/6|0]>>(5-pos++%6)&1;
 while(pos+k+1<=a.length*6){let b=bit(),x=0;for(let i=0;i<k;i++)x=2*x+bit();if(b)v++;if(x>=n||v>=n)break;if(x>v)v=x;else{if(x===v||adj[v].includes(x))throw Error("loop/duplicate");adj[v].push(x);adj[x].push(v);}}
 if(!adj.every(x=>x.length===3))throw Error("noncubic");return adj;
}
function root(adj,roots){
 const n=adj.length,d=Array(n).fill(-1),q=[...roots];for(let x of roots)d[x]=0;
 for(let i=0;i<q.length;i++)for(let y of adj[q[i]])if(d[y]<0){d[y]=d[q[i]]+1;q.push(y);}
 if(q.length!==n)throw Error("disconnected");const seen=new Set();
 for(let x=0;x<n;x++){if(d[x]===0||seen.has(x))continue;const comp=[x];seen.add(x);let ok=true;
 for(let j=0;j<comp.length;j++){let v=comp[j],hs=adj[v].filter(y=>d[y]===d[v]);if(hs.length!==2)ok=false;for(let y of hs)if(!seen.has(y)){seen.add(y);comp.push(y);}}
 if(ok)return true;}return false;
}
const count=Array(38).fill(0), vp=[], pass=[];
for(const [i,l] of data.entries()){
 const a=decode(l);const n=a.length;count[n/2-2]++;
 if(!root(a,[0]))continue;vp.push([i+1,n]);
 if(a[0].some(y=>!root(a,[0,y])))continue;
 for(let u=0;u<n;u++){if(!root(a,[u]))throw Error("candidate fails");for(let v of a[u])if(u<v&&!root(a,[u,v]))throw Error("candidate fails edge");}
 pass.push([i+1,n]);
}
if(JSON.stringify(count)!==JSON.stringify(expected))throw Error("count mismatch");
if(JSON.stringify(pass)!=="[[382,78]]")throw Error("survivor mismatch");
console.log("tested",count.reduce((a,b)=>a+b,0));
console.log("vertex-root pass",JSON.stringify(vp));
console.log("all-root pass",JSON.stringify(pass));

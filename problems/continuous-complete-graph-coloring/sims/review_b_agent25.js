// Independent exact integer shortest-path / interval-cover verification, Agent25.
// Usage: node review_b_agent25.js <first-counterexample-agent4.md> <CliqueForestFiniteAgent26.lean>
const fs=require("fs");
function check(n,c,L,balls) {
 const assert=(ok,msg)=>{if(!ok)throw Error(msg)};
 const vd=(v,z)=>v===z?0:L;
 const endpoints=([k,u,v,t])=>u===v?[[u,0]]:[[u,t],[v,L-t]];
 const key=(a,b)=>Math.min(a,b)*n+Math.max(a,b);
 let mind=Infinity;
 for (let i=0;i<balls.length;i++){
   const [k,u,v,t]=balls[i]; assert(k>=0&&k<c&&u>=0&&u<n&&v>=0&&v<n&&(u===v?t===0:t>0&&t<L),"range");
   for(let j=0;j<i;j++){
     const [q,w,z,s]=balls[j]; if(k!==q)continue;
     let d=Math.min(...endpoints(balls[i]).flatMap(([x,a])=>endpoints(balls[j]).map(([y,b])=>a+vd(x,y)+b)));
     if(u!==v&&w!==z&&key(u,v)===key(w,z))d=Math.min(d,Math.abs(t-(u===w?s:L-s)));
     assert(d>L,"distance"); mind=Math.min(mind,d);
   }
 }
 for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){
   let intervals=[];
   for (const ball of balls){
     const [k,a,b,t]=ball,ends=endpoints(ball);
     let d0=Math.min(...ends.map(([x,d])=>d+vd(u,x))),d1=Math.min(...ends.map(([x,d])=>d+vd(v,x)));
     if(d0<=L/2)intervals.push([0,L/2-d0]);
     if(d1<=L/2)intervals.push([L-(L/2-d1),L]);
     if(a!==b&&key(a,b)===key(u,v)){
       let x=a===u?t:L-t;intervals.push([Math.max(0,x-L/2),Math.min(L,x+L/2)]);
     }
   }
   intervals.sort((x,y)=>x[0]-y[0]||x[1]-y[1]);let end=0;
   for(const [lo,hi] of intervals){assert(lo<=end,`gap ${u}-${v} ${end} ${lo}`);end=Math.max(end,hi);}
   assert(end===L,`edge ${u}-${v} uncovered`);
 }
 return {n,c,balls:balls.length,mind};
}
function original(s,k){
 let rows=[...s.matchAll(/^\|(\d)\|([\d,\- ]+)\|([\d,]+)\|$/gm)];
 if(rows.length!==5)throw Error("rows");
 let local=[],h=Array(11).fill(-1);
 for(const [,cs,edges,leaves]of rows){
   let c=+cs, E=edges.trim().split(/,\s*/).map(e=>e.split("-").map(Number)),mark=leaves.split(",").map(Number),root=5+c,p=new Map([[root,-1]]),dep=new Map([[root,0]]);
   for(let z=0;z<10;z++)for(const [a,b]of E){if(p.has(a)&&!p.has(b)){p.set(b,a);dep.set(b,dep.get(a)+1)}if(p.has(b)&&!p.has(a)){p.set(a,b);dep.set(a,dep.get(b)+1)}}
   if(p.size!==10||p.has(c))throw Error("tree");h[c]=c;local.push([c,c,c,0]);
   for(const [u,v]of p){if(v<0)continue;let is=mark.includes(u);if(is){if(v>=5||E.filter(e=>e.includes(u)).length!==1)throw Error("mark");h[u]=c;}local.push([c,u,v,is?1:20-dep.get(u)]);}
 }
 if(h.some(x=>x<0))throw Error("marks");
 let out=[];for(let i=0;i<k;i++)for(const [c,u,v,t]of local)out.push([5*i+c,11*i+u,11*i+v,t]);
 function assign(ts){let ans=[];function go(j,used){if(j===ts.length)return true;for(let c=0;c<5;c++)if(!(used>>c&1)&&c!==h[ts[j]]){ans.push(c);if(go(j+1,used|1<<c))return true;ans.pop();}return false;}if(!go(0,0))throw Error("Hall");return ans;}
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++){
   let left=Array.from({length:11},()=>[]),right=Array.from({length:11},()=>[]);
   for(let u=0;u<11;u++)for(let v=0;v<11;v++){
     if(u<5&&v<5)continue;let l;
     if(u>=5&&v>=5)l=(v-u+6)%6<=2;
     else if(u>=5)l=[(u-5)%5,(u-4)%5].includes(v);
     else l= ![(v-5)%5,(v-4)%5].includes(u);
     (l?left[u]:right[v]).push(l?v:u);
   }
   for(let u=0;u<11;u++)for(const [arr,from,to] of [[left[u],i,j],[right[u],j,i]]){
     let cols=assign(arr);for(let z=0;z<arr.length;z++)out.push([5*to+cols[z],11*from+u,11*to+arr[z],2]);
   }
 }
 return check(11*k,5*k,100,out);
}
function finite(s){
 let outputs=[];
 for(let c=3;c<=11;c++){
   let M=s.match(new RegExp(`def arcs${c} : List Arc := \\[([\\s\\S]*?)\\]\\s*theorem cert${c} : check ${c} (\\d+)`));
   if(!M)throw Error("parse");let b=+M[2];if(b*(b-1)>2*c*(c-2)||(b+1)*b<=2*c*(c-2))throw Error("not maximal");
   let arcs=[...M[1].matchAll(/⟨(\d+),(\d+),(\d+),(\d+)⟩/g)].map(z=>z.slice(1).map(Number)),balls=Array.from({length:c},(_,i)=>[i,i,i,0]).concat(arcs);
   for(let j=0;j<=b;j++) outputs.push(check(c+j,c,8*(c+b),balls.filter(x=>x[1]<c+j&&x[2]<c+j)));
 }
 return outputs;
}
const [a,b]=process.argv.slice(2).map(p=>fs.readFileSync(p,"utf8"));
console.log(JSON.stringify({original:[1,2,3,4,5].map(k=>original(a,k)),finite:finite(b)},null,2));

// Exact finite proof of cart(R_4,4)=118. Node >= 16; no dependencies.
function verifyRookCarton(){
"use strict";
const assert=(x,msg)=>{if(!x)throw Error(msg)};
const pop=x=>{let n=0;while(x){x&=x-1;n++}return n};
const bit=x=>31-Math.clz32(x&-x);
const V=Array.from({length:16},(_,i)=>i), all=(1<<16)-1;
const adj=V.map(v=>V.reduce((s,u)=>u!==v&&(u>>2===v>>2||(u&3)===(v&3))?s|(1<<u):s,0));
const rc=m=>{let r=0,c=0;while(m){const v=bit(m);m&=m-1;r|=1<<(v>>2);c|=1<<(v&3)}return [r,c]};
const Ts=[];for(let a=0;a<16;a++)for(let b=a+1;b<16;b++)for(let c=b+1;c<16;c++){const t=(1<<a)|(1<<b)|(1<<c);if([a,b,c].some(v=>pop(adj[v]&t)===2))Ts.push(t)}
assert(Ts.length===176,"connected triple count");
const L=Ts.filter(t=>{const [r,c]=rc(t);return pop(r)===2&&pop(c)===2});
assert(L.length===144,"L count");
const Lset=new Set(L),tri=Ts.filter(t=>!Lset.has(t));
const block=(r,c)=>L.filter(t=>{const [a,b]=rc(t);return a===r&&b===c}).sort((a,b)=>a-b);
const G=[];for(const r of [3,5,9])for(const c of [3,5,9])for(const d of [c,15^c])G.push([...block(r,d),...block(15^r,15^d)]);
const gi=new Map;G.forEach((g,i)=>{assert(g.length===8,"group size");g.forEach((t,b)=>{assert(!gi.has(t),"duplicate group triple");gi.set(t,[i,b])})});assert(gi.size===144,"group coverage");
const missing=new Set([259,515,4101,16389,4105,32777,81,145,273,769,4353,518,1030,522,2058,546,8226,8706,16396,32780,84,196,1092,1540,17412,152,200,2568,34824,4144,8240,1296,2320,4368,12304,8288,16480,8352,32928,8736,1344,3136,17472,24640,2432,3200,34944,41088,1792,2816,20736,37120,3584,21504,50176,38912,51200,28672]);
assert(missing.size===58&&[...missing].every(t=>Ts.includes(t)),"witness missing set");
const bad=Array.from({length:18},()=>Array.from({length:8},()=>new Uint8Array(18)));
let cuts=0,mincut=Infinity,six=0,pairs=0,twoTri=0;
const blockHit=new Set,triHit=new Set;
for(let u=0;u<=all;u++){
 const s=pop(u);
 if(s>=3&&s<=13){let c=0;for(let x=u;x;x&=x-1)c+=pop(adj[bit(x)]&~u);mincut=Math.min(mincut,c);cuts++}
 if(s!==6)continue;six++;
 const ins=Ts.filter(t=>(t&u)===t);
 assert(ins.some(t=>!missing.has(t)),"uncovered six-set");
 if(ins.length===2){
  if(ins.every(t=>Lset.has(t))){pairs++;const [[i,a],[j,b]]=ins.map(t=>gi.get(t));bad[i][a][j]|=1<<b;bad[j][b][i]|=1<<a}
  else if(ins.every(t=>!Lset.has(t))){twoTri++;ins.forEach(t=>triHit.add(t))}
 }
 if(ins.length===4&&ins.every(t=>Lset.has(t))){const q=ins.map(t=>gi.get(t));if(q.every(([i,b])=>i===q[0][0]&&(b>>2)===(q[0][1]>>2)))blockHit.add(2*q[0][0]+(q[0][1]>>2))}
}
assert(mincut===12&&six===8008&&blockHit.size===36&&twoTri===16&&triHit.size===32,"cut, block, triangle checks");
for(let i=0;i<18;i++)for(let a=0;a<4;a++)assert((bad[i][a][i]&240)===240,"complement pair forbidden");
assert(pairs===576,"L pair count");
// Every missing L-set uses at most three positions of one of two complementary blocks.
const opts=[0];for(let z=1;z<=3;z++)for(let a=1;a<16;a++)if(pop(a)===z)opts.push(a,a<<4);
const w=opts.map(pop),M=opts.length,allD=(1<<M)-1;
assert(M===29,"29 domain states");
const atleast=[0,0,0,0];for(let o=0;o<M;o++)for(let z=0;z<=w[o];z++)atleast[z]|=1<<o;
const mw=d=>{for(let z=3;z>=0;z--)if(d&atleast[z])return z;throw Error("empty domain")};
const comp=Array.from({length:18},()=>Array.from({length:M},()=>new Int32Array(18)));
const interact=Array.from({length:18},()=>new Uint8Array(18));
for(let i=0;i<18;i++)for(let o=0;o<M;o++)for(let j=0;j<18;j++){
 let b=0;if(i!==j)for(let a=opts[o];a;a&=a-1)b|=bad[i][bit(a)][j];
 if(b)interact[i][j]=1;
 for(let p=0;p<M;p++)if(!(opts[p]&b))comp[i][o][j]|=1<<p;
}
const perms=[];for(let a=0;a<4;a++)for(let b=0;b<4;b++)if(b!==a)for(let c=0;c<4;c++)if(c!==a&&c!==b)for(let d=0;d<4;d++)if(d!==a&&d!==b&&d!==c)perms.push([a,b,c,d]);
const acts=[];
for(const p of perms)if([3,12].includes((1<<p[0])|(1<<p[1])))for(const q of perms){
 const a=[];for(let i=0;i<6;i++)for(const t of G[i]){
  let s=0;for(let z=t;z;z&=z-1){const v=bit(z);s|=1<<(4*p[v>>2]+q[v&3])}
  const [j,b]=gi.get(s);assert(j<6,"stabilizer action");a.push(8*j+b);
 }
 acts.push(a);
}
assert(acts.length===192,"stabilizer size");
const powers=Array.from({length:48},(_,i)=>2**i);
const reps=new Set;let rowNodes=0,full=0;
function enumRow(ds,i,val,chosen,code){
 rowNodes++;if(i===6){
  if(val<15)return;full++;
  for(const a of acts){let z=0;for(let j=0;j<6;j++)for(let b=chosen[j];b;b&=b-1)z+=powers[a[8*j+bit(b)]];if(z<code)return}
  reps.add(code);return;
 }
 let upper=val;for(let j=i;j<6;j++)upper+=mw(ds[j]);if(upper<15)return;
 for(let p=ds[i];p;p&=p-1){const o=bit(p);if(upper-mw(ds[i])+w[o]<15)continue;
  const dn=ds.slice();let ok=true;for(let j=i+1;j<6;j++){dn[j]&=comp[i][o][j];if(!dn[j]){ok=false;break}}
  if(ok){chosen[i]=opts[o];enumRow(dn,i+1,val+w[o],chosen,code+opts[o]*256**i)}
 }
}
enumRow(new Int32Array(18).fill(allD),0,0,new Uint8Array(6),0);
assert(full===32352&&reps.size===201,"strip count and orbit count");
// Exact upper-bound search: any set with 43 missing L triples has a row-partition strip
// of size at least 15. Row permutations take it to the first strip; its stabilizer
// takes the strip pattern to one of the enumerated representatives.
let searchNodes=0;
function propagate(ds,active,need){
 let sum=0;for(let z=active;z;z&=z-1){const i=bit(z);if(!ds[i])return -1;sum+=mw(ds[i])}
 if(sum<need)return -1;
 let changed=true;
 while(changed){changed=false;
  for(let z=active;z;z&=z-1){const i=bit(z),d=ds[i],mi=mw(d);let keep=d&atleast[Math.max(0,need-(sum-mi))];
   for(let p=keep;p;p&=p-1){const o=bit(p);let s=w[o];for(let y=active&~(1<<i);y;y&=y-1){const j=bit(y),d2=ds[j]&comp[i][o][j];if(!d2){s=-1000;break}s+=mw(d2)}
    if(s<need)keep&=~(1<<o);
   }
   if(!keep)return -1;if(keep!==d){ds[i]=keep;sum+=mw(keep)-mi;changed=true;if(sum<need)return -1}
  }
 }
 return sum;
}
function search(ds,active,need){
 searchNodes++;if(need<=0)return true;if(!active)return false;
 const bound=propagate(ds,active,need);if(bound<0)return false;
 let i=-1,score=Infinity;for(let z=active;z;z&=z-1){const j=bit(z),m=mw(ds[j]),num=pop(ds[j]),nm=pop(ds[j]&atleast[m]);let deg=0;for(let y=active&~(1<<j);y;y&=y-1)deg+=interact[j][bit(y)];const s=(num+2*nm)/(1+deg);if(s<score){score=s;i=j}}
 const rest=active&~(1<<i);
 for(let z=3;z>=0;z--)for(let p=ds[i]&atleast[z]&~(z===3?0:atleast[z+1]);p;p&=p-1){
  const o=bit(p);if(w[o]+bound-mw(ds[i])<need)continue;const dn=ds.slice();let ok=true;
  for(let y=rest;y;y&=y-1){const j=bit(y);dn[j]&=comp[i][o][j];if(!dn[j]){ok=false;break}}
  if(ok&&search(dn,rest,need-w[o]))return true;
 }
 return false;
}
for(const rep of reps){
 const ds=new Int32Array(18).fill(allD);let val=0;
 for(let i=0;i<6;i++){const m=Math.floor(rep/256**i)%256,o=opts.indexOf(m);assert(o>=0,"representative domain");val+=w[o];for(let j=6;j<18;j++)ds[j]&=comp[i][o][j]}
 assert(!search(ds,((1<<18)-1)&~63,43-val),"43 missing L triples found");
}
const result={connectedTriples:Ts.length,LTriples:L.length,trianglePairs:twoTri,cutCount:cuts,minRestrictedCut:mincut,sixSets:six,LPairConstraints:pairs,blockConstraints:blockHit.size,stripAssignments:full,stripRepresentatives:reps.size,stripNodes:rowNodes,searchNodes,missingL:[...missing].filter(t=>Lset.has(t)).length,missingTriangles:[...missing].filter(t=>!Lset.has(t)).length,carton:Ts.length-missing.size};
return result;
}
console.log(JSON.stringify(verifyRookCarton(),null,2));

'use strict';
// Node.js, exact integer arithmetic only. Lower relation built from 13 witnesses.
function clusterCheck(){
const seeds=[
["034512","053412","045312"],
["034512","053412","145302"],
["034512","053412","145032"],
["034512","053412","345012"],
["043521","054231","235401"],
["043521","054231","235041"],
["034512","153402","245310"],
["034521","153402","245103"],
["034521","153420","345120"],
["043521","154203","235104"],
["043521","154203","235014"],
["045321","104523","350124"],
["054321","125043","342150"]];
const check=(x,m)=>{if(!x)throw Error(m)};
const perms=a=>a.length===0?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[x,...p]));
const pop=n=>{let s=0;for(;n;n&=n-1)s++;return s};
const sig=[];const id={};for(let c=0;c<6;c++)for(let p=0;p<64;p++)if(pop(p)===2&&!(p>>c&1)){id[[c,p]]=sig.length;sig.push([c,p])}
const D=(i,j)=>sig[i][0]===sig[j][0]&&!(sig[i][1]&sig[j][1]);
const B=(i,j)=>sig[i][0]!==sig[j][0]&&pop(sig[i][1]|sig[j][1]|1<<sig[i][0]|1<<sig[j][0])<=4;
const port=(s,i)=>id[[s[i],(1<<s[3+(i+1)%3])|(1<<s[3+(i+2)%3])]];
const P6=perms([0,1,2,3,4,5]),P3=perms([0,1,2]);
const G=new Uint8Array(60**3);const index=(i,j,k)=>(i*60+j)*60+k;
for(const words of seeds){const t=words.map(w=>[...w].map(Number));check(t.every(s=>s.length===6&&new Set(s).size===6&&s.every(c=>c>=0&&c<6)),"bad state");check(t.every((s,i)=>D(port(s,1),port(t[(i+1)%3],2))),"bad seed");for(const p of P6){const v=t.map(s=>port(s.map(c=>p[c]),0));for(const q of P3)G[index(...q.map(i=>v[i]))]=1}}
const all=Array.from({length:60},(_,i)=>i),d=all.map(i=>all.filter(j=>D(i,j))),b=all.map(i=>all.filter(j=>B(i,j)));
const bit=all.map(i=>1n<<BigInt(i));const bits=a=>a.reduce((r,i)=>r|bit[i],0n);const dm=d.map(bits),bm=b.map(bits);const card=m=>{let n=0;while(m){m&=m-1n;n++}return n};
const row=all.map(i=>all.map(j=>bits(all.filter(k=>G[index(i,j,k)]))));
const reach=(m,rel)=>all.reduce((a,i)=>m&bit[i]?a|rel[i]:a,0n);
const O=all.map(x=>all.map(y=>{let r=0n;for(const i of d[x])for(const j of d[y])r|=row[i][j];return r}));
const R=O.flat().map(m=>reach(m,dm)),Rs=[...new Set(R)];
const F=all.map(x=>all.map(i=>reach(bits(all.filter(j=>row[i][j]&dm[x])),dm)));
const C=all.map(x=>all.map(i=>bits(all.filter(j=>row[i][j]&dm[x]))));
const min=a=>Math.min(...a.map(card));
check(min(O.flat())>=16,"O");
check(min(O.flat().map(m=>reach(m,bm)))>=57,"B-root");
const minC=min(Rs.map(r=>reach(r,C[0])));check(min(R)>=24&&minC>=52,"path3");
check(all.every(x=>all.some(y=>d[y].every(z=>B(x,z)))),"surrogate");
// Two blocks with two joins, at least one B. Outside prescriptions are D.
let badParallel=0;
for(const rel of [dm,bm])for(const y of all){let ok=false;for(const i of d[0])for(const j of d[y])for(const a of all)if(row[i][a])for(const aa of b[a])if(reach(row[i][a],rel)&row[j][aa])ok=true;if(!ok)badParallel++}
// Three joins, at least one B. Fix one actual port signature by relabeling.
let badTriple=0;for(const r of [dm,bm])for(const s of [dm,bm]){let ok=false;for(const i of all)for(const j of all)if(row[i][j]&bit[0])for(const ii of b[i])for(const jj of all)if(r[j]&bit[jj]&&row[ii][jj]&s[0])ok=true;if(!ok)badTriple++}
// Correct the marked port to the first coordinate in this root-three test.
badTriple=0;for(const r of [dm,bm])for(const s of [dm,bm]){let ok=false;for(const i of all)for(const j of all)if(row[0][i]&bit[j])for(const aa of b[0])for(const bb of all)if(r[i]&bit[bb]&&row[aa][bb]&s[j])ok=true;if(!ok)badTriple++}
// Three blocks, all joins D: 3-cycle, doubled path, doubled cycle.
let badCycle=0;
for(const y of all)for(const z of all){let ok=false;for(const i of all){if(ok)break;for(const j of d[i]){let u=F[0][i],v=F[y][j];for(const k of all)if(u&bit[k]&&C[z][k]&v){ok=true;break}if(ok)break}}if(!ok)badCycle++}
let dp=0n;for(const i of d[0])for(const a of all)if(row[i][a])for(const aa of d[a]){let x=reach(row[i][a],dm);for(const bb of all)if(x&bit[bb])dp|=row[aa][bb]}
let badDoublePath=Rs.filter(r=>!(r&dp)).length;
let okDoubleCycle=false;
for(const i of d[0])for(const a of all)for(const b0 of all)if(row[i][a]&bit[b0])for(const aa of d[a])for(const bb of d[b0])for(const x of all)for(const xx of d[x])if(reach(row[aa][x],dm)&row[bb][xx])okDoubleCycle=true;
check(badParallel===0&&badTriple===0&&badCycle===0&&badDoublePath===0&&okDoubleCycle,"root shapes");
return {triples:G.reduce((a,x)=>a+x,0),minO:min(O.flat()),minB:min(O.flat().map(m=>reach(m,bm))),R:Rs.length,minR:min(R),minC,badParallel,badTriple,badCycle,dp:card(dp),badDoublePath,okDoubleCycle};
}
console.log(JSON.stringify(clusterCheck()));

"use strict";
// Agent123 independent common-hyperplane terminal, 2026-12-14.
// The only borrowed input is the frozen A13 normalized tuple key set.
// No predecessor code is executed; all moment and polynomial arithmetic is independent.
const fs=require("fs"),crypto=require("crypto"),path=require("path");
const raw=fs.readFileSync(process.argv[2]||path.join(__dirname,"small_double_terminal_agent13.js"));
const git=crypto.createHash("sha1").update("blob "+raw.length+"\0").update(raw).digest("hex");
if(git!=="1aa1e4cb254f362c66a40849cd3197e945382648")throw Error("wrong initial key blob: "+git);
const keys=JSON.parse(raw.toString("utf8").match(/const FRESH_KEYS=(\{[^\n]+\});/)[1]);
function checkCommonSpace(keys) {
 const mod=n=>(n%5+5)%5,inv=[0,1,3,2,4],v=n=>[n%5,Math.floor(n/5)%5,Math.floor(n/25)%5,Math.floor(n/125)%5], dot=(a,b)=>mod(a.reduce((s,x,i)=>s+x*b[i],0));
 const all=Array.from({length:625},(_,i)=>v(i));const codes=xs=>xs.reduce((s,x,i)=>s+x*5**i,0);
 const masks=[];for(let i=0;i<4096;i++){let b=0;for(let j=0;j<12;j++)if(i>>j&1)b^=j+4;if(!b&&i<2048)masks.push(i);}
 if(masks.length!==128)throw Error("binary mask count");
 const mons=all.filter(a=>a.reduce((s,x)=>s+x,0)===3);
 function reduce(rows,n){const p=Array(n);for(const rr of rows){const a=Array.from(rr);for(let i=0;i<n;i++)if(a[i]){if(!p[i]){const u=inv[a[i]];for(let j=i;j<=n;j++)a[j]=mod(a[j]*u);p[i]=a;break;}const u=a[i];for(let j=i;j<=n;j++)a[j]=mod(a[j]-u*p[i][j]);}if(a.slice(0,n).every(x=>x===0)&&a[n])return null;}return p.filter(Boolean);}
 function adapted(slots,n){const j=n.findIndex(x=>x);const ids=[0,1,2,3].filter(i=>i!==j);return slots.map(x=>[...ids.map(i=>x[i]),dot(n,x)]);}
 function moment(slots){const lab=[slots[0],slots[0],slots[1],slots[1],slots[2],slots[2],slots[3],slots[3],...slots.slice(4)];const center=Array.from({length:4},(_,j)=>mod(3*lab.reduce((s,x)=>s+x[j],0)));
 return masks.map(mask=>{const x=center.map((a,j)=>mod(a-lab.reduce((s,y,i)=>s+((mask>>i)&1)*y[j],0)));return [...mons.map(e=>{let m=1;for(let i=0;i<4;i++)for(let k=0;k<e[i];k++)m=mod(m*x[i]);return m;}),...x,+(mask===0)];});
 }
 function multiply(poly,x){const out=new Uint8Array(625);for(let i=0;i<625;i++)if(poly[i])for(let j=0;j<4;j++)if(x[j]&&all[i][j]<4){const k=i+5**j;out[k]=mod(out[k]+poly[i]*x[j]);}return out;}
 function image(F,h){return mons.map(e=>{const a=e.map((x,j)=>4-x-h[j]);if(a.some(x=>x<0||x>4))return 0;const coef=F[codes(a)];let f=1;for(const n of e)if(n===2)f=mod(f*2);else if(n===3)f=mod(f*6);return mod(coef*inv[f]);});}
 const stat={tuples:0,skippedC4:0,profiles:0,extGate:0,totalGate:0,momentContradictions:0,survivors:[],byRank4:0,byRank3:0,rankHist:{}};
 for(const [label,ks] of Object.entries(keys))for(const key of ks){const slots=Array.from({length:8},(_,j)=>key.slice(4*j,4*j+4).split("").map(Number));const ns=all.slice(1).filter(n=>n.find(x=>x)===1&&slots.slice(4).every(y=>dot(n,y)===0));if(!ns.length){stat.skippedC4++;continue;}if(ns.length!==1)throw Error("C span not three");const n=ns[0],xs=adapted(slots,n),rows=reduce(moment(xs),24);if(rows===null)throw Error("inconsistent initial moments");stat.tuples++;stat[label==="rank4"?"byRank4":"byRank3"]++;stat.rankHist[rows.length]=(stat.rankHist[rows.length]||0)+1;
 for(let k=0;k<81;k++){let q=k;const N=Array.from({length:4},()=>{const r=q%3;q=Math.floor(q/3);return r;});const M=N.reduce((s,x)=>s+x,0),r=13-M;
 if(M<4)continue;stat.profiles++;
 if(N.reduce((s,a,i)=>s+a*+(xs[i][3]!==0),0)<4){stat.extGate++;continue;}
 if(mod(N.reduce((s,a,i)=>s+(a+1)*xs[i][3],0))!==0){stat.totalGate++;continue;}
 let F=new Uint8Array(625);F[0]=1;for(let j=0;j<4;j++)for(let k=0;k<N[j];k++)F=multiply(F,xs[j]);
 const hmons=all.filter(h=>h[3]===0&&h.reduce((s,x)=>s+x,0)===r),images=hmons.map(h=>image(F,h));
 const test=rows.map(row=>[...images.map(col=>mod(col.reduce((s,x,i)=>s+x*row[i],0))),...row.slice(20)]);
 if(reduce(test,images.length+4)===null)stat.momentContradictions++;else stat.survivors.push({key,N,rank:label});
 }
 }
 return stat;
}
const report=checkCommonSpace(keys);
if(report.tuples!==490||report.skippedC4!==1||report.profiles!==24500||report.extGate!==0||report.totalGate!==19165||report.momentContradictions!==5335||report.survivors.length)throw Error(JSON.stringify(report));
console.log(JSON.stringify(report,null,2));

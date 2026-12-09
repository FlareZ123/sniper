#!/usr/bin/env node
// Exact finite graph classification; analytic proofs in the companion manuscript.
const fs=require('fs');
function classify(data) {
const assert=(v,msg="assertion")=>{if(!v)throw Error(msg)};
const K=data.trim().split("\n").map(l=>({code:l.split(/\s+/)[0],k:[...l.split(/\s+/)[0]].map(c=>parseInt(c,32)-8)}));assert(K.length===91&&new Set(K.map(x=>x.code)).size===91);
const perms=a=>a.length===0?[[]]:a.flatMap((v,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[v,...p]));
const P3=perms([0,1,2]), P4=perms([0,1,2,3]);const std=p=>p.map(a=>p.filter(b=>b<a).length).join("");const ix=Object.fromEntries(P3.map((p,i)=>[p.join(""),i]));const cat=(a,b,d)=>+(a<b)+ +(d<b);const T=(k,a,b,c,d)=>k[6+9*+(a>d)+3*cat(a,b,d)+cat(a,c,d)];
const val=(k,w)=>{let n=w.length;if(n<2)return 0;if(n===2)return +(w[0]>w[1]);let s=0;for(let i=0;i<n-2;i++)s+=k[ix[std(w.slice(i,i+3))]];for(let i=1;i<n-2;i++)s-=+(w[i]>w[i+1]);for(let i=0;i<n;i++)for(let j=i+3;j<n;j++)s+=T(k,w[i],w[i+1],w[j-1],w[j]);return s};
const rc=p=>p.slice().reverse().map(v=>-v);
function reverseKey(k){let z=P3.map(p=>val(k,rc(p)));let t=Array(18).fill(null);for(let p of P4){let i=9*+(p[0]>p[3])+3*cat(p[0],p[1],p[3])+cat(p[0],p[2],p[3]);let v=val(k,rc(p))-val(k,rc(p.slice(0,3)))-val(k,rc(p.slice(1)))+ +(p[1]>p[2]);assert(t[i]===null||t[i]===v);t[i]=v}assert(t.every(v=>v!==null));return z.concat(t)}
function graph(k){let G=[];for(const [a,b] of [[3,6],[6,3]]){let reps=[[1,2],[4,5],[7,8]],E=[];let h=reps.map(v=>k[ix[std([v[0],a,b])]]- +(v[0]>a));for(let c=0;c<3;c++)for(let d=0;d<3;d++)for(let u of reps[c])for(let v of reps[d])if(u!==v)E.push([c,d,T(k,u,v,a,b)]);let D=[0,0,0];for(let q=0;q<3;q++){let D2=D.slice();for(let [c,d,w] of E)D2[d]=Math.min(D2[d],D[c]+w);if(q===2&&D2.some((v,i)=>v<D[i]))return null;D=D2}if(D.some((v,i)=>v+h[i]<0))return null;assert(E.every(([c,d,w])=>w+D[c]-D[d]>=0));G.push({D,h})}return G}
function increment(k,G,w){let n=w.length;if(n<2)return 0;if(n===2)return +(w[0]>w[1]);let a=w[n-2],b=w[n-1],{D,h}=G[+(a>b)];let c=v=>cat(a,v,b);let x=-D[c(w[0])]+h[c(w[n-3])]+D[c(w[n-3])];for(let i=0;i<n-3;i++)x+=T(k,w[i],w[i+1],a,b)+D[c(w[i])]-D[c(w[i+1])];return x}
let counts={},mins={},samples={},fail=[],witnessCounts={},checks=0,monotoneChecks=0,openChecks=0;const words=Array.from({length:8},(_,n)=>perms(Array.from({length:n},(_,i)=>i)));
for(let {k,code} of K){let D=P3.map((p,i)=>k[i]- +(p[0]>p[1])- +(p[1]>p[2]));let c=D.map((v,i)=>v-T(k,P3[i][0],P3[i][1],P3[i][1],P3[i][2]));let open=D.every(v=>v>=0)&&k.slice(6).every(v=>v>=0);let pre=graph(k),kr=reverseKey(k),suf=graph(kr);assert(!open||(pre&&suf));let type=`${+!!pre}${+!!suf}${+open}`;counts[type]=(counts[type]??0)+1;samples[type]??=code;let min=!open?"none":k.slice(6).every((v,i)=>v===+(i>=9))&&D.every((v,i)=>v===+(P3[i][0]>P3[i][2]))?2:c.every(v=>v>=0)?3:4;mins[min]=(mins[min]??0)+1;if(!pre&&!suf)fail.push(code);let wp=0,ws=0,wo=0;
for(let n=2;n<words.length;n++){for(let w of words[n]){let f=val(k,w),l=val(k,w.slice(0,-1)),rr=val(k,w.slice(1)),m=f-l-rr+val(k,w.slice(1,-1));let mr=n===2?+(w[0]>w[1]):n===3?D[ix[std(w)]]:T(k,w[0],w[1],w[n-2],w[n-1]);assert(m===mr,"mixed");assert(val(kr,rc(w))===f,"rc");checks++;if(f<l&&!wp)wp=n;if(f<rr&&!ws)ws=n;if(m<0&&!wo)wo=n;if(pre){assert(f-l>=0&&increment(k,pre,w)===f-l,"prefix");monotoneChecks++}if(suf){let v=rc(w);assert(f-rr>=0&&increment(kr,suf,v)===f-rr,"suffix");monotoneChecks++}if(open){assert(m>=0);openChecks++}}}
assert(!!pre===!wp&&!!suf===!ws&&open===!wo,"witness");for(let [name,v] of [["prefix",wp],["suffix",ws],["open",wo]])if(v){witnessCounts[name]??={};witnessCounts[name][v]=(witnessCounts[name][v]??0)+1}
}
return {counts,mins,samples,fail,witnessCounts,checks,monotoneChecks,openChecks};
}
const out=classify(fs.readFileSync(require('path').join(__dirname,'q30_certificates.txt'),'utf8'));
console.log(JSON.stringify(out,null,2));
if(JSON.stringify(out.counts)!==JSON.stringify({100:25,111:29,'010':25,'000':12})) throw Error('counts');
console.log('PASS');

#!/usr/bin/env node
// Independent exact replay of equality face up to triple elimination.
// Final incidence weights use analytic argument in order120-independent-review-agent11.md.
// node check_order120_quotient_agent11.js [Director source] [Agent57 duals]
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const source=fs.readFileSync(process.argv[2]||path.join(__dirname,'../formal/CheegerFourSharpDirector.lean'));
const raw=fs.readFileSync(process.argv[3]||path.join(__dirname,'cheeger-equality-duals-agent57.json'));
const pin=x=>crypto.createHash('sha1').update('blob '+x.length+'\0').update(x).digest('hex');
if(pin(source)!=='d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42'||pin(raw)!=='3da789427826b7a31d63d3bda24fbfc5c7dc1a2f')throw Error('pin');
const s=source.toString(),data=JSON.parse(raw);
const F=32767,n=135,ms=Array.from({length:15},(_,j)=>j+1),pc=x=>x.toString(2).replace(/0/g,'').length;
const edge=ms.flatMap(a=>ms.filter(b=>a<b).map(b=>[a,b]));
const z=()=>Array(n).fill(0n),unit=i=>{const a=z();a[i]=1n;return a},sum=(a,b,k=1n)=>a.map((v,i)=>v+k*b[i]);
const mask=f=>ms.reduce((s,a)=>s+(f(a)?1<<(a-1):0),0),S=[0,1,2,3].map(i=>mask(a=>a&(1<<i)));
const known=[...S,mask(a=>pc(a)>=3)];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)known.push(F^(S[i]|S[j]));for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let k=j+1;k<4;k++)if(i!==j&&i!==k)known.push(S[i]|(S[j]&S[k]));
const U=s=>Array.from({length:n},(_,i)=>BigInt(i<15?(s>>i&1):0)),M=s=>Array.from({length:n},(_,i)=>BigInt(i>=15&&i<30?(s>>(i-15)&1):0)),C=s=>Array.from({length:n},(_,i)=>i<30?0n:BigInt(((s>>(edge[i-30][0]-1))^(s>>(edge[i-30][1]-1)))&1));
const N=U(F),mt=M(F),massEq=sum(mt.map(x=>5n*x),N,-2n),T=S.map(s=>sum(C(s),M(s),-1n)),cache=new Map();
function row(k,s){let key=k+','+s;if(cache.has(key))return cache.get(key);let a;if(k===0)a=sum(C(s).map(x=>2n*x),U(s),-2n);else if(k===1)a=sum(C(s).map(x=>2n*x),M(s),-2n);else if(k===2)a=sum(N,U(s),-2n);else throw Error('row');cache.set(key,a);return a}
const cuts=JSON.parse(s.match(/def cutDict : Array Nat := #(\[[^\n]+\])/)[1]),pre=JSON.parse(s.match(/def preorder : List Int := (\[[^\n]+\])/)[1]),packed=[...s.split('def packedRows : List String := [')[1].split('\n]')[0].matchAll(/"([A-Za-z0-9+/]+)"/g)].map(x=>x[1]),abc='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
const paths=new Map();let at=0;function walk(a){let x=pre[at++];if(x===undefined)throw Error('tree');if(x<0){if(paths.has(-x-1))throw Error('repeat');paths.set(-x-1,a);return}if(x<=0||x>=F)throw Error('split');walk([...a,x]);walk([...a,F^x])}walk([]);if(at!==pre.length||paths.size!==49||packed.length!==49)throw Error('coverage');
const leaves=packed.map((code,i)=>{let v=[];for(let j=0;j<code.length;j+=2)v.push(64*abc.indexOf(code[j])+abc.indexOf(code[j+1]));let [d,B,...rest]=v,zz=rest.slice(0,4),rows=[];for(let j=4;j<rest.length;j+=2)rows.push([rest[j]%3,cuts[Math.floor(rest[j]/3)],rest[j+1]]);return {i,d:BigInt(d),B:BigInt(B),zz,rows}});
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b){let r=a%b;a=b;b=r}return a}
function normalize(a){let g=0n;for(const x of a)if(x)g=gcd(g,x);if(g>1n)a=a.map(x=>x/g);const v=a.find(x=>x!==0n);if(v!==undefined&&v<0n)a=a.map(x=>-x);return a}
function reduce(a,basis){a=[...a];for(const [p,b] of basis){if(a[p]===0n)continue;const v=a[p],w=b[p],g=gcd(v,w);a=normalize(a.map((x,i)=>(w/g)*x-(v/g)*b[i]))}return a}
function basisRows(rows){const b=[];for(const r of rows){let a=reduce(r,b),p=a.findIndex(x=>x!==0n);if(p<0)continue;a=normalize(a);let j=b.findIndex(x=>x[0]>p);if(j<0)b.push([p,a]);else b.splice(j,0,[p,a])}return b}
const dmap=new Map(data.map(x=>[x[0],x])),survive=[];let strict=0,coef=0,dualchecks=0,duals=0,empty=0;
const common=[];for(const a of ms){if(pc(a)===1)common.push(sum(unit(a-1).map(x=>15n*x),N,-2n));if(pc(a)===2)common.push(sum(unit(a-1).map(x=>15n*x),N,-1n));if(pc(a)<=2)common.push(unit(14+a))}common.push(sum(U(mask(a=>pc(a)>=3)).map(x=>15n*x),N,-1n));
for(let j=0;j<edge.length;j++){let [a,b]=edge[j];if(pc(a)>pc(b))[a,b]=[b,a];let good=(a&b)===a&&[[1,2],[2,3],[2,4],[3,4]].some(([x,y])=>pc(a)===x&&pc(b)===y);if(!good)common.push(unit(30+j))}
const structural=[];for(let i=0;i<4;i++){const a=1<<i,t=15-a;structural.push(sum(C(mask(x=>x===a)).map(x=>5n*x),N,-1n));const cut=mask(x=>x===t||x===15);structural.push(sum(C(cut),M(cut),-1n))}
for(const leaf of leaves){const {i,d,B,zz,rows}=leaf,path=paths.get(i);if(!(d>0n&&5n*B>=4n*d))throw Error('coefficient');const admiss=s=>s>0&&s<F&&[...known,...path].some(x=>(s&x)===s);
let sigma=sum(mt.map(x=>2n*d*x),N,-B),eq=[...T,...rows.map(([k,s])=>row(k,s)),massEq];for(const [k,s,w] of rows){if(w<=0||!admiss(s))throw Error('inadmissible orig '+i);sigma=sum(sigma,row(k,s),-BigInt(w))}for(let t=0;t<4;t++)sigma=sum(sigma,T[t],2n*BigInt(zz[t]));if(sigma.some(x=>x<0n))throw Error('negative sigma');coef+=n;
if(5n*B>4n*d){strict++;continue}const live=sigma.map(x=>x===0n),rec=dmap.get(i);if(!rec)throw Error('missing dual');const base=rec[1]==='empty'?N.map(x=>-x):sum(unit(0).map(x=>15n*x),N,-2n),force=[...eq,...live.flatMap((x,k)=>x?[]:[unit(k)])];
for(let k=2;k<rec.length;k++){const target=k===2?base:base.map(x=>-x),[D,A,E]=rec[k];let rem=target.map(x=>BigInt(D)*x);if(BigInt(D)<=0n)throw Error('dual D');for(const [kind,s,w] of A){if(!admiss(s)||w<=0)throw Error('dual admiss');rem=sum(rem,row(kind,s),-BigInt(w));if(rec[1]==='divisible')force.push(row(kind,s))}for(const [j,w] of E)rem=sum(rem,eq[j],-BigInt(w));for(let j=0;j<n;j++)if(live[j]){if(rem[j]<0n)throw Error('dual coeff');dualchecks++;if(rec[1]==='divisible'&&rem[j]>0n)force.push(unit(j))}duals++}
if(rec[1]==='empty'){empty++;continue}
const basis=basisRows(force),targets=[...common,...structural];for(let i=0;i<4;i++){let p=[0,1,2,3].filter(j=>j!==i).concat(i),perm=a=>p.reduce((s,j,k)=>s+((a>>k&1)?1<<j:0),0),cc=[[1,2,3,5,6,7],[1,3,4,5,6,7],[1,8,9,10,12]].map(cs=>mask(a=>cs.map(perm).includes(a)));let tr=15-(1<<i),v=z();for(const cut of cc)v=sum(v,C(cut),5n);v=sum(v,unit(14+tr),10n);v=sum(v,N,-7n);targets.push(v);for(let j=0;j<3;j++){let v=sum(U(cc[j]).map(x=>15n*x),N,-7n);if(j<2)v=sum(v,unit(tr-1),-15n);targets.push(v)}}
for(let j=0;j<targets.length;j++)if(reduce(targets[j],basis).some(x=>x!==0n))throw Error('target '+j+' leaf '+i);
survive.push({leaf:i,rank:basis.length,targets:targets.length})}
if(strict!==36||empty!==9||coef!==6615||duals!==17||dualchecks!==938||survive.map(x=>x.leaf).join(',')!=='41,44,46,48'||survive.some(x=>x.targets!==116))throw Error('coverage');
console.log(JSON.stringify({leaves:leaves.length,strict,coef,duals,dualchecks,empty,common:common.length,structural:structural.length,survive}));

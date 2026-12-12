// Reconstruct exactly the previous 186 long narrow Mahonian functions.
// node conditional_twin_seeds67.js > /tmp/seed67.txt
// Recover coordinates modulo 1009; check their integer equality on every S4/S5 word.
const fs0=require('fs'),path=require('path');
const names=["shell_positive14.txt","BoundaryRotation32_small.txt","BoundaryOneSided32.txt","ExtremeShellAgent7.txt","Rank27Agent55.txt","EndpointGap55.txt"];
const fs=Object.fromEntries(names.map(n=>[n,fs0.readFileSync(path.join(__dirname,n),'utf8')]));
const lines=n=>fs[n].split("\n").filter(l=>l.trim()&&!l.startsWith("#"));
const piv=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30];
const perm=a=>a.length===0?[[]]:a.flatMap((x,i)=>perm(a.filter((_,j)=>i!==j)).map(p=>[x,...p]));
const range=n=>Array.from({length:n},(_,i)=>i);
const perms=Array.from({length:6},(_,n)=>perm(range(n)));
function typ(a,b,c){return a<b&&b<c?0:a<c&&c<b?1:b<a&&a<c?2:c<a&&a<b?3:b<c&&c<a?4:5}
function mak(w){let z=0;for(let i=0;i<w.length-1;i++)if(w[i]>w[i+1])z+=1+w.slice(0,i).filter(x=>x<w[i+1]).length+w.slice(i+2).filter(x=>x<w[i]).length;return z}
function raw(w){let n=w.length,f=Array(50).fill(0),add=(o,i,j,k)=>f[o+typ(w[i],w[j],w[k])]++;add(0,0,1,2);add(6,n-3,n-2,n-1);for(let i=1;i<n-3;i++)add(12,i,i+1,i+2);for(let i=1;i<n-1;i++)add(18,0,i,n-1);for(let i=2;i<n;i++){add(24,0,1,i);add(30,0,i-1,i)}for(let i=0;i<n-2;i++){add(36,i,n-2,n-1);add(42,i,i+1,n-1)}f[48+ +(w[0]>w[n-1])]=1;return f}
const W=[...perms[4],...perms[5]],A=W.map(w=>piv.map(i=>raw(w)[i])),M=W.map(mak);
const p=1009,mod=x=>(x%p+p)%p;function inv(a){let x=1,b=mod(a),n=p-2;while(n){if(n&1)x=mod(x*b);b=mod(b*b);n>>=1}return x}
const B=new Map(),rows=[];for(let i=0;i<A.length;i++){let z=A[i].map(mod);for(let j=0;j<34;j++){if(!z[j])continue;if(B.has(j)){let c=z[j],v=B.get(j);z=z.map((a,k)=>mod(a-c*v[k]))}else{let c=inv(z[j]);B.set(j,z.map(a=>mod(c*a)));rows.push(i);break}}}
if(rows.length!==34)throw Error("rank");
const K=rows.map((i,j)=>[...A[i],...range(34).map(k=>+(j===k))].map(mod));
for(let j=0;j<34;j++){let i=K.findIndex((z,k)=>k>=j&&z[j]);if(i<0)throw Error("singular");[K[i],K[j]]=[K[j],K[i]];let c=inv(K[j][j]);K[j]=K[j].map(x=>mod(x*c));for(let k=0;k<34;k++)if(k!==j){let c=K[k][j];K[k]=K[k].map((x,i)=>mod(x-c*K[j][i]))}}
const I=K.map(z=>z.slice(34)),dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0),S=new Map();
function add(label,x){if(x.length!==34||x.some(t=>!Number.isInteger(t)))throw Error("bad row "+label);let k=x.join(",");if(!S.has(k))S.set(k,{label,x})}
function from(label,scores){let y=rows.map(i=>scores[i]-M[i]),x=I.map(z=>{let v=mod(dot(z,y));return v>p/2?v-p:v});if(A.some((a,i)=>dot(a,x)+M[i]!==scores[i]))throw Error("not narrow "+label);add(label,x)}
function rev(label,x){from(label,W.map(w=>w.length*(w.length-1)/2-mak([...w].reverse())-dot(piv.map(i=>raw([...w].reverse())[i]),x)))}
function standard(w){return w.map(x=>w.filter(y=>y<x).length)}
function patCount(w,pat,flags){let n=w.length,k=pat.length,c=0;for(let mask=1;mask<(1<<n);mask++){let ix=range(n).filter(i=>mask>>i&1);if(ix.length!==k)continue;if((flags>>(k-1)&1)&&ix[0]!==0)continue;if((flags>>k&1)&&ix[k-1]!==n-1)continue;if(ix.slice(1).some((j,i)=>(flags>>i&1)&&j!==ix[i]+1))continue;if(standard(ix.map(i=>w[i])).every((v,i)=>v===pat[i]))c++}return c}
function parse(s){let [co,p]=s.split(":");let a=+p.startsWith("^"),b=+p.endsWith("$"),pat=Array.from(p.matchAll(/[1-4]/g),x=>+x[0]-1),k=pat.length,f=a<<(k-1)|b<<k,j=-1,prev=false;for(let x of p){if(/[1-4]/.test(x)){if(prev)f|=1<<j;j++;prev=true}else prev=false}return [+co,pat,f]}
function index(s){let [i,c]=s.split(":").map(Number),k=i>=116?4:i>=20?3:i>=4?2:1,off=[0,0,4,20,116][k],z=i-off;return [c,perms[k][z>>(k+1)],z&((1<<(k+1))-1)]}
function patScores(terms){return W.map(w=>terms.reduce((s,[c,p,f])=>s+c*patCount(w,p,f),0))}
add("MAK",Array(34).fill(0));lines("shell_positive14.txt").forEach((l,i)=>from("shell"+(i+1),patScores(l.split("|")[2].trim().split(/\s+/).map(parse))));if(S.size!==53)throw Error("shell "+S.size);
function cond(w,b,side,s,l,h,rev){let n=w.length;if(rev)w=[...w].reverse();let v=w.slice(0,-1),x=w[n-1],m=n-1,a=side?v[m-1]:v[0],k=1+v.filter(y=>y<a).length,t=v.filter(y=>y<x).length,d=t<k?s*(m+1-k)+(l?k-1-t:t):(1-s)*k+(h?m-t:t-k),ans=mak(v)+d;if(b)ans+=(m-1)*+(v[0]<v[1])-v.slice(1).filter((y,i)=>v[i]>y).length;return rev?n*(n-1)/2-ans:ans}
for(let z=0;z<64;z++){let bits=range(6).map(i=>z>>(5-i)&1);from("cond"+bits.join(""),W.map(w=>cond(w,...bits)))}
const AS=[[0,0,0,0,-1,-1],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,1,0,-2,-1],[0,0,1,0,-1,-1],[0,0,0,0,-1,-1],[0,0,0,0,0,0],[0,1,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,-1,-1],[0,0,0,0,0,0],[0,1,1,0,-1,0],[0,0,0,0,1,1]];
const SS=[[0,-1,0,1,0,0],[0,-1,0,1,0,0],[0,-1,1,0,0,0],[0,-1,1,1,-1,0],[0,-1,1,1,-1,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,0,0,0],[0,0,0,1,-1,0],[0,0,0,2,-1,-1],[0,0,1,0,-1,0],[0,0,1,0,-1,0],[1,-1,1,-1,0,0]];
for(let i=0;i<13;i++){let h=Array(50).fill(0);for(let j=0;j<6;j++){h[24+j]=AS[i][j];h[30+j]=SS[i][j]-AS[i][j]}from("L"+(i+1),W.map((w,k)=>M[k]+dot(raw(w),h)));from("R"+(i+1),W.map((w,k)=>M[k]-dot(raw([...w].reverse()),h)))}
from("endpointmixed",W.map((w,i)=>M[i]-w.slice(1).filter((y,j)=>w[j]>y).length+(w.length-1)*+(w[0]<w[w.length-1])));if(S.size!==104)throw Error("seeds "+S.size);
lines("BoundaryRotation32_small.txt").forEach(l=>{let [label,terms]=l.split("|");from("rot:"+label.trim(),patScores(terms.trim().split(/\s+/).map(index)))});if(S.size!==140)throw Error("rot "+S.size);
lines("BoundaryOneSided32.txt").forEach((l,i)=>add("one:"+i,l.split("|")[0].trim().split(/\s+/).map(Number)));if(S.size!==156)throw Error("one "+S.size);
lines("ExtremeShellAgent7.txt").forEach(l=>{let [a,b]=l.split("|");add(b.trim(),a.trim().split(/\s+/).slice(1).map(Number))});if(S.size!==158)throw Error("A7 "+S.size);
lines("Rank27Agent55.txt").filter(l=>l.includes("new55:")).forEach(l=>{let [a,b]=l.split("|"),lab=a.trim().split(/\s+/).slice(2).join(" "),x=Array.from(b.trim(),c=>parseInt(c,36)-9);add(lab,x);rev(lab+"rev",x)});if(S.size!==162)throw Error("A55cut "+S.size);
lines("EndpointGap55.txt").forEach(l=>{let a=l.split("|")[0].trim().split(/\s+/).map(Number);add("gap:"+a[0],a.slice(6))});if(S.size!==186)throw Error("gap "+S.size);
let vs=Array.from(S.values()),xs=vs.flatMap(x=>x.x),mn=Math.min(...xs),mx=Math.max(...xs);if(mn<-12||mx>23)throw Error("encoding");
process.stdout.write(vs.map(({label,x})=>label+"|"+x.map(t=>(t+12).toString(36)).join("")).join("\n")+"\n");

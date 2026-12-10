"use strict";
// Independent integer Bareiss certificate replay. Node.js, no dependencies.
function check(v,m){if(!v)throw Error(m)}

function parse(bytes){let pos=0;function u(){let v=0n,k=0n;while(true){check(pos<bytes.length,"EOF varint");let x=bytes[pos++];v|=BigInt(x&127)<<k;if(x<128)return v;k+=7n;check(k<2048n,"varint too long")}}function s(){let v=u();return v&1n?-(v+1n)/2n:v/2n}function small(v){let x=Number(v);check(Number.isSafeInteger(x),"not small");return x}function arr(signed=false,delta=false){let n=small(u()),v=0n,r=[];for(let i=0;i<n;i++){let x=signed?s():u();if(delta){v+=x;x=v}r.push(delta?small(x):x)}return r}
let count=small(u()),rows=[];for(let i=0;i<count;i++){let n=small(u()),r=small(u()),e=small(u()),raw=small(u());check(raw===0||raw===1,"raw flag");let L,lam,ui,vi,uv,vv,cols,B;if(raw){lam=arr(true);ui=arr(false,true);uv=arr(true);vi=arr(false,true);vv=arr(true);L=arr(true);B=s()}else{L=arr(true);ui=arr(false,true);vi=arr(false,true);cols=arr(false,true);B=s()}rows.push({n,r,e,raw,L,lam,ui,vi,uv,vv,cols,B})}check(pos===bytes.length,"trailing bytes");return rows}

function C(n,k){if(k<0||k>n||n<0)return 0;let a=1;for(let i=1;i<=k;i++)a=a*(n-i+1)/i;return a}

function shadow(a,k){let b=0;for(let j=k;j>=1&&a;j--){let x=j;while(C(x+1,j)<=a)x++;a-=C(x,j);b+=C(x,j+1)}return b}

function model(n,r,e){let t=n-r,H=t*r-20+e,W=20-e-t;check(e>=0&&e<=Math.min(C(t,2),20-t,20-r),"e range");
let X=[],Y=[];for(let j=1;j<=Math.min(t,r);j++)for(let h=0;h+j<=r;h++)X.push([j,h]);for(let l=1;l<=r;l++)for(let d=0;d<=Math.min(t-1,r-l+e);d++)Y.push([l,d]);
let B=[],b=[],E=[],d=[];function row(x,y){return X.map(([j,h])=>BigInt(x?x(j,h):0)).concat(Y.map(([l,u])=>BigInt(y?y(l,u):0)))}function add(a,z,eq=false){(eq?E:B).push(a);(eq?d:b).push(BigInt(z))}
let lo=[1,t,C(t,2)-e],hi=lo.slice();
for(let j=3;j<=r;j++){hi[j]=Math.min(C(t,j),shadow(hi[j-1],j-1));let k=j-1,p=hi[j-2],q=lo[j-1],z=p?Math.max(0,Math.ceil((k*k*q*q-t*p*q)/((k*k-1)*p))):0;lo[j]=Math.max(C(t,j)-e*C(t-2,j-2),z)}
for(let j=1;j<=Math.min(t,r);j++){let z=row(k=>k===j?1:0);if(lo[j]===hi[j])add(z,lo[j],true);else{add(z,hi[j]);add(z.map(x=>-x),-lo[j])}let h=row((k,h)=>k===j?h:0);if(j===1)add(h,H,true);else{add(h,Math.floor(H*C(t-1,j-1)/j));add(row((k,h)=>k===j?r-j-h:0),W*C(t-1,j-1))}}
for(let j=1;j<Math.min(t,r);j++)for(let h=0;h<r-j;h++)add(row((k,u)=>u<h?0:k===j+1?j+1:k===j?-(t-j):0),0);
for(let l=1;l<=r;l++){add(row(null,k=>k===l?1:0),C(r,l),true);add(row((k,h)=>k===1?-C(h,l):0,(k,u)=>k===l?u:0),0,true);
for(let j=2;j<=Math.min(t,r);j++){add(row((k,h)=>k===j?C(h,l):0,(k,u)=>k===l?-C(u,j):0),0,e===0);if(e)add(row((k,h)=>k===j?-C(h,l):0,(k,u)=>k===l?Math.max(0,C(u,j)-e*C(u-2,j-2)):0),0)}}
for(let l=1;l<r;l++)for(let d0=0;d0<t;d0++)add(row(null,(k,u)=>u<d0?0:k===l+1?l+1:k===l?-(r-l):0),0);
let A=[];for(let k=3;k<=r;k++)A.push(row((j,h)=>C(h,k-j)));let ub=X.map(([j])=>BigInt(C(t,j))).concat(Y.map(([l])=>BigInt(C(r,l))));return {B,b,E,d,A,ub}}

function solve(M,b){const n=b.length;check(n>0&&M.length===n&&M.every(r=>r.length===n),"square");let a=M.map((r,i)=>r.concat(b[i])),prev=1n;for(let k=0;k<n-1;k++){let p=k;while(p<n&&a[p][k]===0n)p++;check(p<n,"singular");[a[p],a[k]]=[a[k],a[p]];let v=a[k][k];for(let i=k+1;i<n;i++){let w=a[i][k];for(let j=k+1;j<=n;j++){let q=v*a[i][j]-w*a[k][j];check(q%prev===0n,"Bareiss inexact");a[i][j]=q/prev}a[i][k]=0n}prev=v}let den=a[n-1][n-1];check(den!==0n,"singular last");if(den<0n)den=-den;let z=Array(n).fill(0n);for(let i=n-1;i>=0;i--){let v=den*a[i][n];for(let j=i+1;j<n;j++)v-=a[i][j]*z[j];check(v%a[i][i]===0n,"inexact backsolve");z[i]=v/a[i][i]}for(let i=0;i<n;i++)check(M[i].reduce((s,v,j)=>s+v*z[j],0n)===den*b[i],"residual");return {den,z}}

function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a}

function floor(a,b){check(b>0n,"floor denominator");return a>=0n?a/b:-((-a+b-1n)/b)}

function dot(a,b){check(a.length===b.length,"dot lengths");return a.reduce((s,x,i)=>s+x*b[i],0n)}

function validate(v,m){let {n,r,e,raw,L,ui,vi,cols,B}=v;let {A,ub}=m;check(L.length===r-2,"dimension");check(new Set(ui).size===ui.length&&new Set(vi).size===vi.length,"duplicate multipliers");check(ui.every(i=>i>=0&&i<m.B.length)&&vi.every(i=>i>=0&&i<m.E.length),"row index");let rows=ui.map(i=>m.B[i]).concat(vi.map(i=>m.E[i])),lam=v.lam,u=v.uv,w=v.vv;
if(!raw){check(cols.length===rows.length&&new Set(cols).size===cols.length&&cols.every(i=>i>=0&&i<ub.length),"column index");let M=cols.map(j=>rows.map(x=>x[j])),rhs=cols.map(j=>dot(L,A.map(x=>x[j]))),sol=solve(M,rhs);lam=L.map(x=>x*sol.den);u=sol.z.slice(0,ui.length);w=sol.z.slice(ui.length)}
check(lam.length===L.length&&u.length===ui.length&&w.length===vi.length&&u.every(x=>x>=0n),"multiplier sign/length");let g=lam.reduce(gcd,0n);check(g>0n&&lam.every((x,k)=>x===g*L[k]),"primitive scaling");
let multipliers=u.concat(w),rhs=ui.map(i=>m.b[i]).concat(vi.map(i=>m.d[i]));let value=dot(multipliers,rhs)+dot(lam,L.map((_,k)=>BigInt(C(r,k+3))));
for(let j=0;j<ub.length;j++){let deficit=dot(lam,A.map(a=>a[j]))-dot(multipliers,rows.map(a=>a[j]));if(deficit>0n)value+=deficit*ub[j]}
check(floor(value,g)===B,"cut bound "+[n,r,e,L,B,floor(value,g)].join(","));check(L.every(x=>x>=-1000000000n&&x<=1000000000n)&&B>-(1n<<60n)&&B<(1n<<60n),"cut range");return [n,r,e,...L.map(String),String(B)].join(" ")}

function replay(bytes){let data=parse(bytes),cache=new Map(),cuts=[],counts={};check(data.length===284,"count");for(let v of data){let k=[v.n,v.r,v.e].join("-");if(!cache.has(k))cache.set(k,model(v.n,v.r,v.e));cuts.push(validate(v,cache.get(k)));let h=[v.n,v.r].join("-");counts[h]=(counts[h]||0)+1}return {cuts,counts}}
const fs=require('fs'), zlib=require('zlib');
if(process.argv.length!==4)throw Error('usage: node edge20-dual-independent106.js part-a.b64 part-b.b64');
const bytes=zlib.inflateSync(Buffer.from(process.argv.slice(2).map(p=>fs.readFileSync(p,'utf8').trim()).join(''),'base64'));
const out=replay(bytes);console.error(JSON.stringify(out.counts));process.stdout.write(out.cuts.join('\n')+'\n');

// Agent13: complete sole rank-four-C terminal, F2^4 x F5^4.
// Run with Node; exact modular integers, no packages or external files.
"use strict";
const assert=(p,s)=>{if(!p)throw Error(s)},mod=x=>(x%5+5)%5;
const IV=[0,1,3,2,4],PW=[1,5,25,125];
const V=Array.from({length:625},(_,n)=>PW.map(p=>Math.floor(n/p)%5));
const enc=a=>a.reduce((s,x,j)=>s+mod(x)*PW[j],0);
const add=(a,b)=>enc(V[a].map((x,j)=>x+V[b][j])),mul=(a,k)=>enc(V[a].map(x=>k*x));
const Y=[1,1,5,5,25,25,46,46,125,26,550,45],CUB=[];
for(let i=0;i<4;i++)for(let j=i;j<4;j++)for(let k=j;k<4;k++)CUB.push([i,j,k]);
const MASK=Array.from({length:4096},(_,m)=>m).filter(m=>{let b=0;for(let i=0;i<12;i++)if(m>>i&1)b^=i+4;return !b});
assert(MASK.length===256,"binary masks");
function insert(B,r,n){for(let i=0;i<n;i++)if(r[i]){if(!B[i]){const c=IV[r[i]];for(let j=i;j<=n;j++)r[j]=r[j]*c%5;B[i]=r;return true}const c=r[i];for(let j=i;j<=n;j++)r[j]=mod(r[j]-c*B[i][j])}return r[n]===0}
// No rank restriction is imposed on the cubic or on any replacement tuple.
function moments(y,space=false){const B=Array(24);
 for(const mask of MASK){const z=[0,0,0,0];for(let i=0;i<12;i++)for(let j=0;j<4;j++)z[j]=mod(z[j]+3*(1-2*(mask>>i&1))*V[y[i]][j]);
 const row=CUB.map(([i,j,k])=>z[i]*z[j]*z[k]%5).concat(z,mask===0?1:mask===4095?4:0);if(!insert(B,row,24))return null}
 if(!space)return true;
 const free=Array.from({length:24},(_,j)=>j).filter(j=>!B[j]);
 function solve(f,hom){const x=Array(24).fill(0);if(f>=0)x[f]=1;for(let i=23;i>=0;i--)if(B[i]){let b=hom?0:B[i][24];for(let j=i+1;j<24;j++)b-=B[i][j]*x[j];x[i]=mod(b)}return x}
 return {p:solve(-1,false),bs:free.map(j=>solve(j,true)),free}
}
const Q=moments(Y,true);assert(Q&&Q.free.length===1,"affine dimension");
const dot=(a,b)=>a.reduce((s,x,j)=>(s+x*b[j])%5,0);
const diag=[1,5,25,46,26,45].map(y=>{const d=CUB.map(([i,j,k])=>V[y][i]*V[y][j]*V[y][k]%5).concat([0,0,0,0]);return[dot(d,Q.p),...Q.bs.map(b=>dot(d,b))]});
assert(JSON.stringify(diag)===JSON.stringify([[0,0],[0,0],[1,0],[1,0],[4,0],[3,0]]),"diagonals");
const domains=[];
for(let g=8;g<12;g++){const D=[];for(let x=0;x<625;x++){const y=Y.slice();y[g]=x;if(moments(y))D.push(x)}domains.push(D)}
assert(JSON.stringify(domains)===JSON.stringify([[26,125,142,146,366,461,556],[26],[45,149,373,472,550,567,571],[45]]),"rank-free domains");
const A=domains[0],B=domains[2],edges=new Set();
for(const a of A)for(const b of B){const y=Y.slice();y[8]=a;y[10]=b;if(moments(y))edges.add(a+","+b)}
assert(edges.size===26,"edges");
const rect=[];
for(let m=1;m<(1<<A.length);m++){if(!(m>>A.indexOf(125)&1))continue;const U=A.filter((_,i)=>m>>i&1),W=B.filter(b=>U.every(a=>edges.has(a+","+b)));if(!W.includes(550))continue;const closed=A.filter(a=>W.every(b=>edges.has(a+","+b)));if(closed.length===U.length)rect.push([U,W])}
assert(JSON.stringify(rect)===JSON.stringify([[[26,125],[45,149,373,472,550,567,571]],[[26,125,146],[45,550,571]],[[26,125,556],[45,149,550]],[[26,125,142,146,366,461,556],[45,550]]]),"maximal rectangles");
function vb(vs){const B=Array(4);for(const v of vs)assert(insert(B,v.map(mod).concat(0),4),"span");return B}
function contains(B,v){const x=v.map(mod);for(let i=0;i<4;i++)if(x[i]){if(!B[i])return false;const c=x[i];for(let j=i;j<4;j++)x[j]=mod(x[j]-c*B[i][j])}return true}
const S=[0,0,0,0];for(const y of Y)for(let j=0;j<4;j++)S[j]=mod(S[j]-V[y][j]);
const CONST=[1,5,25,46,26,45],profiles=[],pstats=[];
// a,a' masses <=2 by a same-row triple containing the duplicate twice.
// b,b',26,45 masses <=1 by the displayed nonzero diagonal.
// At m>=4 a value multiplicity>=5 kills its full-position good profile.
// Thus support sizes 2,3,7 give mass caps 3,5,13; no smoothing is used.
for(let ri=0;ri<4;ri++){const[U,W]=rect[ri],K=vb([...U.map(x=>V[x].map((t,j)=>mod(t-V[125][j]))),...W.map(x=>V[x].map((t,j)=>mod(t-V[550][j])))]);
 const mu=U.length===2?3:U.length===3?5:13,mv=W.length===2?3:W.length===3?5:13;
 let tested=0,passed=0;
 for(let a=0;a<=2;a++)for(let ap=0;ap<=2;ap++)for(let b=0;b<=1;b++)for(let bp=0;bp<=1;bp++)for(let r=0;r<=1;r++)for(let s=0;s<=1;s++)for(let u=0;u<=mu;u++){
 const v=13-a-ap-b-bp-r-s-u;if(v<0||v>mv)continue;tested++;
 const n=[a,ap,b,bp,r,s,u,v],z=S.slice();
 for(let i=0;i<6;i++)for(let j=0;j<4;j++)z[j]=mod(z[j]-2*n[i]*V[CONST[i]][j]);
 for(let j=0;j<4;j++)z[j]=mod(z[j]-2*u*V[125][j]-2*v*V[550][j]);
 if(contains(K,z)){passed++;profiles.push({ri,n})}}
 pstats.push([tested,passed])}
assert(JSON.stringify(pstats)===JSON.stringify([[576,42],[296,18],[296,18],[576,36]]),"mass profiles");
const cache=new Map();
function lists(D,m,y){const key=D+":"+m;if(cache.has(key))return cache.get(key);
 const out=[],c=Array(D.length).fill(0),j0=D.indexOf(y),cap=m>=4?4:2*m+1;
 function rec(j,left,sum){if(left<0||left>cap*(D.length-j))return;if(j===D.length){if(!left)out.push({c:c.slice(),sum:enc(sum)});return}
 for(let k=j===j0?1:0;k<=Math.min(cap,left);k++){c[j]=k;rec(j+1,left-k,sum.map((x,h)=>mod(x+k*V[D[j]][h])))}}
 rec(0,2*m+1,[0,0,0,0]);cache.set(key,out);return out}
const estats=rect.map(()=>[0,0]),pairlists=new Map();
for(const{ri,n}of profiles){const[D,E]=rect[ri],left=lists(D,n[6],125),right=lists(E,n[7],550),index=new Map();
 for(const z of right){if(!index.has(z.sum))index.set(z.sum,[]);index.get(z.sum).push(z)}
 const fixed=[0,0,0,0];for(let i=0;i<6;i++)for(let j=0;j<4;j++)fixed[j]=mod(fixed[j]+(2*n[i]+(i<4?2:1))*V[CONST[i]][j]);
 estats[ri][0]+=left.length*right.length;
 for(const x of left){const wanted=enc(fixed.map((v,j)=>mod(-v-V[x.sum][j])));
 for(const z of index.get(wanted)||[]){estats[ri][1]++;const pairs=[];
 for(let i=0;i<6;i++)for(let k=0;k<n[i];k++)pairs.push(mul(CONST[i],2));
 // This is one actual, deterministic within-fiber matching, not a relaxation.
 for(const[F,c0,y]of[[D,x.c,125],[E,z.c,550]]){const c=c0.slice();c[F.indexOf(y)]--;assert(c.every(k=>k>=0),"singleton");const pos=[];for(let i=0;i<F.length;i++)for(let k=0;k<c[i];k++)pos.push(F[i]);assert(pos.length%2===0,"even");for(let i=0;i<pos.length;i+=2)pairs.push(add(pos[i],pos[i+1]))}
 assert(pairs.length===13,"pairs");let total=0;for(const a of pairs)total=add(total,a);assert(total===enc(S),"total");
 pairs.sort((a,b)=>a-b);const key=pairs.join(",");if(!pairlists.has(key))pairlists.set(key,pairs)}}}
assert(JSON.stringify(estats)===JSON.stringify([[1005966,40595],[1599,80],[1599,62],[722421,28632]]),"endpoint coverage");
assert(pairlists.size===9162,"distinct matching products");
// For alpha=(4,4,4,4), P_(alpha-beta)=beta!*[z^beta]Q_3.
const targets=[];
for(let i=0;i<20;i++){const beta=[0,0,0,0];for(const j of CUB[i])beta[j]++;let f=1;for(const b of beta)for(let k=2;k<=b;k++)f=f*k%5;if(Q.bs.every(v=>v[i]===0))targets.push([624-beta.reduce((s,x,j)=>s+x*PW[j],0),Q.p[i]*f%5])}
assert(targets.length===19,"fixed top coefficients");
const mons=Array.from({length:17},()=>[]),next=V.map((a,i)=>a.map((x,j)=>x<4?i+PW[j]:-1));
for(let i=0;i<625;i++)mons[V[i].reduce((a,b)=>a+b,0)].push(i);
let zero=0,rejected=0;const witnesses=[];
for(const pairs of pairlists.values()){let p=new Uint8Array(625);p[0]=1;let d=0;
 for(const a of pairs){const q=new Uint8Array(625);for(const i of mons[d])if(p[i])for(let j=0;j<4;j++)if(V[a][j]&&next[i][j]>=0)q[next[i][j]]=(q[next[i][j]]+p[i]*V[a][j])%5;p=q;d++}
 if(!mons[13].some(i=>p[i]))zero++;
 const bad=targets.find(([i,t])=>p[i]!==t);assert(bad!==undefined,"unexcluded matching");rejected++;witnesses.push([bad[0],p[bad[0]],bad[1]])}
assert(rejected===9162&&zero===202,"terminal counts");
console.log(JSON.stringify({domainSizes:domains.map(d=>d.length),edges:edges.size,rectangles:rect.length,profileStats:pstats,endpointStats:estats,matchingProducts:pairlists.size,zeroProducts:zero,topContradictions:rejected,survivors:0}));

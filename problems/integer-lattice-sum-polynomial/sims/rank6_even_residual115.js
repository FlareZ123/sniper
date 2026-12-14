#!/usr/bin/env node
"use strict";
/*
All-even positive rank-six, signed-total-eight minimum.
Agent115, 14 December 2026.
The rank-five mod-eight normal forms and high-bit syndromes are Agent83's
complete residue method; this checker applies the NEW even-pair transform T
to residual total six. It does not merely repeat the old scalar objective.
*/
function xp(a,t){if(t&1)a=((a&0x55555555)<<1)|((a&0xaaaaaaaa)>>>1);if(t&2)a=((a&0x33333333)<<2)|((a&0xcccccccc)>>>2);if(t&4)a=((a&0x0f0f0f0f)<<4)|((a&0xf0f0f0f0)>>>4);if(t&8)a=((a&0x00ff00ff)<<8)|((a&0xff00ff00)>>>8);if(t&16)a=(a<<16)|(a>>>16);return a>>>0}
function xs(a,b){if(!a||!b)return 0;if(a===0xffffffff||b===0xffffffff)return 0xffffffff;let z=0;while(a&&((z>>>0)!==0xffffffff)){const i=31-Math.clz32(a&-a);a=(a&(a-1))>>>0;z|=xp(b,i);}return z>>>0}
function sx(c){const dp=Array(c.length+1).fill(0);dp[0]=1;let n=0;for(const t of c){for(let k=n;k>=0;k--)dp[k+1]=(dp[k+1]|xp(dp[k],t))>>>0;n++;}return dp}
function trans(p){const a=Math.min(0,p.a),d=Math.max(2,p.a+p.c.length+1),c=Array(d-a+1).fill(0);c[-a]++;c[2-a]++;for(let j=0;j<p.c.length;j++){const v=p.a+j,n=p.c[j];if((v%2)===0){c[v-a]+=n;c[v+2-a]+=n;}else c[v+1-a]+=2*n;}let b=a;while(c[0]===0){c.shift();b++;}while(c[c.length-1]===0)c.pop();return{a:b,c}}
function balance(cnt,S){const L=cnt.length,M=cnt.reduce((s,x)=>s+x,0),mod=(x,y)=>(x%y+y)%y;let a=Math.floor(S/M)-L+1,B=cnt.reduce((s,c,i)=>s+c*(a+mod(i-a,L)),0);while(B+L*cnt[mod(a,L)]<S){B+=L*cnt[mod(a,L)];a++;}let k=(S-B)/L; if(!Number.isInteger(k)||k<0||k>cnt[mod(a,L)])throw Error("balance");const c=Array.from({length:L},(_,j)=>cnt[mod(a+j,L)]).concat([k]);c[0]-=k;while(c[0]===0){c.shift();a++;}while(c[c.length-1]===0)c.pop();return{a,c}}
function choose(n,k){if(k<0||k>n)return 0n;let v=1n;for(let j=1;j<=k;j++)v=v*BigInt(n-j+1)/BigInt(j);return v;}
function transform(w,v){let a=Math.min(w.a,v.a),d=Math.max(w.a+w.c.length,v.a+v.c.length)-a-1,c=Array(d+1).fill(0n);for(const [p,sgn]of[[w,1n],[v,-1n]])for(let i=0;i<p.c.length;i++)c[p.a+i-a]+=sgn*BigInt(p.c[i]);return c.map((_,k)=>c.slice(0,k+1).reduce((s,z,j)=>s+z*choose(d-j,k-j),0n));}
function assert(c,m){if(!c)throw Error(m)}
const patterns=new Map();let normalForms=0,feasibleSplits=0;
function process(mons,parity){
 const C=[[],[],[],[]];let target=0,odd=0;
 for(let t=1;t<32;t++){
  let q=parity*(t&1);for(const m of mons)if((t&m)===m)q+=2;q&=7;
  C[q&3].push(t);if(q>=4){target^=t;odd^=1;}
 }
 const n=C.map(x=>x.length),dp=C.map(sx);
 const left=Array.from({length:n[0]+1},(_,a)=>Array.from({length:n[1]+1},(_,b)=>xs(dp[0][a],dp[1][b])));
 const right=Array.from({length:n[2]+1},(_,c)=>Array.from({length:n[3]+1},(_,d)=>xp(xs(dp[2][c],dp[3][d]),target)));
 for(let a=0;a<=n[0];a++)for(let b=0;b<=n[1];b++)for(let c=0;c<=n[2];c++)for(let d=0;d<=n[3];d++){
  if(((a+b+c+d)&1)!==odd||!(left[a][b]&right[c][d]))continue;
  const k=[a,b,c,d],cnt=n.map((x,i)=>x-k[i]).concat(k);
  patterns.set(cnt.join(","),cnt);feasibleSplits++;
 }
 normalForms++;
}
for(let h=0;h<=2;h++)for(let l=0;l<32;l++){
 const m=[];for(let i=0;i<h;i++)m.push(3<<(2*i));
 for(let i=0;i<5;i++)if((l>>i)&1)m.push(1<<i);
 process(m,0);
}
for(let h=0;h<=2;h++)for(let l=0;l<32;l++)for(let cross=0;cross<16;cross++){
 const m=[];for(let i=0;i<h;i++)m.push(3<<(2*i+1));
 for(let i=0;i<5;i++)if((l>>i)&1)m.push(1<<i);
 for(let i=0;i<4;i++)if((cross>>i)&1)m.push(1|(2<<i));
 process(m,1);
}
assert(normalForms===1632&&feasibleSplits===1916132&&patterns.size===15882,"complete residue counts");
const target={a:0,c:[1,0,12,0,38,0,12,0,1]},spectra=new Set();
let strictDominance=0,equalitySpectra=0;
for(const cnt of patterns.values()){
 const p=balance(cnt,96),T=trans(p),certificate=transform(T,target);
 spectra.add(JSON.stringify(T));
 assert(certificate.every(x=>x>=0n),"uncertified transformed spectrum "+JSON.stringify({p,T}));
 if(certificate.every(x=>x===0n)){equalitySpectra++;assert(JSON.stringify(T)===JSON.stringify(target),"zero certificate");}
 else strictDominance++;
}
assert(strictDominance===15881&&equalitySpectra===1&&spectra.size===3511,"comparison totals");
function parity(n){let out=0;while(n){out^=n&1;n>>>=1;}return out}
const labels=[1,2,4,7,8,16,32,56],hist=Array(9).fill(0);
for(let t=0;t<64;t++)hist[labels.reduce((s,g)=>s+parity(t&g),0)]++;
assert(JSON.stringify(hist)===JSON.stringify(target.c),"literal two-four-circuit witness");
function mul(a,b){const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
const Q=[1n,0n,7n,18n,15n,12n,9n,2n,0n],D=target.c.map((x,i)=>BigInt(x)-Q[i]);
const F=mul([0n,0n,1n],mul([1n,-4n,6n,-4n,1n],[5n,2n,1n]));
assert(JSON.stringify(D.map(String))===JSON.stringify(F.map(String)),"E4 squared minus Q factor");
console.log(JSON.stringify({normalForms,feasibleSplits,residuePatterns:patterns.size,transformedSpectra:spectra.size,strictDominance,equalitySpectra,literalConstruction:"PASS",strictNonnegativeComparison:"PASS",status:"PASS"}));


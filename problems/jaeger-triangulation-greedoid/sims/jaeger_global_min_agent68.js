"use strict";
function exact(){
const assert=(x,s)=>{if(!x)throw Error(s)};
const pc=x=>{let k=0;for(;x;x&=x-1)k++;return k};
const bits=x=>{const a=[];for(let i=0;x;i++,x>>=1)if(x&1)a.push(i);return a};
const cmp=(a,b)=>{for(let i=0;i<a.length;i++){if(a[i]!=b[i])return a[i]-b[i]}return 0};
function* perms(a){if(!a.length){yield [];return}for(let i=0;i<a.length;i++)for(const p of perms(a.slice(0,i).concat(a.slice(i+1))))yield [a[i],...p]}
function* comb(m,k,start=0,b=0){if(!k){yield b;return}for(let i=start;i<=m-k;i++)yield* comb(m,k-1,i+1,b|(1<<i))}
function trees(n,E){let T=[],m=E.length;for(const b of comb(m,m-n+1)){const p=Array.from({length:n},(_,i)=>i),f=x=>{while(p[x]!=x)x=p[x];return x};let ok=true;for(let i=0;i<m;i++)if(!(b>>i&1)){let [u,v]=E[i];u=f(u);v=f(v);if(u==v){ok=false;break}p[u]=v}if(ok)T.push(b)}return T.sort((a,b)=>a-b)}
function* orientations(n,E,T){const adj=Array.from({length:n},()=>[]);for(let i=0;i<E.length;i++)if(!(T>>i&1)){let[u,v]=E[i];adj[u].push(v);adj[v].push(u)}let order=[[0,-1]];for(let i=0;i<order.length;i++){let[u,p]=order[i];for(let v of adj[u])if(v!=p)order.push([v,u])}assert(order.length==n,"tree");for(let s=0;s<(1<<(n-1));s++){let h=Array(n).fill(0);for(let i=1;i<n;i++){let[u,p]=order[i];h[u]=h[p]+((s>>(i-1)&1)?1:-1)}if(E.every(([u,v])=>Math.abs(h[u]-h[v])==1))yield E.reduce((b,[u,v],i)=>b|((h[u]>h[v])<<i),0)}}
function incompatible(n,E,o,B,C){const p=Array.from({length:n},(_,i)=>i),f=x=>{while(p[x]!=x)x=p[x];return x};for(let i=0;i<E.length;i++)if(!((B|C)>>i&1)){let[u,v]=E[i];p[f(u)]=f(v)}let a=Array(n).fill(0);for(let i of bits(B^C)){let[u,v]=E[i];u=f(u);v=f(v);if((o^B)>>i&1)[u,v]=[v,u];a[u]|=1<<v}for(let j=0;j<n;j++)for(let i=0;i<n;i++)if(a[i]>>j&1)a[i]|=a[j];return a.some((x,i)=>x>>i&1)}
function impossible(B,m){
const k=pc(B[0]),U=Array.from({length:k+1},()=>[]),live=new Uint8Array(1<<m);for(const b of B)for(let x=b;;x=(x-1)&b){if(!live[x]){live[x]=1;U[pc(x)].push(x)}if(!x)break}
for(;;){let changed=false;
for(let r=k-1;r>=0;r--){U[r]=U[r].filter(x=>{let ex=0;for(let i=0;i<m;i++)if(!(x>>i&1)&&live[x|(1<<i)])ex|=1<<i;if(B.every(y=>y&ex))return true;live[x]=0;changed=true;return false});if(!U[r].length)return true}
for(let r=1;r<=k;r++){U[r]=U[r].filter(x=>{for(let z=x;z;z&=z-1)if(live[x^(z&-z)])return true;live[x]=0;changed=true;return false});if(r==k&&U[r].length!=B.length||!U[r].length)return true}
if(!changed)return false
}}
function family(E,o,nxt,v0,e0,T){let m=E.length,B=[];for(let b of T){let v=v0,e=e0,seen=0,ok=true;for(let k=0;k<2*m;k++){let[u,w]=E[e],z=1<<e;if(b&z){if(!(seen&z)&&v!=((o&z)?w:u)){ok=false;break}seen|=z}else v=u^w^v;e=nxt[v][e]}if(ok){assert(v==v0&&e==e0&&seen==b,"tour");B.push(b)}}return B}
function scan(n,E,T){
const m=E.length,A=Array.from({length:n},()=>[]),lookup=Array.from({length:n},()=>Array(n).fill(-1));
E.forEach(([u,v],i)=>{A[u].push(i);A[v].push(i);lookup[u][v]=lookup[v][u]=i});
const R=A.map(a=>[...perms(a.slice(1))].map(p=>[a[0],...p])),keys=R.map(r=>new Map(r.map((a,i)=>[a.join(","),i]))),auts=[];
for(const p of perms(Array.from({length:n},(_,i)=>i))){let e=E.map(([u,v])=>lookup[p[u]][p[v]]);if(e.some(x=>x<0))continue;let rm=R.map((r,v)=>r.map(a=>{let b=a.map(i=>e[i]),j=b.indexOf(Math.min(...b));return keys[p[v]].get(b.slice(j).concat(b.slice(0,j)).join(","))})),inv=Array(n);p.forEach((v,i)=>inv[v]=i);assert(rm.every(r=>r.every(x=>x!==undefined)),"rotation transport");auts.push({p,e,rm,inv})}
function image(o,a){return E.reduce((b,[u,v],i)=>b|((((o>>i)&1)^Number(a.p[u]!=E[a.e[i]][0]))<<a.e[i]),0)}
let stats=[0,0,0],distinct=0,bad=0,orbits=0,ri=Array(n).fill(0),nxt=A.map(()=>new Int16Array(m));
for(const o of orientations(n,E,T[0])){
let G=[],rep=true;for(let a of auts){let q=image(o,a);if(q<o){rep=false;break}if(q==o)G.push(a)}if(!rep)continue;orbits++;const cache=new Map();
for(let v=0;v<n;v++)for(let e of A[v]){
let H=[],minimum=true;for(let a of G){let q=cmp([a.p[v],a.e[e]],[v,e]);if(q<0){minimum=false;break}if(!q)H.push(a)}if(!minimum)continue;
function rec(i){if(i<n){for(let j=0;j<R[i].length;j++){ri[i]=j;let r=R[i][j];for(let k=0;k<r.length;k++)nxt[i][r[k]]=r[(k+1)%r.length];rec(i+1)}return}
for(let a of H){for(let j=0;j<n;j++){let w=a.inv[j],q=a.rm[w][ri[w]]-ri[j];if(q<0)return;if(q>0)break}}
let B=family(E,o,nxt,v,e,T),key=B.join(",");assert(B.length,"family");let verdict=cache.get(key);if(verdict===undefined){distinct++;let fail=B.some((b,i)=>B.slice(0,i).some(c=>incompatible(n,E,o,b,c)));if(!fail)verdict=2;else{bad++;assert(impossible(B,m),"surviving nontriangulation");verdict=0}cache.set(key,verdict)}stats[verdict]++
}rec(0)
}}
return {stats,distinct,bad,orbits}
}
function* graphs(n,m){for(let a=2;a<=Math.floor(n/2);a++){let b=n-a;if(m>a*b)continue;for(let x of comb(a*b,m)){let E=bits(x).map(i=>[Math.floor(i/b),a+i%b]),rows=Array(a).fill(0),cols=Array(b).fill(0);for(let[u,v]of E){rows[u]|=1<<(v-a);cols[v-a]|=1<<u}if([rows,cols].some(r=>r.some((v,i)=>pc(v)<2||i&&r[i-1]>v)))continue;let T=trees(n,E);if(T.length)yield [E,T]}}}
const E=[[0,3],[0,4],[0,5],[0,6],[1,3],[1,4],[1,5],[1,7],[2,6],[2,7]],o=368,R=[[0,1,2,3],[4,7,5,6],[8,9],[0,4],[1,5],[2,6],[3,8],[7,9]],h=[0,2,2,1,1,1,1,3];
assert(E.every(([u,v],i)=>h[v]-h[u]==((o>>i&1)?-1:1)),"height");
const T=trees(8,E),nxt=R.map(a=>Object.fromEntries(a.map((e,i)=>[e,a[(i+1)%a.length]]))),B=family(E,o,nxt,3,4,T);
assert(T.length==56&&B.join(",")=="7,22,37,52,67,82,97,112,133,146,176,193","witness family");
let F=new Set([0,...B,...[1,2,5,6].map(i=>1<<i)]);for(let a of [1,5])for(let d of [2,6])F.add((1<<a)|(1<<d));for(let a of [1,5])F.add((1<<a)|16);for(let d of [2,6])F.add((1<<d)|1);
assert([...F].every(x=>!x||bits(x).some(i=>F.has(x^(1<<i)))),"accessibility");
assert([...F].every(x=>[...F].every(y=>pc(x)<=pc(y)||bits(x&~y).some(i=>F.has(y|(1<<i))))),"augmentation");
assert(incompatible(8,E,o,133,146),"nonface");
console.log("PASS explicit eight-vertex rank-three reverse witness; 56 trees, 12 bases, 26 feasible sets");
for(let m=8;m<=12;m++){let g=0,stats=[0,0,0],distinct=0,bad=0,orbits=0;for(let[E,T] of graphs(7,m)){let r=scan(7,E,T);g++;for(let j=0;j<3;j++)stats[j]+=r.stats[j];distinct+=r.distinct;bad+=r.bad;orbits+=r.orbits}console.log(JSON.stringify({n:7,m,g,stats,distinct,bad,orbits}))}
}
exact();

// Exact rank-two minimum-circuit tree classification diagnostic.
// Run: node sims/rank2_circuit_trees_agent10.js
"use strict";
const P=101, inf=P;
const mod=x=>((x%P)+P)%P;
const inv=x=>{let a=mod(x),n=P-2,z=1;while(n){if(n&1)z=z*a%P;a=a*a%P;n>>=1;}return z;};
const vec=x=>x===inf?[0,1]:[1,x];
const det=(x,y)=>{const a=vec(x),b=vec(y);return mod(a[0]*b[1]-a[1]*b[0]);};
function tensor(w){let z=[1];for(const x of w){const [a,b]=vec(x);z=z.flatMap(t=>[t*a%P,t*b%P]);}return z;}
function rank(cols){const b=[];for(const col of cols){const c=col.slice();for(const [k,v] of b){const f=c[k];if(f)for(let j=k;j<c.length;j++)c[j]=mod(c[j]-f*v[j]);}const k=c.findIndex(x=>x);if(k>=0){const f=inv(c[k]);for(let j=k;j<c.length;j++)c[j]=c[j]*f%P;b.push([k,c]);}}return b.length;}
function circuit(W){const C=W.map(tensor),n=C.length;if(rank(C)!==n-1)return false;for(let i=0;i<n;i++)if(rank(C.filter((_,j)=>i!==j))!==n-1)return false;return true;}
function matching(A,B){const f=new Map(),g=new Map();for(let i=0;i<A.length;i++){if(f.has(A[i])&&f.get(A[i])!==B[i]||g.has(B[i])&&g.get(B[i])!==A[i])return false;f.set(A[i],B[i]);g.set(B[i],A[i]);}const a=[...f.keys()],b=a.map(x=>f.get(x));if(a.length<3)return false;for(let i=3;i<a.length;i++){const u=det(a[i],a[1])*det(a[2],a[0])%P,v=det(a[i],a[0])*det(a[2],a[1])%P;const s=det(b[i],b[1])*det(b[2],b[0])%P,t=det(b[i],b[0])*det(b[2],b[1])%P;if(mod(u*t-v*s))return false;}return true;}
function cross(A,B){let count=0;for(const a of new Set(A))for(const b of new Set(B))if(A.every((x,i)=>x===a||B[i]===b))count++;return count===1;}
function treeCriterion(W){const n=W.length,d=W[0].length;if(n!==d+2||new Set(W.map(x=>x.join(','))).size!==n)return false;const A=Array.from({length:d},(_,j)=>W.map(w=>w[j]));if(A.some(a=>new Set(a).size<3))return false;const parent=Array.from({length:d},(_,i)=>i),find=i=>parent[i]===i?i:(parent[i]=find(parent[i]));const M=Array.from({length:d},()=>Array(d).fill(false));for(let i=0;i<d;i++)for(let j=i+1;j<d;j++){M[i][j]=matching(A[i],A[j]);if(M[i][j])parent[find(i)]=find(j);else if(!cross(A[i],A[j]))return false;}
const groups=new Map();for(let i=0;i<d;i++){const k=find(i);if(!groups.has(k))groups.set(k,[]);groups.get(k).push(i);}for(let i=0;i<d;i++)for(let j=i+1;j<d;j++)if((find(i)===find(j))!==M[i][j])return false;
const root=(1<<n)-1,blocks=[],groupBlocks=[];for(const G of groups.values()){const a=A[G[0]],v=[...new Set(a)];if(v.length!==G.length+2)return false;const B=[];for(const x of v){if(x===a[0])continue;let mask=0;for(let i=0;i<n;i++)if(a[i]===x)mask|=1<<i;B.push(mask);blocks.push(mask);}groupBlocks.push(B);}
if(new Set(blocks).size!==blocks.length)return false;
for(let i=0;i<blocks.length;i++)for(let j=i+1;j<blocks.length;j++){let a=blocks[i],b=blocks[j],c=a&b;if(c&&c!==a&&c!==b)return false;}
const bitcount=x=>{let n=0;for(;x;x&=x-1)n++;return n;};
const pars=new Map(),all=[root,...blocks];for(const a of blocks){let best=root;for(const b of all)if(a!==b&&(a&b)===a&&bitcount(b)<bitcount(best))best=b;pars.set(a,best);}
const internal=new Set();for(const B of groupBlocks){const p=pars.get(B[0]);if(B.some(a=>pars.get(a)!==p)||internal.has(p))return false;internal.add(p);}
for(const b of all){let R=b;for(const a of blocks)if(pars.get(a)===b)R&=~a;if(b===root){if(R!==1)return false;}else if(internal.has(b)){if(R)return false;}else if(bitcount(R)!==1)return false;}
return true;}
let seed=19893545;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
function allWords(d,q){if(!d)return [[]];return allWords(d-1,q).flatMap(w=>Array.from({length:q},(_,x)=>[...w,x]));}
function *comb(n,k,start=0,p=[]){if(!k){yield p;return;}for(let i=start;i<=n-k;i++)yield*comb(n,k-1,i+1,[...p,i]);}
let checks=0,positive=0,exhaustive=0,constructed=0,perturbed=0;const exactCounts=[];
function check(W,expect=null){const a=circuit(W),b=treeCriterion(W);if(a!==b||expect!==null&&a!==expect)throw Error(JSON.stringify({W,a,b,expect}));checks++;positive+=+a;}
for(const [d,q] of [[2,3],[2,4],[2,5],[3,3]]){const U=allWords(d,q),before=positive;for(const I of comb(U.length,d+2)){const W=I.map(i=>U[i]);if(Array.from({length:d},(_,j)=>new Set(W.map(w=>w[j])).size).some(s=>s<2))continue;check(W);exhaustive++;}exactCounts.push({d,q,n:positive-before});}
function mobius(x){let a,b,c,d;do{a=rnd(P);b=rnd(P);c=rnd(P);d=rnd(P);}while(!mod(a*d-b*c));const [u,v]=vec(x);const s=mod(a*u+b*v),t=mod(c*u+d*v);return s?mod(t*inv(s)):inf;}
function randomMobius(){let a,b,c,d;do{a=rnd(P);b=rnd(P);c=rnd(P);d=rnd(P);}while(!mod(a*d-b*c));return x=>{const [u,v]=vec(x);const s=mod(a*u+b*v),t=mod(c*u+d*v);return s?mod(t*inv(s)):inf;};}
function tree(d){const sizes=[];let left=d;while(left){const k=1+rnd(left);sizes.push(k);left-=k;}const r=sizes.length,n=d+2,adj=Array.from({length:r+n},()=>[]);const edge=(a,b)=>{adj[a].push(b);adj[b].push(a);};for(let i=1;i<r;i++){const avail=Array.from({length:i},(_,j)=>j).filter(j=>adj[j].length<sizes[j]+2);edge(i,avail[rnd(avail.length)]);}let leaf=r;for(let i=0;i<r;i++)while(adj[i].length<sizes[i]+2)edge(i,leaf++);if(leaf!==r+n)throw Error("tree leaf count");const W=Array.from({length:n},()=>[]);function path(a,target,par=-1){if(a===target)return true;for(const b of adj[a])if(b!==par&&path(b,target,a))return true;return false;}for(let i=0;i<r;i++){const maps=Array.from({length:sizes[i]},()=>randomMobius());const labels=[];while(labels.length<adj[i].length){let x=rnd(P+1);if(!labels.includes(x))labels.push(x);}for(let j=0;j<n;j++){const k=adj[i].findIndex(b=>path(b,r+j,i));for(const f of maps)W[j].push(f(labels[k]));}}return W;}
for(let d=1;d<=8;d++)for(let t=0;t<200;t++){let W=tree(d);check(W,true);constructed++;if(d>1){let V=W.map(w=>w.slice()),i=rnd(V.length),j=rnd(d);V[i][j]=rnd(P+1);if(new Set(V.map(x=>x.join(','))).size===V.length&&Array.from({length:d},(_,j)=>new Set(V.map(w=>w[j])).size).every(s=>s>=2)){check(V);perturbed++;}}}
for(let d=3;d<=6;d++)for(let t=0;t<2500;t++){let W=[];while(W.length<d+2){const w=Array.from({length:d},()=>rnd(5));if(!W.some(v=>v.every((x,j)=>x===w[j])))W.push(w);}if(Array.from({length:d},(_,j)=>new Set(W.map(w=>w[j])).size).some(s=>s<2))continue;check(W);}
// Deliberately test general MDS tree gluing with distinct axis ranks.
function power(x,m){let a=1;return Array.from({length:m},()=>{const v=a;a=a*x%P;return v;});}
function higherTensor(w,m){let z=[1];for(let j=0;j<m.length;j++)z=z.flatMap(t=>power(w[j],m[j]).map(x=>x*t%P));return z;}
let higher=0;
for(let d=2;d<=5;d++)for(let t=0;t<60;t++){const m=Array.from({length:d},()=>2+rnd(3)),n=2+m.reduce((a,x)=>a+x-1,0);const W=[];for(let i=0;i<d;i++){const left=i===0?0:1,right=i===d-1?0:1;for(let v=left;v<m[i]+1-right;v++)W.push(Array.from({length:d},(_,j)=>j===i?v:j<i?m[j]:0));}if(W.length!==n)throw Error("higher size");const C=W.map(w=>higherTensor(w,m));if(rank(C)!==n-1||C.some((_,i)=>rank(C.filter((__,j)=>i!==j))!==n-1))throw Error("higher axis path");higher++;}
console.log(JSON.stringify({checks,positive,exhaustive,constructed,perturbed,higher,seed,P},null,2));

function fact(n){let z=1n;for(let i=2;i<=n;i++)z*=BigInt(i);return z;}
function *parts(d,i=0,G=[]){if(i===d){yield G.map(b=>b.slice());return;}for(let j=0;j<G.length;j++){G[j].push(i);yield*parts(d,i+1,G);G[j].pop();}G.push([i]);yield*parts(d,i+1,G);G.pop();}
function *injections(a,k,p=[]){if(!k){yield p;return;}for(const x of a)if(!p.includes(x))yield*injections(a,k-1,[...p,x]);}
function nodeWeight(B,L){const p=B.length+2;if(L[B[0]].length<p)return 0n;let sum=0n;for(const a of injections(L[B[0]],p)){let z=1n;for(const j of B.slice(1)){let n=0n;for(const b of injections(L[j],p))if(matching(a,b))n++;z*=n;}sum+=z;}return sum;}
function countTrees(L){let d=L.length,n=d+2,total=0n;for(const G of parts(d)){let z=fact(d+G.length);for(const B of G){z*=nodeWeight(B,L);}let den=fact(n);for(const B of G)den*=fact(B.length+1); // sum may use rational terms; for individual class partitions the quotient is integral by leaf relabeling.
if(z%den)throw Error("nonintegral tree count");total+=z/den;}return total;}
for(const x of exactCounts){const L=Array.from({length:x.d},()=>Array.from({length:x.q},(_,i)=>i));const c=countTrees(L);if(c!==BigInt(x.n))throw Error(JSON.stringify({...x,predicted:String(c)}));}
console.log(JSON.stringify({exactCounts,treeFormulaChecks:exactCounts.length},null,2));

"use strict";
function main(){
const pop=x=>{let k=0;while(x){x&=x-1;k++}return k};
const bits=x=>{const a=[];for(let i=0;x;i++,x>>=1)if(x&1)a.push(i);return a};
const assert=(v,s)=>{if(!v)throw Error(s)};
function* comb(m,k,start=0,mask=0){if(!k){yield mask;return}for(let j=start;j<=m-k;j++)yield* comb(m,k-1,j+1,mask|(1<<j))}
function treeMasks(n,E){
const m=E.length,all=(1<<m)-1,out=[];
for(const b of comb(m,m-n+1)){
const p=Array.from({length:n},(_,i)=>i),find=x=>{while(p[x]!==x)x=p[x];return x};
let ok=true;
for(const i of bits(all^b)){let [u,v]=E[i];u=find(u);v=find(v);if(u===v){ok=false;break}p[u]=v}
if(ok)out.push(b);
}return out
}
function* orientations(n,E,T){
const A=Array.from({length:n},()=>[]),all=(1<<E.length)-1;
for(const i of bits(all^T)){const [u,v]=E[i];A[u].push(v);A[v].push(u)}
const ord=[[0,-1]];for(let k=0;k<ord.length;k++){const [u,p]=ord[k];for(const v of A[u])if(v!==p)ord.push([v,u])}
assert(ord.length===n,"spanning tree");
for(let s=0;s<(1<<(n-1));s++){
const h=Array(n).fill(0);for(let i=1;i<n;i++){const [u,p]=ord[i];h[u]=h[p]+((s>>(i-1)&1)?1:-1)}
if(E.every(([u,v])=>Math.abs(h[u]-h[v])===1))yield E.map(([u,v])=>h[u]<h[v]?[u,v]:[v,u]);
}}
function* perms(A){if(!A.length){yield [];return}for(let i=0;i<A.length;i++)for(const p of perms(A.slice(0,i).concat(A.slice(i+1))))yield [A[i],...p]}
function* ribbons(n,E){
const A=Array.from({length:n},()=>[]);E.forEach(([u,v],i)=>{A[u].push(i);A[v].push(i)});
function* rec(i,R){if(i===n){yield R;return}for(const p of perms(A[i].slice(1)))yield* rec(i+1,R.concat([[A[i][0],...p]]))}
yield* rec(0,[])
}
function jaeger(E,R,start,T){
const nxt=R.map(a=>Object.fromEntries(a.map((j,i)=>[j,a[(i+1)%a.length]]))),out=[];
for(const B of T){let [v,j]=start,seen=0,ok=true;
for(let k=0;k<2*E.length;k++){
const [u,w]=E[j],b=1<<j;
if(B&b){if(!(seen&b)&&v!==u){ok=false;break}seen|=b}else v=u^w^v;
j=nxt[v][j]
}
if(ok){assert(v===start[0]&&j===start[1]&&seen===B,"tour");out.push(B)}
}return out
}
function compatible(n,E,B,C){
const p=Array.from({length:n},(_,i)=>i),find=x=>{while(p[x]!==x)x=p[x];return x};
for(let i=0;i<E.length;i++)if(!((B|C)>>i&1)){const [u,v]=E[i];p[find(u)]=find(v)}
const A=Array.from({length:n},()=>[]);
for(const i of bits(B^C)){let [u,v]=E[i];u=find(u);v=find(v);if(B>>i&1)[u,v]=[v,u];A[u].push(v)}
const state=Array(n).fill(0);
function dfs(u){if(state[u]===1)return false;if(state[u]===2)return true;state[u]=1;if(!A[u].every(dfs))return false;state[u]=2;return true}
return A.every((_,i)=>dfs(i))
}
function greedoid(B,m){
const rank=pop(B[0]),bases=new Set(B);
if(rank<=1)return true;
if(rank===2){
let active=B.reduce((x,y)=>x|y,0),good=0;
for(const v of bits(active)){const b=1<<v;if(B.every(x=>(x&b)||bits(x).some(w=>bases.has(b|(1<<w)))))good|=b}
return B.every(x=>x&good)
}
const U=new Set([0,...B]),L=new Set();
for(const b of B)for(let x=b;x;x=(x-1)&b)if(!U.has(x))L.add(x);
const V=[...L].sort((a,b)=>a-b),D=new Map(V.map((x,i)=>[x,1n<<BigInt(i)]));
const clauses=new Map();
function add(neg,pos){
if(neg.some(x=>!U.has(x)&&!D.has(x))||pos.some(x=>U.has(x)))return;
const a=pos.reduce((z,x)=>z|(D.get(x)||0n),0n),b=neg.reduce((z,x)=>z|(D.get(x)||0n),0n);
if(!(a&b))clauses.set(`${a},${b}`,[a,b])
}
const states=[...U,...V];
for(const x of states){
if(x)add([x],bits(x).map(i=>x^(1<<i)));
for(const y of states)if(pop(x)>pop(y))add([x,y],bits(x&~y).map(i=>y|(1<<i)))
}
const C=[...clauses.values()];
function solve(t,f){
while(true){const t0=t,f0=f;let chosen=null;
for(let [a,b] of C){if((a&t)||(b&f))continue;a&=~f;b&=~t;const q=a|b;if(!q)return null;
if(!(q&(q-1n))){t|=a;f|=b}
if(chosen===null)chosen=[a,b]
}
if(t&f)return null;if(t!==t0||f!==f0)continue;
if(chosen===null)return t;
const [a,b]=chosen,q=a|b,x=q&-q;
let z=a&x?solve(t|x,f):solve(t,f|x);if(z!==null)return z;
return a&x?solve(t,f|x):solve(t|x,f)
}}
const result=solve(0n,0n);
if(result===null)return false;
const F=new Set([...U,...V.filter(x=>D.get(x)&result)]);
assert([...F].every(x=>!x||bits(x).some(i=>F.has(x^(1<<i)))),"accessibility");
assert([...F].every(x=>[...F].every(y=>pop(x)<=pop(y)||bits(x&~y).some(i=>F.has(y|(1<<i))))),"augmentation");
return true;
}
function scan(n,E){
const T=treeMasks(n,E);if(!T.length)return null;
const counts=[0,0,0,0],cache=new Map();
for(const A of orientations(n,E,T[0])){
const bad=new Map(T.map(b=>[b,new Set()]));
for(let i=0;i<T.length;i++)for(let j=i+1;j<T.length;j++)if(!compatible(n,A,T[i],T[j]))bad.get(T[i]).add(T[j]);
for(const R of ribbons(n,E))for(let v=0;v<n;v++)for(const j of R[v]){
const B=jaeger(A,R,[v,j],T);assert(B.length>0,"nonempty Jaeger set");
let tr=true;for(let i=0;i<B.length;i++)for(let j=i+1;j<B.length;j++)if(bad.get(B[i]).has(B[j]))tr=false;
const key=B.join(",");if(!cache.has(key))cache.set(key,greedoid(B,E.length));
const gr=cache.get(key);counts[2*Number(tr)+Number(gr)]++
}}
return counts
}
function* graphs(n,m){
for(let a=1;a<=Math.floor(n/2);a++){
const b=n-a;if(m>a*b)continue;
for(const mask of comb(a*b,m)){
const E=bits(mask).map(i=>[Math.floor(i/b),a+i%b]),deg=Array(n).fill(0),row=Array(a).fill(0),col=Array(b).fill(0);
for(const [u,v] of E){deg[u]++;deg[v]++;row[u]|=1<<(v-a);col[v-a]|=1<<u}
if(deg.some(d=>d<2)||row.some((v,i)=>i>0&&row[i-1]>v)||col.some((v,i)=>i>0&&col[i-1]>v))continue;
if(treeMasks(n,E).length)yield E;
}}}
const F=[[0,3],[0,4],[0,5],[1,3],[1,4],[1,5],[2,3],[2,4]],R=[[0,1,2],[3,4,5],[6,7],[6,3,0],[4,7,1],[2,5]];
const TF=treeMasks(6,F),BF=jaeger(F,R,[4,1],TF);
assert(TF.length===36&&BF.map(b=>bits(b).join("")).sort().join(",")==="023,027,034,247,347","forward family");
assert(BF.every((b,i)=>BF.slice(i+1).every(c=>compatible(6,F,b,c)))&&!greedoid(BF,8),"forward");
const Q=[[2,0],[1,2],[3,0],[1,3],[4,0],[5,4],[6,5],[7,6],[7,8],[8,1]],RQ=[[0,2,4],[1,3,9],[0,1],[2,3],[4,5],[5,6],[6,7],[7,8],[8,9]];
const TQ=treeMasks(9,Q),BQ=jaeger(Q,RQ,[8,9],TQ);
assert(TQ.length===28&&BQ.map(b=>bits(b).join("")).sort().join(",")==="02,03,08,12,13,18,29,39","reverse family");
assert(BQ.some((b,i)=>BQ.slice(i+1).some(c=>!compatible(9,Q,b,c)))&&greedoid(BQ,10),"reverse");
console.log("PASS both exact pinned witnesses");
for(let n=4;n<=8;n++){
let m0=n<=6?n:n+1,m1=n<=6?Math.floor(n*n/4):n+1;
for(let m=m0;m<=m1;m++){
const total=[0,0,0,0];let g=0;for(const E of graphs(n,m)){g++;const c=scan(n,E);c.forEach((v,i)=>total[i]+=v)}
if(!g)continue;
assert(total[1]===0,"unexpected smaller reverse witness");
if(n<6)assert(total[2]===0,"unexpected smaller forward witness");
console.log(JSON.stringify({n,m,graphs:g,neither:total[0],greedoidOnly:total[1],triangulationOnly:total[2],both:total[3]}));
}}
}
main();

// Dependency-free exact finite checks for Agent 24's independent review and fixed-color completion theorem.
// Run: node exact-induced-completion-agent24.js
const main = function main(){
function assert(x,msg){if(!x)throw Error(msg)}
function pairs(m,n,internal){const a=[];for(let i=0;i<m;i++)for(let j=internal?i+1:0;j<n;j++)a.push([i,j]);return a}
function ds(mask,es,m,n,internal){const a=Array(m).fill(0),b=internal?a:Array(n).fill(0);for(let z=0;z<es.length;z++)if((mask>>z)&1){const [i,j]=es[z];a[i]++;b[j]++}return [a,b]}
function project(mask,es,n,m,internal){let out=0,z=0;for(let k=0;k<es.length;k++){const [i,j]=es[k];if(i<n&&j<m){out|=((mask>>k)&1)<<z;z++}}return out}
function criterion(M,r,n,m,mask,internal){
const es=pairs(n,m,internal),[a,b]=ds(mask,es,n,m,internal),t=M-n,u=M-m;const A=a.map(d=>r-d),B=b.map(d=>r-d),sum=a=>a.reduce((x,y)=>x+y,0);
if(A.some(d=>d<0||d>u)||B.some(d=>d<0||d>t))return false;
const D=sum(A),E=sum(B),S=r*u-D,T=r*t-E;
if(S<0||T<0||S!==T)return false;
return internal?S%2===0&&S<=t*(t-1):S<=t*u;
}
let checked={internal:0,cross:0},hostCount={internal:0,cross:0};
for(const internal of [true,false]){
const typ=internal?"internal":"cross";const lim=internal?6:4;
for(let M=1;M<=lim;M++){
const es=pairs(M,M,internal),regs=Array.from({length:M+1},()=>[]);
for(let mask=0;mask<2**es.length;mask++){const [a,b]=ds(mask,es,M,M,internal),r=a[0];if(r>0&&a.every(d=>d===r)&&b.every(d=>d===r)){regs[r].push(mask);hostCount[typ]++}}
for(let r=1;r<=M;r++)for(let n=0;n<=M;n++)for(let m=0;m<=M;m++){
if(internal&&n!==m)continue;
const possible=new Set(regs[r].map(h=>project(h,es,n,m,internal))),sub=pairs(n,m,internal);
for(let f=0;f<2**sub.length;f++){const yes=criterion(M,r,n,m,f,internal);assert(yes===possible.has(f),JSON.stringify({typ,M,r,n,m,f,yes}));checked[typ]++}
}
}}
const X=[0,1],A=[2,3,4,5],B=[6,7,8,9,10],C=[11,12,13,14,15],col=[0,0,0,0,0,0,1,1,1,1,1,2,2,2,2,2],edges=[];
const add=(u,v)=>edges.push([u,v]);add(0,1);add(4,5);
for(const V of [B,C])for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)add(V[i],V[j]);
const P=[[2,4],[2,5],[3,4],[3,5],[4,5]];
for(let i=0;i<5;i++){for(let j=0;j<5;j++)if(i!==j)add(B[i],C[j]);for(const a of P[i]){add(a,B[i]);add(a,C[i])}}
const factorDegrees=Array(16).fill(0);for(const [u,v] of edges){factorDegrees[u]++;factorDegrees[v]++}
for(const x of X)for(let y=2;y<16;y++)add(x,y);
const counts=Array.from({length:16},()=>[0,0,0]);for(const [u,v] of edges){counts[u][col[v]]++;counts[v][col[u]]++}
assert(counts.every(c=>c[0]===c[1]&&c[1]===c[2]),"join not balanced");assert(factorDegrees.every(d=>d%3!==0),"factor degrees");
const prism=[[0,1],[1,2],[0,2],[3,4],[4,5],[3,5],[0,3],[1,4],[2,5]],cycles=[];
function walk(start,p){let v=p[p.length-1];for(const [a,b] of prism){const w=a===v?b:b===v?a:-1;if(w<0)continue;if(w===start&&p.length>=3)cycles.push([...p,start]);else if(!p.includes(w))walk(start,[...p,w])}}
for(let v=0;v<6;v++)walk(v,[v]);let tait=0,printed=0,lift=0;
for(let x=0;x<3**9;x++){let z=x;const lab=prism.map(()=>{const d=z%3;z=Math.floor(z/3);return d}),inc=Array.from({length:6},()=>new Set());
for(let j=0;j<9;j++){const [u,v]=prism[j];inc[u].add(lab[j]);inc[v].add(lab[j])}
if(!inc.every(s=>s.size===3))continue;tait++;
const sums=Array.from({length:6},()=>new Set());for(const C of cycles){let s=0;for(let j=0;j<C.length-1;j++){const u=C[j],v=C[j+1],k=prism.findIndex(([a,b])=>(a===u&&b===v)||(a===v&&b===u));s+=(j%2?-1:1)*lab[k]}sums[C[0]].add((s%3+3)%3)}
if(sums.every(s=>s.size<=1))printed++;
let good=false;for(let y=0;y<3**6;y++){let zz=y;const f=Array.from({length:6},()=>{const d=zz%3;zz=Math.floor(zz/3);return d});if(prism.every(([u,v],k)=>(f[u]+f[v])%3===lab[k])){good=true;break}}
if(good)lift++;
}
assert(tait>0&&printed===0&&lift>0,"prism");return {checked,hostCount,join:{factorDegrees,counts,edges:edges.length},prism:{tait,printed,lift}};
};
console.log(JSON.stringify(main(),null,2));

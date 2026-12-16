// Independent exact degree-sequence profile test and minimal edge-decomposition witnesses.
// Run node sharp-join-decomposition-review-agent24.js
const main=function main(){
function assert(x,m){if(!x)throw Error(m)}
const sum=a=>a.reduce((x,y)=>x+y,0);
function graphical(seq){let a=seq.slice();while(a.length){a.sort((x,y)=>y-x);let d=a.shift();if(d<0||d>a.length)return false;if(d===0)return a.every(x=>x===0);for(let i=0;i<d;i++)if(--a[i]<0)return false}return true}
function bipartite(a,b){if(sum(a)!==sum(b)||a.some(x=>x<0||x>b.length)||b.some(x=>x<0||x>a.length))return false;a=a.slice().sort((x,y)=>y-x);let s=0;for(let k=1;k<=a.length;k++){s+=a[k-1];if(s>b.reduce((z,x)=>z+Math.min(k,x),0))return false}return true}
function lists(n,L,H){if(n===0)return [[]];if(H<L)return [];let out=[];function go(a,min){if(a.length===n){out.push(a);return}for(let i=min;i<=H;i++)go([...a,i],i)}go([],L);return out}
function factor(a,b,c,d){let L=Math.max(c,d), A=lists(a,L,Math.min(a+c-1,b+d)),B=lists(b,L,Math.min(a+c,b+d-1));for(const p of A)for(const q of B){if(graphical(p.map(x=>x-c))&&graphical(q.map(x=>x-d))&&bipartite(p.map(x=>x-d),q.map(x=>x-c)))return true}return false}
let count=0, feasible=[];
for(let s=1;s<=5;s++)for(let a=0;a<=s;a++){let c=s-a;for(let b=0;b<=s;b++)for(let d=0;d<=s;d++){if(a===b||c===d||b+d<s||a+b===0||c+d===0)continue;count++;if(factor(a,b,c,d)&&factor(c,d,a,b))feasible.push([a,b,c,d])}}
const small=feasible.filter(([a,b,c,d])=>a+c<5),equal5=feasible.filter(([a,b,c,d])=>a+c===5&&b+d===5),equality=feasible.filter(([a,b,c,d])=>a+c===5&&b+d===6);
assert(small.length===0&&equal5.length===0,"two-color lower bound");assert(JSON.stringify(equality)==="[[0,2,5,4],[5,4,0,2]]","two-color equality");
function balanced(q,edges,cols){let c=Array.from({length:cols.length},()=>Array(q).fill(0));for(const [u,v] of edges){c[u][cols[v]]++;c[v][cols[u]]++}return c.every(a=>a.every(x=>x===a[0]))}
function divisibilitySubsets(q,edges,n){let hits=[];for(let m=1;m<2**edges.length;m++){let deg=Array(n).fill(0);for(let i=0;i<edges.length;i++)if((m>>i)&1){let [u,v]=edges[i];deg[u]++;deg[v]++}if(deg.every(x=>x%q===0))hits.push(m)}return hits}
const e2=[[0,1],[1,2],[2,0],[0,3],[3,4],[4,5],[5,6],[6,0]], c2=[0,1,1,0,1,1,0];assert(balanced(2,e2,c2),"figure-eight");let h2=divisibilitySubsets(2,e2,7);assert(JSON.stringify(h2)==="[7,248,255]","figure-eight subset list");
let e3=[],c3=[0,0,0,1,1,1,2,2,2,2];for(let i of [0,3]){for(let j of [1,2,4,5,8,9])e3.push([i,j])}e3.push([1,6],[4,6],[2,7],[5,7],[6,7],[8,9]);assert(balanced(3,e3,c3),"q3 decomposition graph");let h3=divisibilitySubsets(3,e3,10);assert(h3.length===1&&h3[0]===2**e3.length-1,"q3 edge indecomposable");return {testedProfiles:count,feasible:feasible.length,small,equal5,equality,figureEightMasks:h2,q3Masks:h3};
};
console.log(JSON.stringify(main(),null,2));

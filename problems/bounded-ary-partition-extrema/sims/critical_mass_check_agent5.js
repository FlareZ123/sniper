// Exact BigInt diagnostic. Node.js; analytic proofs are in ../im-results/critical-mass-and-measure-type-agent5.md.
// Prefix checks are diagnostics only, not proofs of eventual or global signs.
const result = (function main(){
const p=(xs)=>{const a=[];for(const [n,v] of xs)a[n]=(a[n]||0n)+BigInt(v);return Array.from(a,x=>x||0n)};
const mul=(a,b)=>{const c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)if(a[i])for(let j=0;j<b.length;j++)if(b[j])c[i+j]+=a[i]*b[j];return c};
const dil=(a,q)=>p(a.map((x,i)=>[i*q,x]));
const A=(L,w=1)=>p(Array.from({length:L},(_,i)=>[i*w,1]));
const eq=(x,y)=>{if(!x)throw Error(y)};
const divide=(a,L)=>{const b=[];for(let i=0;i<a.length;i++){let x=a[i];for(let j=1;j<L&&j<=i;j++)x-=b[i-j];b.push(x)}while(b.length>1&&!b.at(-1))b.pop();eq(mul(b,A(L)).join()==a.join(),"division");return b};
const prefix=(u,L,N)=>{const a=Array(N).fill(0n);a[0]=1n;for(let n=1;n<N;n++)for(let d=n%L;d<u.length&&d<=n;d+=L)a[n]+=u[d]*a[(n-d)/L];return a};
const states=(u,L)=>{const H=Math.floor((u.length-1)/(L-1)),start=Array(H+1).fill(0n);start[0]=1n;const ss=[start],ids=new Map([[start.join(),0]]),edges=[];for(let i=0;i<ss.length;i++){if(ss.length>10000)throw Error("orbit cap (inconclusive)");const v=mul(u,ss[i]);edges.push(Array.from({length:L},(_,d)=>{const r=Array.from({length:H+1},(_,j)=>v[L*j+d]||0n),key=r.join();if(!ids.has(key)){ids.set(key,ss.length);ss.push(r)}return ids.get(key)}))}return {ss,edges}};
const verdict=(u,L)=>{const {ss,edges}=states(u,L),neg=ss.map(s=>s[0]<0n),mark=edges.map(es=>es.slice(1).some(i=>neg[i]));let change=true;while(change){change=false;for(let i=0;i<ss.length;i++)if(!mark[i]&&edges[i].some(j=>mark[j])){mark[i]=true;change=true}}const color=ss.map(()=>0);function cycle(i){if(!mark[i]||color[i]===2)return false;if(color[i]===1)return true;color[i]=1;for(const j of edges[i])if(cycle(j))return true;color[i]=2;return false}return {states:ss.length,global:!neg.some(Boolean),eventual:!ss.some((_,i)=>cycle(i))}};
const out=[];
for(const [L,a,b] of [[2,3,5],[3,2,5],[4,3,11],[5,2,9]]){
const mask=mul(A(L,a),A(L,b)),u=divide(mask,L);
let q=1,Q=[1n];for(let k=1;k<=4;k++){Q=mul(Q,dil(u,q));q*=L;const m=Array(q).fill(0n);Q.forEach((v,i)=>m[i%q]+=v);eq(m.every(x=>x===1n),"critical masses")}
const v=verdict(u,L);eq(!v.global&&!v.eventual,"critical counterexample");out.push({kind:"critical all-positive masses / negative automaton",L,...v});
const v2=verdict(A(L),L);eq(v2.global&&v2.eventual,"critical positive automaton");out.push({kind:"critical positive automaton",L,...v2});
}
for(const h of [2,3]){
const L=6,e=L**h,u=p([[0,1],[L,1],[e,-1],[e+L,-1],[2*e,1],[2*e+L,1],[e-L+1,1],[e+1,1],[e+L+1,1]]);
const H=Math.floor((u.length-1)/(L-1)),b=prefix(u,L,10000);eq(b.every(x=>x>=0n),"old prefix");let t=-1;for(let n=0;n+H<b.length;n++)if(b[n]>0n&&b.slice(n+1,n+1+H).every(x=>x===0n)){t=n;break}eq(t>=0,"zero gap");const W=b.slice(0,t+1);
let q=1,Q=[1n];for(let k=1;k<=3;k++){Q=mul(Q,dil(u,q));q*=L;const test=mul(Q,dil(W,q));eq(test.every(x=>x>=0n),"common smoothing")}
const added=p([...u.map((v,i)=>[i,v]),...W.map((v,i)=>[u.length+L+i,v])]);eq(prefix(added,L,20000).every(x=>x>=0n),"additive prefix");out.push({kind:"smoothing and additive prefix",L,h,H,t,Wterms:W.filter(x=>x!==0n).length});
}
for(const [L,a,b,d] of [[2,2,3,7],[3,2,5,17],[4,2,7,29]]){
const M=a*b*d,N=3*M+2,coins=Array(N).fill(0n);coins[0]=1n;for(const w of [a,b,d])for(let i=w;i<N;i++)coins[i]+=coins[i-w];const h=coins.map((v,i)=>v-(coins[i-1]||0n));eq(h[1]===-1n,"negative initial");eq(h.slice(M).every((v,i)=>v===h[i]+1n),"period increment");
const mask=mul(mul(A(L,a),A(L,b)),A(L,d));eq(mask.every(v=>v===0n||v===1n),"binary mask");
const t=mask.length+1,extra=L===2?p([[0,1],[t,1],[2*t,1]]):p([[0,1],[t,1]]),dense=mul(mask,extra);eq(dense.every(v=>v===0n||v===1n),"binary dense");eq(dense[1]===0n,"negative first difference");const u=divide(dense,L),v=prefix(u,L,100000);eq(v[1]===-1n,"new negative initial");let last=-1;v.forEach((x,i)=>{if(x<=0n)last=i});eq(last<99999,"positive tail observed");out.push({kind:"dense explicit constructions, exact period identity and diagnostic prefix",L,M,t,lastNonpositiveWithin100000:last});
}
return out;
})();
console.log(JSON.stringify(result,null,2));

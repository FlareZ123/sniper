// Exact residual and global diagnostics at k=m+2; larger surplus is exploratory only.
function main(){
const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
const bits=x=>{let a=[];while(x){let z=x&-x;a.push(z);x-=z}return a};
const masks=(q,k,atleast=false)=>Array.from({length:1<<q},(_,i)=>i).filter(x=>atleast?pc(x)>=k:pc(x)===k);
const prod=a=>a.reduce((z,x)=>z*x,1);
const ff=(n,r)=>{if(n<r||n<0)return 0;let z=1;for(let i=0;i<r;i++)z*=n-i;return z};
function nestedCounts(bs){let a=[1];for(const b of bs){let z=a.concat(0);for(let l=0;l<a.length;l++)z[l+1]+=a[l]*Math.max(0,b-l);a=z}return a}
function vir(j,x,d){
 const b=d.map(z=>Math.min(x,z)).sort((a,b)=>a-b),b1=d.map(z=>Math.min(x-1,Math.max(0,z-1))).sort((a,b)=>a-b);
 const a=nestedCounts(b),a1=nestedCounts(b1);let V1=0,V23=0;
 for(let l=0;l<=j;l++){let u=x-2*j+l;if(u>=0)V23+=a[l]*ff(x-l,2*(j-l))*(u*u*u-u);if(u>=1)V1+=a1[l]*ff(x-1-l,2*(j-l))}
 return [V1,V23]
}
function dpPairs(pairs,split){let dp=new Map([[0,1]]);for(const [a,b] of pairs){let opts=new Map();for(const x of bits(a))for(const y of bits(b))if(!split||x!==y)opts.set(x|y,(opts.get(x|y)||0)+1);let nxt=new Map();for(const [u,w] of dp)for(const [v,z] of opts)if(!(u&v))nxt.set(u|v,(nxt.get(u|v)||0)+w*z);dp=nxt}return dp}
function counts(dp,X){let mono=0,non=0,t=X[0]&X[1]&X[2];for(const [u,w] of dp){let c=pc(t&~u);mono+=w*c;non+=w*(prod(X.map(v=>pc(v&~u)))-c)}return [mono,non]}
let residual=0,strong=0,tight=0,global=0,exploratory=0;
function profile(x,pairs){let d=pairs.map(([a,b])=>Math.min(x,pc(a|b)-x)).sort((a,b)=>a-b);return {d,V:vir(pairs.length,x,d),M:prod(d.map((z,i)=>Math.max(0,z-i)))}}
function check(x,pairs,X,dp=null,p=null,extra=false){
 const j=pairs.length,{d,V:[V1,V23],M}=p||profile(x,pairs),D=X.reduce((a,b)=>a+pc(b),0)-2*x-pc(X[0]&X[1]&X[2]),n=counts(dp||dpPairs(pairs,true),X)[1];
 if(n<D*V1+V23)throw Error(JSON.stringify({x,pairs,X,d,D,n,V1,V23}));
 if(extra){exploratory++;return}
 residual++;if(n===D*V1+V23)tight++;
 if(j&&M){strong++;if(n<M*(6+2*D))throw Error("strong bound "+JSON.stringify({x,pairs,X,d,D,n,M}))}
}
function exhaustive(j,x,q){
 const L=masks(q,x),P=[];for(let a=0;a<L.length;a++)for(let b=a;b<L.length;b++)P.push([L[a],L[b]]);
 function rec(ps,start){if(ps.length===j){let dp=dpPairs(ps,true),p=profile(x,ps);for(let a=0;a<L.length;a++)for(let b=a;b<L.length;b++)for(let c=b;c<L.length;c++)check(x,ps,[L[a],L[b],L[c]],dp,p);return}for(let a=start;a<P.length;a++){ps.push(P[a]);rec(ps,a);ps.pop()}}
 rec([],0)
}
exhaustive(1,3,4);exhaustive(1,3,5);exhaustive(1,3,6);exhaustive(2,4,5);exhaustive(2,4,6);
let seed=0x5ca7a93b;const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
for(let j=1;j<=6;j++)for(let tr=0;tr<2000;tr++){
 let x=j+2,q=x+2+rnd(4),L=masks(q,x),LB=masks(q,x,true).filter(z=>pc(z)<=x+2);
 let P=Array.from({length:j},()=>[LB[rnd(LB.length)],LB[rnd(LB.length)]]),X=Array.from({length:3},()=>LB[rnd(LB.length)]);check(x,P,X)
}
for(let j=1;j<=4;j++)for(let a=3;a<=4;a++)for(let tr=0;tr<1500;tr++){
 let x=j+a,q=x+1+rnd(4),L=masks(q,x),P=Array.from({length:j},()=>[L[rnd(L.length)],L[rnd(L.length)]]),X=Array.from({length:3},()=>L[rnd(L.length)]);check(x,P,X,null,null,true)
}
function bin(n,r){let z=1;for(let i=1;i<=r;i++)z=z*(n-i+1)/i;return z}
function ordinary(m,k){let B=0,N=0;for(let s=0;s<=m;s++){let u=k-m-s;if(u<0)continue;let w=bin(m,s)*ff(k,m+s);B+=w*u;N+=w*(u*u*u-u)}return [B,N]}
for(let m=0;m<=6;m++)for(let tr=0;tr<1500;tr++){
 const k=m+2,q=k+1+rnd(4),L=masks(q,k),P=Array.from({length:m},()=>[L[rnd(L.length)],L[rnd(L.length)]]),X=Array.from({length:3},()=>L[rnd(L.length)]),t=pc(X[0]&X[1]&X[2]),[mono,non]=counts(dpPairs(P,false),X),[B,N]=ordinary(m,k),PB=B/k;
 if(mono<t*PB||non<(k-t)*PB+N)throw Error("global separation failure "+JSON.stringify({m,P,X,mono,non,t,PB,N}));global++
}
return {residual,strong,tight,global,exploratory}
}
console.log(JSON.stringify(main(),null,2));

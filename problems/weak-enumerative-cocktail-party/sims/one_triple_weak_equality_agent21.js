// Exact diagnostic of unrestricted weak equality classification, no dependencies.
function main(){
const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
const bits=x=>{let a=[];while(x){let z=x&-x;a.push(z);x-=z}return a};
const masks=(q,k)=>Array.from({length:1<<q},(_,i)=>i).filter(x=>pc(x)===k);
const fact=k=>{let r=1;for(let i=2;i<=k;i++)r*=i;return r};
function dpPairs(pairs){
 let dp=new Map([[0,1]]);
 for(const [a,b] of pairs){const opts=new Map();for(const x of bits(a))for(const y of bits(b)){let u=x|y;opts.set(u,(opts.get(u)||0)+1)}
 const next=new Map();for(const [u,w] of dp)for(const [v,z] of opts)if(!(u&v))next.set(u|v,(next.get(u|v)||0)+w*z);dp=next}
 return dp
}
function count(dp,X){let n=0;for(const [u,w] of dp)n+=w*pc(X[0]&~u)*pc(X[1]&~u)*pc(X[2]&~u);return n}
function classification(pairs,X){
 const m=pairs.length,k=m+1;if(!m)return "edgeless";
 const all=pairs.flat().concat(X);if(all.every(a=>a===all[0]))return "constant";
 const C=pairs[0][0]&pairs[0][1],d=k-pc(C);
 if(d!==1&&d!==2)return null;
 if(pairs.some(([a,b])=>(a&b)!==C))return null;
 const Q=(pairs[0][0]|pairs[0][1])&~C;
 if(pc(Q)!==2*d||pairs.some(([a,b])=>((a|b)&~C)!==Q))return null;
 if(d===1){
  const [a,b]=bits(Q);
  if(X.every(v=>v===(C|a)||v===(C|b))&&X.includes(C|a)&&X.includes(C|b))return "d1-simple";
  for(let i=0;i<3;i++){let Y=X.filter((_,j)=>i!==j);if(Y.includes(C|a)&&Y.includes(C|b)&&(X[i]&Q)===Q&&(X[i]&~(C|Q))===0&&pc(C&~X[i])===1)return "d1-exception"}
  return null
 }
 if(m>3)return null;
 const t=pc(X[0]&X[1]&X[2]);
 if(t>0){const partitions=pairs.map(([a,b])=>Math.min(a&~C,b&~C));if(new Set(partitions).size!==m)return null}
 for(let i=0;i<3;i++){
  const Y=X.filter((_,j)=>i!==j),[a,b]=Y.map(v=>v&~C);
  if((Y[0]&C)!==C||(Y[1]&C)!==C||pc(a)!==2||pc(b)!==2||(a&b)||(a|b)!==Q)continue;
  if((X[i]&~(C|Q))!==0||pc(C&~X[i])>2||pc(X[i]&Q)!==2+pc(C&~X[i]))continue;
  if(pairs.some(([p,q])=>(p&~C)===a||(p&~C)===b))continue;
  return "d2"
 }
 return null
}
let cases=0,eq=0,types={},ranges={};
function check(pairs,X,dp=null,range="random"){
 const k=pairs.length+1,cl=classification(pairs,X),n=count(dp||dpPairs(pairs),X);
 if(n<fact(k)||Boolean(cl)!==(n===fact(k)))throw Error(JSON.stringify({pairs,X,n,expected:fact(k),cl,range}));
 cases++;ranges[range]=(ranges[range]||0)+1;
 if(cl){eq++;types[cl]=(types[cl]||0)+1}
}
function exhaustive(q,k){
 const L=masks(q,k),P=[];for(let i=0;i<L.length;i++)for(let j=i;j<L.length;j++)P.push([L[i],L[j]]);
 function rec(pairs,start){
  if(pairs.length===k-1){const dp=dpPairs(pairs);for(let i=0;i<L.length;i++)for(let j=i;j<L.length;j++)for(let l=j;l<L.length;l++)check(pairs,[L[i],L[j],L[l]],dp,`exhaustive-k${k}-q${q}`);return}
  for(let i=start;i<P.length;i++){pairs.push(P[i]);rec(pairs,i);pairs.pop()}
 }
 rec([],0)
}
exhaustive(5,2);exhaustive(6,2);exhaustive(4,3);exhaustive(5,3);
let seed=0x9e3779b9;const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
for(let k=3;k<=7;k++)for(let tr=0;tr<3500;tr++){
 const q=k+1+rnd(4),L=masks(q,k),pairs=Array.from({length:k-1},()=>[L[rnd(L.length)],L[rnd(L.length)]]),X=Array.from({length:3},()=>L[rnd(L.length)]);
 check(pairs,X,null,`random-k${k}`)
}
// Exhaust every normalized d2 template, including all negative partition profiles,
// every choice of triple residual masks and all core-missing profiles.
for(let m=1;m<=4;m++){
 const C=(1<<(m-1))-1,Q=15<<(m-1),q=m+3,k=m+1;
 const P=[3,5,9].map(z=>[C|(z<<(m-1)),C|((15^z)<<(m-1))]);
 const L=masks(q,k);
 function rec(pairs,start){
  if(pairs.length===m){const dp=dpPairs(pairs);for(let i=0;i<L.length;i++)for(let j=i;j<L.length;j++)for(let l=j;l<L.length;l++)check(pairs,[L[i],L[j],L[l]],dp,`d2-template-m${m}`);return}
  for(let i=start;i<3;i++){pairs.push(P[i]);rec(pairs,i);pairs.pop()}
 }
 rec([],0)
}
return {cases,eq,types,ranges}
}
console.log(JSON.stringify(main(),null,2));

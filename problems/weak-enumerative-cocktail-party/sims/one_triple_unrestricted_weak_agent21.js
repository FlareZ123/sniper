// Exact residual and full-graph separation diagnostics for Agent21.
// Node.js, no dependencies. Finite tests are not extrapolated.
function main(){
 const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
 const masks=(q,k,atleast=false)=>Array.from({length:1<<q},(_,i)=>i).filter(x=>atleast?pc(x)>=k:pc(x)===k);
 const sub=(m,f)=>{for(let a=m;a;a&=a-1)f(a&-a)};
 const fact=n=>{let r=1;for(let i=2;i<=n;i++)r*=i;return r};
 const prod=a=>a.reduce((x,y)=>x*y,1);
 function dpPairs(pairs,split){
  let dp=new Map([[0,1]]);
  for(const [a,b] of pairs){const opts=new Map();sub(a,x=>sub(b,y=>{if(!split||x!==y){const u=x|y;opts.set(u,(opts.get(u)||0)+1)}}));
   const next=new Map();for(const [u,w] of dp)for(const [v,z] of opts)if(!(u&v))next.set(u|v,(next.get(u|v)||0)+w*z);dp=next;
  }return dp;
 }
 function counts(dp,X){
  const common=X.reduce((a,b)=>a&b);let mono=0,non=0;
  for(const [u,w] of dp){const c=pc(common&~u);mono+=w*c;non+=w*(prod(X.map(v=>pc(v&~u)))-c)}
  return [mono,non];
 }
 let residual=0,global=0,tightR=0,tightG=0,badTwo=0,badOne=0,badZero=0;
 function checkResidual(pairs,X,dp=null){
  const x=pairs.length+1,ds=pairs.map(([a,b])=>Math.min(x,pc(a|b)-x)).sort((a,b)=>a-b);
  if(pairs.some(p=>p.some(a=>pc(a)<x))||ds.some((d,i)=>d<i+2)||X.some(a=>pc(a)<x))throw Error("bad test premise");
  const M=prod(ds.map((d,i)=>d-i-1)),t=pc(X[0]&X[1]&X[2]),bound=M*(X.reduce((a,b)=>a+pc(b),0)-2*x-t);
  const c=counts(dp||dpPairs(pairs,true),X)[1];
  if(c<bound)throw Error("residual lower bound "+JSON.stringify({pairs,X,c,bound,ds}));
  residual++;if(c===bound)tightR++;
  if(pairs.length){const fs=[...new Set(pairs[0].filter(a=>pc(a)===x))].filter(a=>pairs.every(p=>p.includes(a)));if(fs.length===2)badTwo++;else if(fs.length===1)badOne++;else badZero++}
 }
 function exhaustiveSpecial(pairs,L){const dp=dpPairs(pairs,true);for(const a of L)for(const b of L)for(const c of L)checkResidual(pairs,[a,b,c],dp)}
 const L4=masks(4,2,true);
 for(const a of L4)for(const b of L4)if(pc(a|b)>=4)exhaustiveSpecial([[a,b]],L4);
 const L6=masks(6,3,true);
 for(const p of [[[7,56],[7,56]],[[7,25],[7,56]],[[7,25],[11,52]],[[15,56],[7,56]]])exhaustiveSpecial(p,L6);
 let seed=0x5ca41d21;const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
 for(let j=1;j<=5;j++){
  const x=j+1,q=2*x+2,L=masks(q,x),Lbig=masks(q,x,true).filter(z=>pc(z)<=x+2);
  for(let trial=0;trial<800;trial++){
   const p=[],A=L[rnd(L.length)];
   for(let i=0;i<j;i++){
    const a=trial%3===0?A:Lbig[rnd(Lbig.length)];let b;
    do{b=Lbig[rnd(Lbig.length)]}while(pc(a|b)<x+i+2);
    p.push([a,b]);
   }
   const X=Array.from({length:3},()=>rnd(3)===0?p[rnd(p.length)][rnd(2)]:Lbig[rnd(Lbig.length)]);
   checkResidual(p,X)
  }
 }
 function checkGlobal(pairs,X,dp=null){
  const k=pairs.length+1,t=pc(X[0]&X[1]&X[2]),f=fact(k-1),[mono,non]=counts(dp||dpPairs(pairs,false),X);
  if(mono<t*f||non<(k-t)*f)throw Error("global separation failure "+JSON.stringify({pairs,X,mono,non,k,t}));
  global++;if(non===(k-t)*f)tightG++;
 }
 for(const [q,k] of [[4,2],[4,3]]){
  const L=masks(q,k),p=[];
  function rec(){if(p.length===k-1){const dp=dpPairs(p,false);for(const a of L)for(const b of L)for(const c of L)checkGlobal(p,[a,b,c],dp);return}
   for(const a of L)for(const b of L){p.push([a,b]);rec();p.pop()}}
  rec()
 }
 for(let k=2;k<=6;k++)for(let trial=0;trial<700;trial++){
  const q=k+1+rnd(4),L=masks(q,k),p=Array.from({length:k-1},()=>[L[rnd(L.length)],L[rnd(L.length)]]),X=Array.from({length:3},()=>L[rnd(L.length)]);checkGlobal(p,X)
 }
 return {residual,global,tightR,tightG,badTwo,badOne,badZero}
}
console.log(JSON.stringify(main(),null,2));

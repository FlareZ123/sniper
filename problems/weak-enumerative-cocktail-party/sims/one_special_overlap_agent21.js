// Exact diagnostic for Agent 21's one-special-part overlap theorem.
// Node.js, no dependencies; proof is analytic except ten tiny rectangle minima.
function main(){
 const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
 const masks=(q,k)=>Array.from({length:1<<q},(_,i)=>i).filter(x=>pc(x)===k);
 const sub=(m,f)=>{for(let a=m;a;a&=a-1)f(a&-a)};
 const fact=n=>{let r=1;for(let i=2;i<=n;i++)r*=i;return r};
 const rectangle=[[1,4],[1,8],[2,4],[2,8]];
 let rect=0,table=[];
 for(let a=2;a<=8;a++)for(let b=a;b<=8;b++)for(let c=b;c<=8;c++){
  const sz=[a,b,c], choices=sz.map(x=>masks(4,Math.min(x,4)));let best=Infinity;
  for(const A of choices[0])for(const B of choices[1])for(const C of choices[2]){
   const ms=[A,B,C];let v=0;for(const [x,y] of rectangle)v+=sz.reduce((p,n,i)=>p*(n-pc(ms[i]&(x|y))),1);
   if(v<Math.max(2,a+b+c-4))throw Error("rectangle lower bound");
   best=Math.min(best,v);rect++;
  }
  if(c<=4)table.push([a,b,c,best]);
 }
 function count(parts){
  let dp=new Map([[0,1]]);
  for(const p of parts){
   let opts=new Map([[0,1]]);
   for(const L of p){const nxt=new Map();for(const [u,w] of opts)sub(L,a=>{const z=u|a;nxt.set(z,(nxt.get(z)||0)+w)});opts=nxt}
   let next=new Map();for(const [u,w] of dp)for(const [v,z] of opts)if(!(u&v))next.set(u|v,(next.get(u|v)||0)+w*z);dp=next;
  }
  return [...dp.values()].reduce((a,b)=>a+b,0)
 }
 function equality1(parts,k){
  const special=parts[0],pairs=parts.slice(1),m=pairs.length,all=parts.flat();
  if(!m)return true;if(all.every(x=>x===all[0]))return true;
  if(pairs.some(([a,b])=>a===b))return false;
  const I=pairs[0][0]&pairs[0][1];if(pairs.some(([a,b])=>(a&b)!==I))return false;
  const P=pairs[0][0]^pairs[0][1];if(pairs.some(([a,b])=>(a^b)!==P))return false;
  const exc=special.filter(x=>(x&I)!==I);
  const ordinary=special.filter(x=>(x&I)===I).map(x=>x&~I);
  const both=(ordinary.reduce((u,x)=>u|(x&P),0)===P);
  if(!exc.length)return both&&ordinary.every(x=>(x&~P)===0);
  if(exc.length!==1||pc(I&~exc[0])!==1||(exc[0]&~I)!==P)return false;
  return both&&(m===1||ordinary.every(x=>(x&~P)===0))
 }
 let checks=0,eqchecks=0,eq=0;
 function check(parts,k){
  const d=parts.slice(1).map(([a,b])=>k-pc(a&b)),s=parts[0].length;
  if(d.some(x=>x>(s===3?2:1)))return;
  const v=count(parts),f=fact(k);if(v<f)throw Error("weak failure: "+JSON.stringify(parts));
  checks++;
  if(d.every(x=>x<=1)){const pred=equality1(parts,k);if(pred!==(v===f))throw Error("equality failure: "+JSON.stringify({parts,v,f,pred}));eqchecks++;if(pred)eq++}
 }
 function exhaustive(q,k,s){
  const L=masks(q,k),n=s+2*(k-1),a=[];
  function rec(){if(a.length===n){const p=[a.slice(0,s)];for(let i=s;i<n;i+=2)p.push(a.slice(i,i+2));check(p,k);return}
   for(const x of L){a.push(x);rec();a.pop()}}
  rec()
 }
 for(let s=1;s<=4;s++)exhaustive(4,2,s);
 exhaustive(4,3,3);
 let seed=0x2135ac43;const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n};
 for(let j=0;j<8000;j++){
  const k=2+rnd(4),q=k+1+rnd(4),s=j%2?3:1+rnd(5),L=masks(q,k),cap=s===3?2:1;
  const p=[Array.from({length:s},()=>L[rnd(L.length)])];
  for(let i=0;i<k-1;i++){const a=L[rnd(L.length)],B=L.filter(b=>k-pc(a&b)<=cap);p.push([a,B[rnd(B.length)]])}
  check(p,k)
 }
 return {rect,table,checks,eqchecks,eq}
}
console.log(JSON.stringify(main(),null,2));

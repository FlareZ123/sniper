// Exact compressed sparse-core hub-hit DP, Node.js (no dependencies).
function lev(B){let j=[1];while(j.at(-1)<B)j.push(Math.floor((B+j.at(-1))/2)+1);return j}
function check(B,k){
 const j=lev(B),a=j.length,u=j.map(v=>Math.floor((B+v)/2)),x=u.map(v=>2*v-1);
 const H=k.reduce((p,v)=>p*v,1),prefix=[1];for(const z of k)prefix.push(prefix.at(-1)*z);
 const es=[];for(let i=0;i<a;i++)for(let h=i+1;h<a;h++)if(u[i]+u[h]-B-2<j[i]-1)es.push([i,h]);
 const m=B-j[a-2]+1,mm=B-j[a-3]+1;let pred=[];
 if(mm===4)pred.push([a-3,a-2]);if(m===2)pred.push([a-2,a-1]);
 if(JSON.stringify(es)!==JSON.stringify(pred))throw Error("graph "+B);
 let best=0,lo=0;
 for(let mask=0;mask<2**a;mask++){
  if(es.some(([i,h])=>(mask>>i&1)&&(mask>>h&1)))continue;
  let w=0,err=0;for(let i=0;i<a;i++)if(mask>>i&1){w+=H/k[i];for(let h=0;h<i;h++)if(mask>>h&1)err+=H/(k[i]*k[h])}
  if(w>best){best=w;lo=w-err}else if(w===best)lo=Math.max(lo,w-err)
 }
 let parities=0;
 for(const p of [2*B,2*B+1]){
  if(p<3)continue;
  let D=new Map([[Infinity,0],[x[a-1],1]]);
  for(let i=a-2;i>=-1;i--){
   let F=new Map([[Infinity,0]]);
   for(let z=0;z<k[i+1];z++){
    let N=new Map();
    for(const [v,w] of F)for(const [s,t] of D){
     if(v+s-2*(j[i+1]-1)<p+1)continue;
     let q=Math.min(v,s);N.set(q,Math.max(N.get(q)??-Infinity,w+t))
    }
    F=N
   }
   if(i>=0)F.set(x[i],Math.max(F.get(x[i])??0,H/prefix[i+1]));
   D=F
  }
  let val=Math.max(...D.values());
  if(!(lo<=val&&val<=best))throw Error(JSON.stringify({B,k,p,val,lo,best,es}));
  parities++
 }
 return {parities,es,lo,best}
}
let count=0,parities=0;
for(let B=1;B<=128;B++){const a=lev(B).length;for(let z=0;z<12;z++){const k=Array.from({length:a},(_,i)=>2+(i*11+z*13+B*7+i*z)%6);parities+=check(B,k).parities;count++}}
console.log({cases:count,parities,example:check(4,[100,50,100]),constant4:4*Math.pow(4/27,1/4)});

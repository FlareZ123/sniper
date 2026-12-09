// Exact signed-cycle CSP, all type words for n=2..7.
// State 3*phase+dir, dir=0 left,1 right,2 exterior root.
function ok(t,p,d){if(t<2)return p===t&&d!==2;if(t===2)return d===2;if(t<5)return p===t-3?d!==2:d===2;return d!==2}
const allowed=Array.from({length:6},(_,t)=>Array.from({length:6},(_,i)=>ok(t,Math.floor(i/3),i%3)));
const rel=Array.from({length:2},(_,s)=>Array.from({length:6},(_,a)=>Array.from({length:6},(_,b)=>{
 const x=Math.floor(a/3)^Math.floor(b/3)^s,u=a%3===1,v=b%3===0;
 return !u&&!v||u&&v&&x===1||(u!==v&&x===0);
})));
function feasible(ts,sign){const n=ts.length;
 for(let a=0;a<6;a++)if(allowed[ts[0]][a]){
  let cur=1<<a;
  for(let i=1;i<n;i++){let nxt=0;for(let b=0;b<6;b++)if(allowed[ts[i]][b])for(let c=0;c<6;c++)if((cur>>c&1)&&rel[0][c][b]){nxt|=1<<b;break}cur=nxt}
  for(let b=0;b<6;b++)if((cur>>b&1)&&rel[sign][b][a])return true;
 }return false;
}
let checked=0,bad=0,expected=0,counts=[];
for(let n=2;n<=7;n++){
 let fail=0;
 for(let k=0;k<6**n;k++){let ts=[],w=k;for(let i=0;i<n;i++){ts.push(w%6);w=Math.floor(w/6)}
  for(let s=0;s<2;s++){
   const expectBad=n%2===1&&ts.every(t=>t<2)&&ts.every((t,i)=>(t^ts[(i+1)%n]^(i===n-1?s:0))===1);
   const ans=feasible(ts,s);if(ans===expectBad)throw Error(JSON.stringify({n,ts,s,expectBad,ans}));
   checked++;if(!ans)fail++;if(expectBad)expected++;
  }
 }counts.push({n,fail});bad+=fail;
}
console.log({checked,bad,expected,counts})

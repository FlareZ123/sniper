// Node.js or Code Mode; exact integer diagnostic, not a proof premise.
// Agent76, seed 761221. Literal SP, greedy stock, reserve and tag capacity.
function ud(C){let q=[],seen=new Set;for(let i=0;i<C.length;i++)for(let j=0;j<C.length;j++)if(i!==j&&C[i].startsWith(C[j])){let s=C[i].slice(C[j].length);if(!seen.has(s)){seen.add(s);q.push(s)}}for(let k=0;k<q.length;k++){let s=q[k];for(let w of C){if(s===w)return false;let t=s.startsWith(w)?s.slice(w.length):w.startsWith(s)?w.slice(s.length):null;if(t&&!seen.has(t)){seen.add(t);q.push(t)}}}return true}
let seed=761221;const rnd=()=>((seed=(Math.imul(seed,1664525)+1013904223)>>>0)/2**32);
const choose=(n,r)=>{if(n<r)return 0n;let a=1n;for(let j=1;j<=r;j++)a=a*BigInt(n-j+1)/BigInt(j);return a};
const deltaLog=6;let total=0,tail=0,levels=0;
for(let d=1;d<=3;d++){
 let L=Math.max(16*d*d,4*(d+deltaLog)),m=L+d+1,K=8*m;
 for(let trial=0;trial<5;trial++){
  let C=[];
  for(let j=0;j<90;j++){let k=4+Math.floor(rnd()*40),r=1+Math.floor(rnd()*d),b=new Set;while(b.size<r)b.add(Math.floor(rnd()*k));let w=Array.from({length:k},(_,i)=>b.has(i)?"b":"a").join("");if(!C.includes(w)&&ud([...C,w]))C.push(w)}
  for(let j=0;j<4;j++){let k=K+1+Math.floor(rnd()*120),b=new Set;while(b.size<d)b.add(Math.floor(rnd()*k));let w=Array.from({length:k},(_,i)=>b.has(i)?"b":"a").join("");if(!C.includes(w)&&ud([...C,w]))C.push(w)}
  if(!C.length)continue;
  const maxK=Math.max(...C.map(w=>w.length)),targets=new Map;
  for(let w of C){let a=w.split("a").length-1,k=w.length;targets.set(k,(targets.get(k)||0n)+(1n<<BigInt(a)))}
  const den=3n**BigInt(maxK),mass=[...targets].reduce((s,[k,w])=>s+w*3n**BigInt(maxK-k),0n);
  if(16n*mass>15n*den)continue;
  let c=[1n],b0=null,removed=0n;
  for(let k=1;k<=Math.min(K,maxK);k++){
   let avail=Array(k+1).fill(0n);
   for(let a=0;a<c.length;a++){avail[a]+=c[a];avail[a+1]+=c[a]}
   let need=targets.get(k)||0n;
   for(let a=k;a>=0;a--){let weight=1n<<BigInt(a),r=need/weight;r=r>avail[a]?avail[a]:r;avail[a]-=r;need-=r*weight;removed+=r}
   if(need!==0n)throw Error("greedy failure");
   if(k===L){let a=k;while(a>=0&&avail[a]===0n)a--;if(a<0)throw Error("reserve");avail[a]--;b0=k-a}
   let ranks=avail.map((x,a)=>x>0n?a:-1).filter(x=>x>=0);
   if(ranks.length&&ranks.at(-1)-ranks[0]+1!==ranks.length)throw Error("support");
   c=avail;levels++
  }
  let used=0n;
  if(maxK>K){if(b0===null)throw Error("reserve missing");let D=b0+m;for(let k=K+1;k<=maxK;k++){let w=targets.get(k)||0n;if(!w)continue;let unit=1n<<BigInt(k-D);if(w%unit)throw Error("divisibility");used+=w/unit;if(used>choose(k-L,m))throw Error("tag capacity");tail++}}
  if(removed+used>BigInt(C.length)*(1n<<BigInt(K)))throw Error("cardinality");
  total++
 }
}
console.log(JSON.stringify({seed:761221,cases:total,greedy_levels:levels,nonzero_tail_levels:tail,result:"PASS"}));

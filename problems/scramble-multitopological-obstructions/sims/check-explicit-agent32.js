// Independent binary cut-frontier DP and ordered-bag certificate replay.
// Node.js, no dependencies. No max-flow or author checker is used.
function checkObstructions(){
 const add=(E,u,v,w=1)=>{if(w){const k=[Math.min(u,v),Math.max(u,v)].join(",");E.set(k,(E.get(k)||0)+w)}};
 const edges=E=>[...E].map(([k,w])=>[...k.split(",").map(Number),w]);
 function cycle(n,steps){let E=new Map();for(let i=0;i<n;i++)for(let [d,w] of steps)add(E,i,(i+d)%n,w);return E}
 function path(r,L,h,lanes){let E=new Map(),n=L+h;if(lanes){for(let j=0;j<L;j++)add(E,j,j+1);for(let a=1;a<r;a++){let p=0;for(let j=a;j<L;j+=r-1){add(E,p,j);p=j}add(E,p,L)}}else{for(let j=0;j<L;j++)add(E,j,j+1,r-Number(j>0)-Number(j<L-1));for(let j=0;j<L-1;j++)add(E,j,j+2)}for(let j=L;j<n;j++)add(E,j,(j+1)%n,r+1);return [n,E]}
 function mincut(n,E,A,B){
  const forced=new Map(A.map(i=>[i,0]));for(let i of B){if(forced.has(i))throw Error("intersecting eggs");forced.set(i,1)}
  const last=Array.from({length:n},(_,i)=>i),left=Array.from({length:n},()=>[]);
  for(let [u,v,w] of edges(E)){left[v].push([u,w]);last[u]=Math.max(last[u],v)}
  let front=[],dp=new Map([["",0]]);
  for(let i=0;i<n;i++){const pos=new Map(front.map((v,j)=>[v,j])),keep=front.map((v,j)=>last[v]>i?j:-1).filter(j=>j>=0),next=new Map();
   for(let [state,val] of dp)for(let c of forced.has(i)?[forced.get(i)]:[0,1]){let cost=val;for(let [u,w] of left[i])if(Number(state[pos.get(u)])!==c)cost+=w;const ns=keep.map(j=>state[j]).join("")+(last[i]>i?String(c):"");next.set(ns,Math.min(next.get(ns)??Infinity,cost))}
   front=keep.map(j=>front[j]).concat(last[i]>i?[i]:[]);dp=next;
  }if(front.length)throw Error("frontier");return dp.get("")
 }
 function width(E,bags){let b=new Map(),t=bags.length;bags.forEach((B,i)=>B.forEach(v=>b.set(v,i)));let gap=Array(t+1).fill(0),skip=Array(t+1).fill(0);for(let [u,v,w] of edges(E)){let i=Math.min(b.get(u),b.get(v)),j=Math.max(b.get(u),b.get(v));if(i<j){gap[i]+=w;gap[j]-=w;if(i+1<j){skip[i+1]+=w;skip[j]-=w}}}let g=0,s=0,best=0;for(let i=0;i<t;i++){g+=gap[i];s+=skip[i];best=Math.max(best,g,bags[i].length+s)}return best}
 const range=(a,b)=>Array.from({length:b-a},(_,i)=>a+i),single=(n,start)=>range(0,n).map(i=>[(start+i)%n]);
 const rm=(E,e)=>{let F=new Map(E),w=F.get(e);if(w===1)F.delete(e);else F.set(e,w-1);return F};
 const C={};function ok(x,key){if(!x)throw Error("failed "+key);C[key]=(C[key]||0)+1}
 function pairs(n,E,eggs,k,key){for(let i=0;i<eggs.length;i++)for(let j=i+1;j<eggs.length;j++)ok(mincut(n,E,eggs[i],eggs[j])>=k,key)}
 for(let r=3;r<=7;r++){
  for(let simple of [false,true]){let d=simple?r-1:2;for(let n of [2*r*d,2*r*d+1]){let E=cycle(n,[[1,simple?1:r-2],[d,1]]),eggs=range(0,2*r).map(i=>range(d*i,d*(i+1)));pairs(n,E,eggs,2*r,"cycle pair cuts");ok(width(E,single(n,0))<=2*r,"cycle full layouts");for(let e of E.keys()){let F=rm(E,e);ok(range(0,n).some(s=>width(F,single(n,s))<=2*r-1),"cycle deletion layouts")}}}
  for(let L of [4,7,11])for(let lanes of [false,true]){if(lanes&&L<r+1)continue;for(let original of [false,true]){
   let h=original?2*r+1:2*r,[n,E]=path(r,L,h,lanes),eggs=range(L+1,n).map(i=>[i]);eggs.push(...(original?[range(0,L+1)]:[[0],[L]]));ok(eggs.length===2*r+1,"egg cardinality");pairs(n,E,eggs,2*r+1,"path pair cuts");ok(width(E,single(n,1))<=2*r+1,"path full layouts");
   for(let e of E.keys()){let [u,v]=e.split(",").map(Number);if(v<=L){let F=rm(E,e);ok(range(1,L+1).some(s=>width(F,single(n,s))<=2*r),"low deletion layouts")}else if(!original){if(u===0)[u,v]=[v,u];let H=range(L,n).concat([0]),j=H.indexOf(u);if(H[j+1]!==v)throw Error("high edge");let bags=[H.slice(j+1),...range(1,L).map(i=>[i]),H.slice(0,j+1)];ok(width(rm(E,e),bags)<=2*r,"high deletion layouts")}}
   if(!original)for(let i of range(L+1,n)){let F=new Map(E),p=i-1,q=(i+1)%n;F.delete([Math.min(p,i),Math.max(p,i)].join(","));F.delete([Math.min(q,i),Math.max(q,i)].join(","));add(F,p,q,r+1);let bags=[...range(1,L).map(j=>[j]),range(L,n).filter(j=>j!==i).concat([0])];ok(width(F,bags)<=2*r,"high smoothing layouts")}
  }}
 }return C
}
console.log(checkObstructions());

// Exact diagnostics for the triangular-cactus inversion theorem.
// Run: node check_cactus_inversions_director.js
// Analytic proof, not a computational premise.
function checkCactus() {
  let state=0x5ca7cafe; const rand=n=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n};
  const shuf=a=>{a=[...a];for(let i=a.length-1;i>0;i--){let j=rand(i+1);[a[i],a[j]]=[a[j],a[i]]}return a};
  const assert=(x,m)=>{if(!x)throw Error(m)};
  const perm=(i,L)=>L*Math.floor((i-1)/L)+L-((i-1)%L);
  const W=L=>{const d=L*L,e=[];for(let i=1;i<=d;i++)e.push([0,2*i-1,i],[0,2*i,d+1-i],[2*i-1,2*i,d+perm(i,L)]);return e};
  const positions=(es,order)=>{const pos=new Map(order.map((v,i)=>[v,i]));return es.map(([u,v,w])=>[Math.min(pos.get(u),pos.get(v)),Math.max(pos.get(u),pos.get(v)),w])};
  const lds=a=>{let tails=[];for(const x of a){let lo=0,hi=tails.length;while(lo<hi){const mid=(lo+hi)>>1;if(tails[mid]<-x)lo=mid+1;else hi=mid}tails[lo]=-x}return tails.length};
  const maxInv=(es,order,stop=Infinity)=>{const e=positions(es,order).sort((a,b)=>a[1]-b[1]||a[2]-b[2]);let best=0;for(let c=0;c<order.length-1;c++){const a=e.filter(([l,r])=>l<=c&&c<r).map(x=>x[2]);best=Math.max(best,lds(a));if(best>=stop)return best}return best};
  const conflict=(a,b)=>a[1]<b[1]?b[0]<a[1]&&a[2]>b[2]:b[1]<a[1]?a[0]<b[1]&&b[2]>a[2]:false;
  const brute=(es,order)=>{const e=positions(es,order);let best=0;for(let m=1;m<(1<<e.length);m++){let ok=true,k=0;for(let i=0;i<e.length;i++)if(m&(1<<i)){k++;for(let j=0;j<i;j++)if((m&(1<<j))&&!conflict(e[i],e[j]))ok=false}if(ok)best=Math.max(best,k)}return best};
  let bruteTests=0,windmillTests=0,conditional=0,combineTests=0,case1=0,case2=0;
  for(let t=0;t<500;t++){const n=4+rand(4),all=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)all.push([u,v,1+rand(5)]);const e=shuf(all).slice(0,Math.min(10,all.length)),o=shuf(Array.from({length:n},(_,i)=>i));assert(maxInv(e,o)===brute(e,o),"literal clique mismatch");bruteTests++}
  function testW(p,L,o){const d=L*L,e=W(L);let mx=maxInv(e,o,p);windmillTests++;if(mx<p){conditional++;const pos=new Map(o.map((v,i)=>[v,i]));let both=0,mixed=0;for(let i=1;i<=d;i++){const a=pos.get(2*i-1)>pos.get(0),b=pos.get(2*i)>pos.get(0);both+=+(a&&b);mixed+=+(a!==b)}const q=p-1;assert(both<=2*q*q*q*L&&mixed<=2*q*q*L,"root forcing bound")}}
  for(let p=2;p<=5;p++)for(let L=1;L<=7;L++){const d=L*L,vs=Array.from({length:2*d+1},(_,i)=>i);for(let t=0;t<40;t++)testW(p,L,shuf(vs));const ids=shuf(Array.from({length:d},(_,i)=>i+1));testW(p,L,[...ids.flatMap(i=>[2*i-1,2*i]),0]);testW(p,L,[0,...ids.flatMap(i=>[2*i-1,2*i])]);testW(p,L,[...ids.map(i=>2*i-1),0,...ids.map(i=>2*i)])}
  for(let p=2;p<=3;p++){const q=p-1,L=2*(q**3+q**2)+1,d=L*L,ids=shuf(Array.from({length:d},(_,i)=>i+1));testW(p,L,[...ids.flatMap(i=>[2*i-1,2*i]),0]);testW(p,L,[0,...ids.flatMap(i=>[2*i-1,2*i])]);testW(p,L,shuf(Array.from({length:2*d+1},(_,i)=>i)))}
  const literal=es=>es.length>0&&es.every((e,i)=>e[0]<es[0][1]&&e[0]<e[1]&&(i===0||(es[i-1][1]<e[1]&&es[i-1][2]>e[2])));
  for(let j=3;j<=12;j++)for(let t=0;t<100;t++){
    const anchor=[0,100000,0],ks=[];for(let s=1;s<j;s++){
      const after=(t%3===0)||(t%3===2&&rand(2)===1);
      const first=after?100*s:-(100*s+30),last=100*s+30,ends=Array.from({length:j-2},(_,i)=>first+i).concat(last);
      const band=(j-s)*100,es=ends.map((r,i)=>[first-100-i,r,band+j-i]);assert(literal(es),"child inversion");ks.push(es)}
    const good=ks.find(es=>es[0][1]>0);let result;
    if(good){case1++;result=[...good,anchor]}else{case2++;result=[...ks.map(es=>es.at(-1)),anchor]}
    assert(result.length===j&&literal(result),"combined inversion");combineTests++
  }
  return {bruteTests,windmillTests,conditional,combineTests,case1,case2,seed:"0x5ca7cafe"};
}
console.log(JSON.stringify(checkCactus()));

// Exact maximum-rank support criterion for path-tournament substitutions.
const assert=require("node:assert/strict");
const arc=(u,v)=>v===u-1||v>=u+2;
const valid=s=>!(s&(s>>>1)&(s>>>2));
function maxWeight(c,forcedIndex=-1,forcedBit=-1){
  let d=[0,-Infinity,-Infinity];
  for(let i=0;i<c.length;i++){
    const e=[-Infinity,-Infinity,-Infinity];
    for(let j=0;j<3;j++)for(let b=0;b<=1;b++){
      if(i===forcedIndex&&b!==forcedBit)continue;
      const t=b?j+1:0;if(t<3)e[t]=Math.max(e[t],d[j]+b*c[i]);
    }
    d=e;
  }
  return Math.max(...d);
}
function classify(c){
  const n=c.length,A=maxWeight(c),H=new Map();
  for(let i=0;i<n;i++)if(c[i]>1){
    const a=maxWeight(c,i,0)===A,b=maxWeight(c,i,1)===A;
    assert(a||b);if(a&&b)return false;H.set(i,+b);
  }
  const C=[];
  for(let i=0;i+2<n;i++){
    const T=[i,i+1,i+2];if(T.some(j=>H.get(j)===0))continue;
    const J=T.filter(j=>!H.has(j));assert(J.length);
    C.push([J[0],J.at(-1)]);
  }
  const W=[];
  for(const [a,b] of C.sort((p,q)=>p[1]-q[1]))if(!W.length||a>W.at(-1)[1])W.push([a,b]);
  const lo=W.map(x=>x[0]),hi=W.map(x=>x[1]),cross=W.map(()=>[]);
  for(const [a,b] of C){
    if(W.some(([l,h])=>a<=l&&h<=b))continue;
    const J=W.map(([l,h],i)=>l<=b&&a<=h?i:-1).filter(i=>i>=0);
    assert(J.length>=1&&J.length<=2);
    const j=J[0];
    if(J.length===1){lo[j]=Math.max(lo[j],a);hi[j]=Math.min(hi[j],b);}
    else{assert.equal(J[1],j+1);cross[j].push([a,b]);}
  }
  const L=lo.slice(),R=hi.slice();
  for(let j=W.length-2;j>=0;j--){
    for(const [a,b] of cross[j])if(L[j+1]>b)L[j]=Math.max(L[j],a);
    assert(L[j]<=hi[j]);
  }
  for(let j=1;j<W.length;j++){
    for(const [a,b] of cross[j-1])if(R[j-1]<a)R[j]=Math.min(R[j],b);
    assert(R[j]>=lo[j]);
  }
  for(let j=0;j<W.length;j++)if(L[j]<R[j]){
    if(R[j]-L[j]<2)return false;
    for(let x=L[j];x<=R[j];x++)if(H.has(x))return false;
  }
  return true;
}
function literal(c){
  const n=c.length,X=[];let A=-1;
  for(let s=0;s<(1<<n);s++)if(valid(s)){
    let w=0;for(let i=0;i<n;i++)if((s>>>i)&1)w+=c[i];
    if(w>A){A=w;X.length=0;}if(w===A)X.push(s);
  }
  const ix=new Set(X);
  function visit(rev){
    const q=[X[0]],seen=new Set(q);
    for(let j=0;j<q.length;j++){
      const s=q[j];
      for(let u=0;u<n;u++)if(((s>>>u)&1)&&c[u]===1)
        for(let v=0;v<n;v++)if(!((s>>>v)&1)&&c[v]===1&&(rev?arc(v,u):arc(u,v))){
          const t=s^(1<<u)^(1<<v);if(ix.has(t)&&!seen.has(t)){seen.add(t);q.push(t);}
        }
    }
    return seen.size;
  }
  return [visit(false)===X.length&&visit(true)===X.length,X.length];
}
let N=0,V=0,strong=0;
function check(c){const x=classify(c),[y,v]=literal(c);assert.equal(x,y,c.join(","));N++;V+=v;strong+=+x;}
for(let n=1;n<=8;n++){
  function rec(c){if(c.length===n)check(c);else for(let w=1;w<=3;w++)rec([...c,w]);}
  rec([]);
}
let seed=25;
function rand(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed;}
for(let n=9;n<=14;n++)for(let t=0;t<100;t++)check(Array.from({length:n},()=>1+rand()%6));
console.log(JSON.stringify({instances:N,maxSupports:V,strong}));

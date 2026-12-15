// Path tournaments: literal finite differential and constructive bridge.
const assert = require("node:assert/strict");
const arc=(u,v)=>v===u-1 || v>=u+2;
const legal=s=>!(s&(s>>>1)&(s>>>2));
function bits(s,n){return Array.from({length:n},(_,i)=>i).filter(i=>(s>>>i)&1);}
function mask(xs){return xs.reduce((s,x)=>s|(1<<x),0);}
function isTransitive(xs){
  for(let i=0;i<xs.length;i++)for(let j=i+1;j<xs.length;j++)for(let k=j+1;k<xs.length;k++){
    const [a,b,c]=[xs[i],xs[j],xs[k]];
    if((arc(a,b)&&arc(b,c)&&arc(c,a))||(arc(b,a)&&arc(c,b)&&arc(a,c)))return false;
  }
  return true;
}
function extremes(n,k){
  const L=Array.from({length:n},(_,i)=>i).filter(i=>i%3!==2).slice(0,k);
  return [L,L.map(i=>n-1-i).reverse()];
}
function reach(A,start){
  const q=[start],seen=new Set(q);
  for(let z=0;z<q.length;z++)for(const j of A[q[z]])if(!seen.has(j)){seen.add(j);q.push(j);}
  return seen.size;
}
let levels=0,states=0,edges=0,exceptions=0;
for(let n=3;n<=16;n++){
  const S=Array.from({length:Math.ceil(2*n/3)+1},()=>[]);
  for(let s=0;s<(1<<n);s++){
    const xs=bits(s,n);
    assert.equal(legal(s),isTransitive(xs));
    if(legal(s))S[xs.length].push(s);
  }
  for(let k=0;k<S.length;k++){
    const X=S[k],ix=new Map(X.map((s,i)=>[s,i]));
    const A=X.map(()=>[]),B=X.map(()=>[]);
    for(let i=0;i<X.length;i++){
      const s=X[i];
      for(const u of bits(s,n))for(let v=0;v<n;v++)if(!(s&(1<<v))&&arc(u,v)){
        const t=s^(1<<u)^(1<<v),j=ix.get(t);
        if(j!==undefined){A[i].push(j);B[j].push(i);edges++;}
      }
    }
    const strong=reach(A,0)===X.length&&reach(B,0)===X.length;
    const ex=n%3===1&&k===Math.ceil(2*n/3);
    assert.equal(strong,!ex,[n,k].join(","));
    if(ex){
      exceptions++;
      const p=(n-1)/3;assert.equal(X.length,p+1);
      const singleton=s=>{
        const runs=Array.from({length:n},(_,i)=>(s>>>i)&1).join("").split("0");
        assert.equal(runs.length,p+1);assert.equal(runs.filter(t=>t.length===1).length,1);
        return runs.findIndex(t=>t.length===1);
      };
      for(let i=0;i<X.length;i++){
        const j=singleton(X[i]);
        assert.equal(A[i].length,+(j<p));
        if(j<p)assert.equal(singleton(X[A[i][0]]),j+1);
      }
    }
    levels++;states+=X.length;
  }
}
function good(X,n){
  const s=new Set(X);if(s.size!==X.length||X.some(i=>i<0||i>=n))return false;
  return !X.some(i=>s.has(i+1)&&s.has(i+2));
}
let bridgeLevels=0,moves=0;
for(let n=3;n<=200;n++)for(let k=1;k<=Math.ceil(2*n/3);k++){
  const [L,R]=extremes(n,k),X=new Set(L);
  const move=(u,v)=>{
    assert(X.has(u)&&!X.has(v)&&arc(u,v),[n,k,u,v].join(","));
    X.delete(u);X.add(v);assert(good([...X],n));moves++;
  };
  const h=n-(L.at(-1)+1);
  if(h===0&&k%2&&k>=3)continue;
  if(h>=2){for(let j=k-1;j>=0;j--)move(L[j],R[j]);}
  else if(h===1){
    if(k%2===0)for(let j=k/2-1;j>=0;j--)move(3*j,3*j+2);
    else move(0,n-1);
  }
  assert.deepEqual([...X].sort((a,b)=>a-b),R,[n,k].join(","));
  bridgeLevels++;
}
console.log(JSON.stringify({levels,states,edges,exceptions,bridgeLevels,moves}));

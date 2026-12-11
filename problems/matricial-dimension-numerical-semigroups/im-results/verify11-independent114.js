// Independent full-coordinate lattice checker for CFGJ IV Problem 6.1.
// Node: node verify11-independent114.js table11.txt
function checkTable(text) {
  function assert(x,msg) { if(!x) throw Error(msg); }
  const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a<0n?-a:a};
  const rows=text.trim().split(/\r?\n/).filter(x=>!x.startsWith("#")).map(x=>{
    const [a,d,c]=x.split(";");
    return {small:a==="-"?[]:a.split(",").map(Number),d:Number(d),c:c.split(",").map(BigInt)};
  });
  const expected=new Set();
  for(let mask=0;mask<1024;mask++){
    const a=Array.from({length:10},(_,i)=>i+1).filter(n=>mask&(1<<(n-1)));
    const S=n=>n===0||n>=12||a.includes(n);
    if(a.every(x=>a.every(y=>S(x+y)))) expected.add(a.join(","));
  }
  assert(expected.size===51&&rows.length===51,"enumeration count");
  // Only unimodular column operations, never determinants or rational inverse.
  function basis(cols,d){
    const C=cols.map(x=>x.slice());
    for(let k=0;k<d;k++){
      const i=C.findIndex((v,i)=>i>=k&&v[k]!==0n);
      assert(i>=0,"rank"); [C[i],C[k]]=[C[k],C[i]];
      for(let j=k+1;j<C.length;j++){
        while(C[j][k]!==0n){
          const q=C[k][k]/C[j][k];
          C[k]=C[k].map((x,i)=>x-q*C[j][i]);
          [C[k],C[j]]=[C[j],C[k]];
        }
      }
      if(C[k][k]<0n) C[k]=C[k].map(x=>-x);
    }
    assert(C.slice(d).every(v=>v.every(x=>x===0n)),"tail of reduced columns");
    return C.slice(0,d);
  }
  function inL(v,B){
    let w=v.slice();
    for(let k=0;k<B.length;k++){
      if(w[k]%B[k][k]!==0n)return false;
      const q=w[k]/B[k][k]; w=w.map((x,i)=>x-q*B[k][i]);
    }
    return w.every(x=>x===0n);
  }
  const hist={};let gaps=0;
  const exceptions=new Set(["5,7,8,10","5,7,9,10","6,8,9"]);
  for(const {small,d,c} of rows){
    const key=small.join(",");assert(expected.delete(key),"row "+key);
    assert(c.length===d&&c[0]!==0n,"polynomial rank");
    const S=n=>n===0||n>=12||small.includes(n);
    const v=[[1n,...Array(d-1).fill(0n)]];
    for(let n=1;n<=11+d;n++){
      const u=v[n-1];v.push(c.map((x,i)=>(i===0?0n:u[i-1])-x*u[d-1]));
    }
    const B=basis(v.filter((_,n)=>S(n)),d);
    for(let n=1;n<=11;n++)if(!S(n)){assert(!inL(v[n],B),"gap "+key+" "+n);gaps++}
    let lower=2;
    for(let t=1;t<=11;t++){
      let run=0,prefix=0n;
      for(let n=0;t*n<=11;n++){
        if(S(t*n)){run++;if(n>0)prefix=gcd(prefix,BigInt(n))}
        else {
          lower=Math.max(lower,run+1);run=0;
          // Independent stronger dimension-2 lower bound.
          if(prefix>0n&&BigInt(n)%prefix===0n)lower=Math.max(lower,3);
        }
      }
    }
    if(exceptions.has(key))lower=Math.max(lower,4);
    assert(lower===d,"lower "+key+" "+lower+" "+d);
    hist[d]=(hist[d]||0)+1;
  }
  assert(expected.size===0,"missing rows");
  // Integer polynomial identities in Z[a,b,c], monomial-exponent key triples.
  const mon=(i,j,k,n=1n)=>new Map([[i+","+j+","+k,n]]);
  const add=(...ps)=>{const r=new Map();for(const p of ps)for(const [k,v] of p){
    const w=(r.get(k)||0n)+v;if(w)r.set(k,w);else r.delete(k);
  }return r};
  const neg=p=>new Map([...p].map(([k,v])=>[k,-v]));
  const mul=(p,q)=>add(...[...p].flatMap(([k,v])=>[...q].map(([l,w])=>{
    const u=k.split(",").map(Number),z=l.split(",").map(Number);
    return mon(...u.map((x,i)=>x+z[i]),v*w);
  })));
  const eq=(p,q)=>add(p,neg(q)).size===0;
  const a=mon(1,0,0),b=mon(0,1,0),c=mon(0,0,1),one=mon(0,0,0),zero=new Map();
  const pow=[ [one,zero,zero] ];
  for(let n=1;n<=13;n++){
    const [x,y,z]=pow[n-1];pow.push([neg(mul(a,z)),add(x,neg(mul(b,z))),add(y,neg(mul(c,z)))]);
  }
  const t=(i,j,k,n)=>mon(i,j,k,BigInt(n));
  const linear=(pairs,coord)=>add(...pairs.map(([p,n])=>mul(p,pow[n][coord])));
  const f1=[[t(2,0,0,-1),5],[add(t(0,2,0,1),t(1,0,1,-1)),7],
    [add(t(0,1,1,1),t(1,0,0,-2)),8],[neg(c),10]];
  const f2=[[t(2,0,0,1),5],[add(t(1,0,1,2),t(0,2,0,-1)),7],
    [add(t(0,0,2,1),t(0,1,0,-2)),9]];
  for(const j of [1,2]){
    assert(eq(pow[11][j],linear(f1,j)),"cubic identity 1");
    assert(eq(pow[11][j],linear(f2,j)),"cubic identity 2");
  }
  const det=(i,j)=>add(mul(pow[i][1],pow[j][2]),neg(mul(pow[i][2],pow[j][1])));
  const factor=mul(add(a,neg(mul(b,c))),add(t(2,1,0,2),t(2,0,2,3),t(1,2,1,-4),t(0,4,0,1)));
  assert(eq(det(6,8),factor),"determinant factor");
  for(const P of [det(6,11),det(8,11)]) for(const key of P.keys()){
    const [i,j,k]=key.split(",").map(Number);
    assert(i+2*j+k-5>=1&&i+j-3>=0&&2*i+4*j+k-9>=1,"valuation support "+key);
  }
  return {semigroups:rows.length,gaps,hist,identities:2,determinants:3};
}
if(typeof require!=="undefined"&&typeof module!=="undefined"&&require.main===module){
  console.log(checkTable(require("fs").readFileSync(process.argv[2]||"table11.txt","utf8")));
}

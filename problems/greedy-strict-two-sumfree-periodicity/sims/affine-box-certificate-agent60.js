// Exact finite reduction certificate for the theorem in ../im-results/affine-box-periodicity-agent60.md.
// Run: node affine-box-certificate-agent60.js
function certificate(){
  // Exact integer arithmetic, with bounds checked before conversion to BigInt.
  const A=(a=0,b=0)=>[a,b], H=A(1), F=A(1), C=x=>typeof x==="number"?A(0,x):x;
  const add=(...xs)=>xs.map(C).reduce((u,v)=>A(u[0]+v[0],u[1]+v[1]),A());
  const mul=(x,k)=>A(C(x)[0]*k,C(x)[1]*k), ev=(x,t)=>x[0]*t+x[1];
  const rect=(...xs)=>xs.map(C);
  function boxes(o){
    const d=o===0?-1:-3;
    const P=[rect(1,1,0,0),rect(add(mul(H,2),1),add(mul(H,4),1),o,add(F,o-1)),
      rect(add(mul(H,4),4),add(mul(H,4),4),2*o-2,2*o-1),
      rect(add(mul(H,4),6),add(mul(H,6),2),d,d)];
    const R=[rect(1,add(mul(H,2),-3),0,0),rect(add(mul(H,2),-1),add(mul(H,2),-1),0,1),
      rect(add(mul(H,2),1),add(mul(H,2),1),o,add(F,o-2)),
      rect(add(mul(H,2),3),add(mul(H,4),-1),o,add(F,o-1)),
      rect(add(mul(H,4),1),add(mul(H,4),1),o===0?1:0,add(F,o===0?-1:-3)),P[2],P[3]];
    return P.concat(...[1,2,3,4].map(j=>R.map(([a,b,c,e])=>rect(add(a,mul(add(mul(H,6),3),j)),add(b,mul(add(mul(H,6),3),j)),add(c,j*d),add(e,j*d)))));
  }
  function sums(B){
    const out=[];
    for(let i=0;i<B.length;i++){
      const [a,b,c,d]=B[i];
      out.push(rect(add(mul(a,2),2),add(mul(b,2),-2),mul(c,2),mul(d,2)),
        rect(mul(a,2),mul(a,2),add(mul(c,2),1),add(mul(d,2),-1)),
        rect(mul(b,2),mul(b,2),add(mul(c,2),1),add(mul(d,2),-1)));
      for(let j=0;j<i;j++){const [e,f,g,h]=B[j];out.push(rect(add(a,e),add(b,f),add(c,g),add(d,h)));}
    }
    return out;
  }
  function endpoints(o,fmin){
    const B=boxes(o),Q=new Map(),R=new Map();
    const put=(M,...xs)=>xs.forEach(x=>M.set(x.join(","),x));
    const cut=(q,p)=>{if(q[0]%2!==0)throw Error("odd slope");return A(q[0]/2,Math.ceil((q[1]-p)/2));};
    const carries=(l,u)=>[l[0]+Math.min(0,Math.floor(l[1]/fmin)),u[0]+Math.max(0,Math.floor(u[1]/fmin))];
    put(R,A(),F);
    for(const [a,b,c,d] of B.concat(sums(B))){
      for(const p of [0,1])put(Q,cut(a,p),cut(add(b,2),p));
      put(R,c,add(d,1));
      const [lo,hi]=carries(c,d);
      for(let j=lo;j<=hi;j++){
        const p=((a[1]+j)%2+2)%2;
        put(Q,cut(add(a,j),p),cut(add(b,j,2),p));
        put(R,add(c,mul(F,-j)),add(d,mul(F,-j),1));
      }
    }
    for(const [a,c] of [[add(mul(H,2),1),A(0,o)],[add(mul(H,30),15),A(0,5*(o===0?-1:-3))]]){
      const [lo,hi]=carries(c,c);
      for(let j=lo;j<=hi;j++){
        for(const p of [0,1])put(Q,cut(add(a,j),p),cut(add(a,j,1),p));
        put(R,add(c,mul(F,-j)),add(c,mul(F,-j),1));
      }
    }
    return [[...Q.values()],[...R.values()]];
  }
  function bound(E,t){
    for(let i=0;i<E.length;i++)for(let j=0;j<i;j++){
      const [a,b]=E[i],[c,d]=E[j];
      if(a!==c)t=Math.max(t,Math.floor((d-b)/(a-c))+1);
    }
    return t;
  }
  function check(h,f,o){
    const g=(2*h+1)*f+o,m=3*g-(o===0?1:0),N=5*m, S=[];
    for(const B of boxes(o)){
      const [a,b]=B.slice(0,2).map(x=>ev(x,h)),[c,d]=B.slice(2).map(x=>ev(x,f));
      for(let q=a;q<=b;q+=2)for(let r=c;r<=d;r++)S.push(q*f+r);
    }
    S.sort((a,b)=>a-b);
    if(S[0]!==f||S[1]!==g||S[S.length-1]>=N||new Set(S).size!==S.length)throw Error("seed/range/disjointness");
    let chosen=0n,bad=0n;
    const mask=(1n<<BigInt(N))-1n;
    for(const n of S){bad|=(chosen<<BigInt(n))&mask;chosen|=1n<<BigInt(n);}
    const domain=mask^((1n<<BigInt(g+1))-1n);
    if(((chosen^bad^mask)&domain)!==0n)throw Error("partition failure "+[h,f,o]);
  }
  const out=[];
  for(const [o,hmin] of [[0,1],[-1,2]]){
    const [Q,R]=endpoints(o,4),hm=bound(Q,hmin),fm=bound(R,4);
    for(let h=hmin;h<=hm;h++)for(let f=4;f<=fm;f++)check(h,f,o);
    out.push({offset:o,qEndpoints:Q.length,rEndpoints:R.length,hBound:hm,fBound:fm,cases:(hm-hmin+1)*(fm-3)});
  }
  return out;
}
console.log(JSON.stringify(certificate(),null,2));

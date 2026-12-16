// Exact rational Taylor and endpoint-moment inversion diagnostics. Run: node check_affine_rigidity_agent12.js
// No dependencies; all acceptance arithmetic uses BigInt rational numbers.
function audit() {
  "use strict";
  const abs=x=>x<0n?-x:x;
  const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t}return a};
  const Q=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero denominator");if(d<0n){n=-n;d=-d}const g=gcd(n,d);return [n/g,d/g]};
  const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
  const neg=a=>[-a[0],a[1]], sub=(a,b)=>add(a,neg(b)), mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]), div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]);
  const pow=(a,k)=>k<0?pow(div(Q(1),a),-k):Q(a[0]**BigInt(k),a[1]**BigInt(k));
  const eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];
  const Z=Q(0), O=Q(1);
  function assert(c,msg){if(!c)throw Error(msg)}
  function fact(n){let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a}
  function choose(n,k){return k<0||k>n?0n:fact(n)/(fact(k)*fact(n-k))}
  const at=(p,k)=>p[k]??Z;
  function trim(p){while(p.length>1&&p.at(-1)[0]===0n)p.pop();return p}
  function pa(p,q){return trim(Array.from({length:Math.max(p.length,q.length)},(_,k)=>add(at(p,k),at(q,k))))}
  function ps(p,c){return trim(p.map(x=>mul(x,c)))}
  function pm(p,q,K=Infinity){let R=Array.from({length:Math.min(K+1,p.length+q.length-1)},()=>Z);for(let i=0;i<p.length;i++)for(let j=0;j<q.length&&i+j<R.length;j++)R[i+j]=add(R[i+j],mul(p[i],q[j]));return trim(R)}
  function pp(p,k,K=Infinity){let r=[O];while(k--)r=pm(r,p,K);return r}
  const mon=(k,a=O)=>[...Array.from({length:k},()=>Z),a];
  function log(p,K){assert(eq(at(p,0),O),"log unit");const d=pa(p,[neg(O)]);let r=[Z],v=[O];for(let i=1;i<=K;i++){v=pm(v,d,K);r=pa(r,ps(v,Q(i%2?1:-1,i)))}return r}
  function inv(p,K){assert(at(p,0)[0]!==0n,"inv unit");const r=[div(O,p[0])];for(let k=1;k<=K;k++){let s=Z;for(let j=1;j<=k;j++)s=add(s,mul(at(p,j),r[k-j]));r.push(neg(div(s,p[0])))}return r}
  function compose(p,q,K=Infinity){let r=[Z];for(let i=p.length-1;i>=0;i--)r=pa(pm(r,q,K),[p[i]]);return r}
  function fl(l){return Array.from({length:l},(_,j)=>(j+l)%2===1?Q(choose(l,j),2n**BigInt(l-1)):Z)}
  const K=9, d=K+1;
  let y=[O],coef=O;
  for(let k=1;k<=d;k++){coef=mul(coef,Q(2*k-3,2*k));y.push(coef)}
  assert(eq(y[1],Q(-1,2))&&eq(y[2],Q(-1,8))&&eq(y[3],Q(-1,16)),"sqrt");
  const u=ps(pa([O],y),Q(1,2)), t=pm(pa([O],ps(y,Q(-1))),inv(pa([O],y),d),d);
  const lu=log(u,d), lz=log([O,Q(-1)],d);
  const ll=Array.from({length:d+1},(_,l)=>l>=2?log(pa([O],ps(pp(t,l,d),Q(l%2?1:-1))),d):[Z]);
  for(let p=2;p<=d;p++){assert(eq(at(ll[p],p),Q(p%2?1:-1,4n**BigInt(p))),"diagonal");for(let j=0;j<p;j++)assert(eq(at(ll[p],j),Z),"triangular zero")}
  let diag=0,poly=0,model=0,stages=0;
  // Independently check the local logarithms by direct composition of the actual F_l polynomials.
  for(let l=2;l<=20;l++){
    const direct=log(compose(fl(l),y,d),d),via=pa(ps(lu,Q(l)),ll[l]??[Z]);
    for(let k=0;k<=d;k++){assert(eq(at(direct,k),at(via,k)),`local log ${l},${k}`);poly++}
  }
  for(let l=2;l<=30;l++)for(let j=0;j<=12;j++){
    const yy=Q(j,12), U=mul(Q(1,2),add(O,yy)), V=mul(Q(1,2),sub(O,yy));
    const F=add(pow(U,l),mul(Q(l%2?1:-1),pow(V,l)));
    const R=pow(add(pow(U,2),pow(V,2)),l);
    const delta=sub(R,pow(F,2));
    assert(delta[0]>=0n,"uniform localization squared");
    diag++;
  }
  function gcoeff(Ms,Mi,cs,ci,e){
    let A=ps(lu,Ms), B=pa(ps(lu,Mi),ps(lz,Q(e-1,2)));
    for(let l=2;l<=d;l++){A=pa(A,ps(ll[l],cs[l]??Z));B=pa(B,ps(ll[l],ci[l]??Z))}
    return [A,B];
  }
  function integ(p,j,A){let s=Z;for(let i=0;i<p.length;i++)s=add(s,mul(p[i],Q(fact(i+j))&&div(Q(fact(i+j)),mul(Q(2),pow(A,i+j+1)))));return s}
  function exactLaurent(poly,a,b,j,order,factor){
    // Moment expression factor*sum_i poly_i/(a n+b+i+1).
    const r=order+j;let s=Z;
    for(let i=0;i<poly.length;i++)s=add(s,mul(poly[i],div(pow(neg(add(b,Q(i+1))),r),pow(a,r+1))));
    return mul(factor,s);
  }
  function verifyModel(tail,sl,b0,kind){
    let fixed=[O],mass=0,e=0;const cs=[],ci=[];
    for(const l of tail){fixed=pm(fixed,fl(l));mass+=l;e^=l%2===0?1:0;ci[l]=add(ci[l]??Z,O)}
    let Ms,Mi;
    if(kind==="long"){Ms=sl;Mi=Q(mass+b0);e^=b0%2===0?1:0}
    else {Ms=mul(Q(2),sl);Mi=Q(mass+2*b0);e^=b0%2;cs[2]=sl;ci[2]=add(ci[2]??Z,Q(b0))}
    const [GA,GB]=gcoeff(Ms,Mi,cs,ci,e);
    const R=[0,1].map(j=>{
      let p=pm(pm(fixed,mon(e)),pp([O,Z,Q(-1)],j));
      if(kind==="long")p=compose(p,[Q(-1),Q(2)]);
      return Array.from({length:K+1},(_,r)=>exactLaurent(p,sl,Q(b0),j,r,Q(kind==="long"?2:1)));
    });
    let A=div(O,mul(Q(2),R[0][0]));
    assert(eq(A,neg(at(GA,1))),"leading rate");
    assert(eq(R[1][0],div(O,mul(Q(2),pow(A,2)))),"second leading rate");
    const aa=[Z,neg(A)],bb=[Z];
    for(let r=1;r<=K;r++){
      // Exponential coefficient at order r, omitting the new p_r.
      const E=[[O]],P=[null];
      for(let i=1;i<r;i++)P[i]=pa(mon(i,bb[i]),mon(i+1,aa[i+1]));
      for(let k=1;k<=r;k++){let v=[Z];for(let i=1;i<=Math.min(k,r-1);i++)v=pa(v,ps(pm(P[i],E[k-i]),Q(i)));E.push(ps(v,Q(1,k)))}
      const C=[sub(R[0][r],integ(E[r],0,A)),sub(R[1][r],integ(E[r],1,A))];
      const m00=integ(mon(r),0,A),m01=integ(mon(r+1),0,A),m10=integ(mon(r),1,A),m11=integ(mon(r+1),1,A);
      const det=sub(mul(m00,m11),mul(m01,m10));
      assert(eq(det,div(Q(fact(r)*fact(r+1)),mul(Q(4),pow(A,2*r+4)))),"moment determinant");
      bb[r]=div(sub(mul(C[0],m11),mul(C[1],m01)),det);
      aa[r+1]=div(sub(mul(m00,C[1]),mul(m10,C[0])),det);
      assert(eq(bb[r],at(GB,r)),`intercept ${kind} r=${r} tail=${tail} b0=${b0}`);
      assert(eq(aa[r+1],at(GA,r+1)),`slope ${kind} r=${r} tail=${tail}`);
      stages++;
    }
    // Exact triangular recovery of all fixed-length slopes and intercepts <=K.
    const ms=mul(Q(-4),aa[1]), mi=mul(Q(-4),sub(bb[1],Q(1-e,2)));
    assert(eq(ms,Ms)&&eq(mi,Mi),"mass recovery");
    let knownA=ps(lu,ms),knownB=pa(ps(lu,mi),ps(lz,Q(e-1,2)));
    for(let l=2;l<=K;l++){
      let a=div(sub(aa[l],at(knownA,l)),at(ll[l],l));
      let b=div(sub(bb[l],at(knownB,l)),at(ll[l],l));
      assert(eq(a,cs[l]??Z)&&eq(b,ci[l]??Z),`multiplicity recovery ${l}`);
      knownA=pa(knownA,ps(ll[l],a));knownB=pa(knownB,ps(ll[l],b));
    }
    model++;
  }
  const tails=[[],[2],[3],[4],[2,3],[3,3,4],[2,2,5],[6,7],[2,3,4,5]];
  for(let i=0;i<tails.length;i++){
    for(let b=0;b<4;b++){
      verifyModel(tails[i],Q(1+(i%3),5),3+b,"long");
      verifyModel(tails[i],Q(1+(i%2),5),b,"transposition");
    }
  }
  return {localLogIdentities:poly,localizationChecks:diag,exactModelFamilies:model,inversionStages:stages,maxOrder:K,status:"PASS"};
}
console.log(JSON.stringify(audit(), null, 2));

// Run: node certificates/near-universal-director.js
// Exact small integer arithmetic; analytic geometry is in the companion manuscript.
function verify(log) {
  const assert = (x, msg) => { if (!x) throw Error(msg); };
  const B2 = n => n < 2 ? 0 : n*(n-1)/2;
  const B3 = n => n < 3 ? 0 : n*(n-1)*(n-2)/6;
  const d = C => { let j=1; while(B3(j+3)<=C) ++j; return j; };
  const R = (q,C,k) => q-k-d(C)+1;
  function cross(q,u,v,a,b,A,B) {
    for(let s=2;s<=a-B+1;s++)
      for(let t=Math.max(0,2*A-b);t<=b-A+1;t++) {
        if(s*u+t*v>(q-2)*Math.min(u,v)) continue;
        if(s*Math.max(0,A-t)>b-t || t*Math.max(0,B-s)>a-s) continue;
        return true;
      }
    return false;
  }
  function triple(a,b,E) {
    const z=Math.floor(E/a), j=E-a*z;
    return (a-j)*B3(z)+j*B3(z+1)>2*B3(b);
  }
  function profiles(q,C,r,k=0,weighted=true) {
    let count=0; const fail=[];
    for(let u=3;2*u<q;u++) {
      const v=q-u;
      for(let a=r;a*u+r*v<=C;a++)
        for(let b=r;a*u+b*v<=C;b++) {
          const W=C-a*u-b*v;
          const A=weighted?Math.max(r,q-k-Math.floor(W/3)-(q%u?0:Math.floor((a-1)/(q/u-1)))):r;
          const B=weighted?Math.max(r,q-k-Math.floor(W/u)):r;
          const E=Math.max(a*A,b*B);
          if(E>q*Math.min(a,b)||A>b||B>a)continue;
          count++;
          if((cross(q,u,v,a,b,A,B)||!triple(a,b,E)) &&
             (cross(q,v,u,b,a,B,A)||!triple(b,a,E)))fail.push([u,a,b]);
        }
    }
    return {count,fail};
  }
  const qs=[16,17,19,23,25,27,29,31,32,37];
  for(const q of qs) {
    const C=q*(q-1), r=R(q,C,0), p=profiles(q,C,r);
    for(const [u,a,b] of p.fail) {
      if(q===16) assert((u===3&&b>=12)||(u===4&&b>=11)||(u===5&&b>=12),"q16 unexpected profile");
      else assert(q%2===1&&u===3&&b>=q-3,"unexpected odd profile");
      const L=Math.floor((C-b*(q-u))/u);
      assert(L<2*q && b*B3(q)>2*B3(L),"heavy triple test");
      if(u===5)assert(2*(q-u)+u*(2*q-L)>(q-2)*u,"weight-five cross test");
      if(u===3)assert(2*(q-u)+u*(1+Math.ceil(q/u))>(q-2)*u,"weight-three group test");
      if(u===4)assert(q===16&&3*(q-u)+u*(1+Math.ceil(q/u))===(q-2)*u,"weight-four equality");
    }
    if(q%2===1)assert(R(q,C-q*r,1)>(C-q*r)/q,"odd residual mass");
    log("initial",q,r,p.count,p.fail.length);
  }
  const p=profiles(32,752,17,1,false);
  assert(!p.fail.length,"q32 residual nonhalf"); log("q32 residual",p.count);
  for(let n=17;n<=62;n++){
    const D=Math.max(16,n-30);
    assert(D*B2(D-4)>2*B2(n-D-1),"q32 six-plane");
    for(let s=6;s<=Math.min(14,n);s++)assert(s*(D-s+2)>n,"q32 large plane");
  }
  for(const [q,C,k,r] of [[16,128,1,8],[16,64,2,9],[32,480,1,19],[32,176,2,22],[32,752,1,17],[32,208,2,22],[32,480,2,18],[32,192,3,21]])assert(R(q,C,k)===r,"residual degree");
  for(const [q,C,k] of [[16,64,2],[32,176,2],[32,208,2],[32,192,3]])assert(q*(R(q,C,k)+1)/2>C,"terminal residual mass");
  log("PASS");
}
verify(console.log);

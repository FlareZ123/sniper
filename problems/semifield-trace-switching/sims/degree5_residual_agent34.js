// Exact finite-field direct replay of degree-five residual quadratics.
// node degree5_residual_agent34.js [q ...]
function run(q){
  const assert=(b,msg)=>{if(!b)throw Error(msg||"assertion failed")};
  const p=Array.from({length:q-1},(_,i)=>i+2).find(x=>q%x===0);
  let e=0,t=q;while(t>1){assert(t%p===0);t/=p;e++}
  const ds=(a,n,b)=>Array.from({length:n},(_,i)=>Math.floor(a/b**i)%b);
  const enc=(a,b)=>a.reduce((s,x,i)=>s+x*b**i,0);
  const mod={4:[1,1],8:[1,1,0],9:[1,0]}[q];
  const bd=Array.from({length:q},(_,a)=>ds(a,e,p));
  const A=Array.from({length:q},(_,a)=>Array.from({length:q},(_,b)=>enc(bd[a].map((x,i)=>(x+bd[b][i])%p),p)));
  const M=Array.from({length:q},(_,a)=>Array.from({length:q},(_,b)=>{
    if(e===1)return a*b%p;
    const c=Array(2*e-1).fill(0);
    for(let i=0;i<e;i++)for(let j=0;j<e;j++)c[i+j]=(c[i+j]+bd[a][i]*bd[b][j])%p;
    for(let k=2*e-2;k>=e;k--)for(let j=0;j<e;j++)c[k-e+j]=(c[k-e+j]-c[k]*mod[j]+p*p)%p;
    return enc(c.slice(0,e),p);
  }));
  const neg=A.map(row=>row.indexOf(0)),inv=M.map(row=>row.indexOf(1));
  assert(neg.every(x=>x>=0)&&inv.slice(1).every(x=>x>=0),"base field");
  const a=(x,y)=>A[x][y],s=(x,y)=>A[x][neg[y]],m=(x,y)=>M[x][y];
  const sm=n=>n%p;
  const powb=(x,n)=>{let r=1;while(n){if(n%2)r=m(r,x);x=m(x,x);n=Math.floor(n/2)}return r};
  const ev=(f,x)=>f.reduceRight((r,c)=>a(m(r,x),c),0);
  const rng=Array.from({length:q},(_,i)=>i);
  const quads=[];for(const c of rng)for(const b of rng)if(rng.every(x=>ev([c,b,1],x)))quads.push([c,b,1]);
  const rem=(f,g)=>{const c=f.slice(),d=g.length-1;for(let i=c.length-1;i>=d;i--)for(let j=0;j<d;j++)c[i-d+j]=s(c[i-d+j],m(c[i],g[j]));return c.slice(0,d)};
  const Q=q**5,N=(Q-1)/(q-1);
  let f0;for(let i=1;i<Q;i++){const f=[...ds(i,5,q),1];if(f[0]&&rng.every(x=>ev(f,x))&&quads.every(g=>rem(f,g).some(Boolean))){f0=f;break}}
  assert(f0,"irreducible modulus");
  const kd=Array.from({length:Q},(_,i)=>ds(i,5,q));
  const qp=Array.from({length:5},(_,i)=>q**i);
  const slowmul=(x,y)=>{const c=Array(9).fill(0);for(let i=0;i<5;i++)if(kd[x][i])for(let j=0;j<5;j++)if(kd[y][j])c[i+j]=a(c[i+j],m(kd[x][i],kd[y][j]));for(let k=8;k>=5;k--)if(c[k])for(let j=0;j<5;j++)c[k-5+j]=s(c[k-5+j],m(c[k],f0[j]));return enc(c.slice(0,5),q)};
  const powk=(x,n)=>{let r=1;while(n){if(n%2)r=slowmul(r,x);x=slowmul(x,x);n=Math.floor(n/2)}return r};
  const factors=[];let d=2,v=Q-1;while(d*d<=v){if(v%d===0){factors.push(d);while(v%d===0)v/=d}d++}if(v>1)factors.push(v);
  let gen=2;while(gen<Q&&!factors.every(d=>powk(gen,(Q-1)/d)!==1))gen++;assert(gen<Q,"primitive element");
  const log=new Int32Array(Q).fill(-1),ex=new Int32Array(Q-1);let x=1;
  for(let i=0;i<Q-1;i++){assert(log[x]===-1);log[x]=i;ex[i]=x;x=slowmul(x,gen)}assert(x===1);
  const km=(x,y)=>x&&y?ex[(log[x]+log[y])%(Q-1)]:0;
  const ka=(x,y)=>{if(p===2)return x^y;let r=0;for(let i=0;i<5;i++)r+=A[kd[x][i]][kd[y][i]]*qp[i];return r};
  const kp=(x,n)=>x?ex[(log[x]*n)%(Q-1)]:0;
  const coeff=w=>{let f=[1],x=w;for(let k=0;k<5;k++){const g=Array(f.length+1).fill(0);for(let i=0;i<f.length;i++){g[i]=ka(g[i],km(neg[1],km(x,f[i])));g[i+1]=ka(g[i+1],f[i])}f=g;x=kp(x,q)}assert(f.every(c=>c<q));return f.slice(0,5).reverse()};
  const plane=(w,b)=>{const S=new Set([0]);for(const c of rng)S.add(log[ka(w,c)]%N);for(const d of rng)for(const c of rng)S.add(log[ka(b,ka(km(w,d),c))]%N);assert(S.size===q*q+q+1);return S};
  const direct=(w,u,v)=>{const V=plane(w,v);let n=-1;for(const x of plane(w,u))if(V.has((N-x)%N))n++;return n};
  const roots=(c2,c1,c0)=>{assert(c2||c1||c0,"zero residual");return [c2?2:c1?1:0,rng.filter(r=>!ev([c0,c1,c2],r)).length]};
  const special={},other={},seen=new Uint8Array(Q);let nseen=0,tests=0;
  const bump=(H,k)=>H[k]=(H[k]||0)+5;
  for(let w=q;w<Q;w++){
    if(seen[w])continue;let x=w;for(let k=0;k<5;k++){assert(!seen[x]);seen[x]=1;nseen++;x=kp(x,q)}assert(x===w);
    const [A0,B,C,D,E]=coeff(w),w2=km(w,w),w3=km(w,w2);
    for(const z of rng){
      const u=s(A0,z),v0=s(B,m(u,z));
      const c1=a(s(m(u,u),m(sm(2),m(u,z))),B);
      const c0=s(s(m(u,C),m(m(u,u),v0)),D);
      const got=roots(neg[1],c1,c0);assert(direct(w,w2,ka(w3,km(z,w2)))===got[1],JSON.stringify({q,w,z,got,kind:"special"}));bump(special,got);tests++;
    }
    if(p===2){
      const h=a(1,A0),T=a(B,m(h,A0)),R=a(C,m(h,B)),W=a(D,m(h,C)),Z=a(E,m(h,D));
      const got=roots(a(T,1),a(m(T,T),R),a(m(T,W),Z));assert(direct(w,w3,ka(w3,w2))===got[1],JSON.stringify({q,w,got,kind:"even"}));bump(other,got);tests++;
    }else{
      const wi=kp(w,Q-2);
      for(let z=1;z<q;z++){
        const h=m(neg[m(z,z)],inv[E]),S=a(A0,h),T=a(B,m(h,A0)),U=a(C,m(h,B)),delta=m(a(m(h,D),E),inv[z]);
        const got=roots(S,m(sm(4),delta),s(s(m(sm(4),m(S,T)),powb(S,3)),m(sm(8),U)));
        assert(direct(w,ka(w2,km(z,wi)),ka(w2,km(neg[z],wi)))===got[1],JSON.stringify({q,w,z,got,kind:"odd"}));bump(other,got);tests++;
      }
    }
  }
  assert(nseen===Q-q);
  const scale=(H,n,d)=>{for(const k in H){assert(H[k]*n%d===0);H[k]=H[k]*n/d}};
  scale(special,2,q*(q-1));scale(other,1,p===2?1:q-1);
  const L=(q+1)*(q*q+1),Np=(Q+1)/(q+1),g=(q-1)%5===0?5:1,gp=(q+1)%5===0?5:1;
  const sum=H=>Object.values(H).reduce((a,b)=>a+b,0),get=(H,k)=>H[k]||0;
  assert(sum(special)===2*q*L&&sum(other)===Q-q);
  assert(Object.entries(special).reduce((s,[k,v])=>s+Number(k.split(",")[1])*v,0)===N+Np-g-gp+2*L-2*(p===5));
  if(p===2){
    const eps=q%5===1||q%5===4?1:-1;
    assert(get(special,"2,0")===q**4-q*q-1+eps);
    assert(get(special,"2,1")===2*L);
    assert(get(special,"2,2")===q**4+q*q-1-eps);
    assert(get(other,"2,1")===q**4-q**3+eps*(q*q+q)-2);
    assert(get(other,"1,1")+get(other,"0,0")===q**4+q*q-1-eps);
    assert(get(other,"0,0")===q**3-eps*q);
  }
  return {q,extensionModulus:f0,orbits:(Q-q)/5,exactDirectTests:tests,special,other,PASS:true};
}
if (typeof process !== "undefined") for (const q of (process.argv.length>2?process.argv.slice(2).map(Number):[2,3,4,5,7,8,9,11])) console.log(JSON.stringify(run(q)));

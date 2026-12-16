// Agent4: exact finite diagnostic for planar-quadratic-clock-agent4.md.
function diagnostic() {
  let checks=0, genealogyCases=0, momentCases=0, energyCases=0, signCases=0;
  function assert(x,msg) {if(!x)throw Error(msg);checks++}
  function perms(xs){if(!xs.length)return [[]];return xs.flatMap((x,i)=>perms(xs.slice(0,i).concat(xs.slice(i+1))).map(p=>[x,...p]))}
  // Literal forward copying; test the complete joint conditional composition/injection law.
  for(const m of [2,3,4]){
    let counts=new Map([[Array.from({length:m},(_,i)=>i).join(","),1]]);
    for(let n=0;n<=4;n++){
      const byK=new Map();
      for(const [key,c] of counts){
        const x=key.split(",").map(Number), labels=[...new Set(x)], k=labels.length;
        if(!byK.has(k))byK.set(k,new Map());
        const out=byK.get(k);
        for(const a of perms(labels)){
          const sizes=a.map(i=>x.filter(j=>j===i).length);
          const z=sizes.join(",")+"|"+a.join(",");
          out.set(z,(out.get(z)||0)+c);
        }
      }
      for(const [k,out] of byK){
        const choose=(n,r)=>{let x=1;for(let i=1;i<=r;i++)x=x*(n-i+1)/i;return x};
        let injections=1;for(let i=0;i<k;i++)injections*=m-i;
        assert(out.size===choose(m-1,k-1)*injections,"missing conditional support");
        const values=[...out.values()];assert(values.every(v=>v===values[0]),"nonuniform composition/injection");genealogyCases+=out.size;
      }
      const next=new Map();
      for(const [key,c] of counts){
        const x=key.split(",").map(Number);
        for(let i=0;i<m;i++)for(let j=0;j<m;j++)if(i!==j){
          const y=x.slice();y[j]=x[i];const z=y.join(",");
          next.set(z,(next.get(z)||0)+c);
        }
      }
      counts=next;
    }
  }
  // Rational expected drift of a single source and target. All identities cleared of denominators.
  for(let n=1;n<=12;n++)for(let z=-n;z<=n;z+=2){
    const cplus=(n+z)/2,cminus=(n-z)/2;
    if(n===1){assert(z*z===1,"singleton removal");energyCases++}
    else{
      // E[(z-X)^2/(n-1)-z²/n] =
      // -z²/n² + (1-z²/n²)/(n-1).
      const lhs=n*(cplus*(z-1)**2+cminus*(z+1)**2)-n*(n-1)*z*z;
      const rhs=n*n- n*z*z;
      assert(lhs===rhs,"removal drift");energyCases++;
    }
    for(let q=0;q<=12;q++)for(let w=-q;w<=q;w+=2)for(const sigma of [-1,1]){
      if(q===0){assert(w===0,"empty group");energyCases++;continue}
      // multiply the addition formula by n q²(q+1)
      const lhs=q*q*(cplus*(w+sigma)**2+cminus*(w-sigma)**2)-n*q*(q+1)*w*w;
      const rhs=-n*(q+1)*w*w+2*sigma*z*w*q*(q+1)+n*q*q+n*w*w-2*sigma*z*w*q;
      assert(lhs===rhs,"addition drift");energyCases++;
    }
  }
  // Test parity-sensitive line kernels and moment identity with exact BigInt.
  const choose=(n,r)=>{let x=1n;for(let i=1;i<=r;i++)x=x*BigInt(n-i+1)/BigInt(i);return x};
  for(let k=1;k<=18;k++)for(let d=-k;d<=k;d+=2)for(let p=1;p<=8;p++){
    let D=BigInt(d), K=BigInt(k), P=BigInt(p);
    let lhs=(K-D)*(D+1n)**(2n*P)+(K+D)*(D-1n)**(2n*P);
    let rhs=2n*(K-2n*P)*D**(2n*P);
    for(let j=1;j<=p;j++)rhs+=2n*K*choose(2*p,2*j)*D**BigInt(2*p-2*j);
    for(let j=1;j<p;j++)rhs-=2n*choose(2*p,2*j+1)*D**BigInt(2*p-2*j);
    assert(lhs===rhs,"moment expansion");momentCases++;
  }
  // Exact conditional laws for all legal clan-size walks of length <=10 at m=8.
  const m=8,C=[1n,1n];for(let p=2;p<=5;p++){
    let sum=0n;for(let j=1;j<=p;j++)sum+=choose(2*p,2*j)*C[p-j];
    C[p]=[BigInt(2*p)**BigInt(p),(sum+BigInt(p-1))/BigInt(p)].reduce((a,b)=>a>b?a:b);
  }
  function visit(k,dist,den,steps){
    let mass=0n;for(const w of dist.values())mass+=w;assert(mass===den,"probability mass");
    for(let p=1;p<=5;p++){
      let moment=0n;
      for(const [d,w] of dist){assert(Math.abs(d)<=k&&(d+k)%2===0,"state feasibility");moment+=w*BigInt(d)**BigInt(2*p)}
      assert(moment<=den*C[p]*BigInt(k)**BigInt(p),"conditional moment bound");momentCases++;
    }
    if(!steps||k===0||k===m)return;
    const next=new Map();
    for(const [d,w] of dist)for(const [e,v] of [[1,k-d],[-1,k+d]])if(v){
      next.set(d+e,(next.get(d+e)||0n)+w*BigInt(v));
    }
    for(const s of [-1,1])visit(k+s,next,den*BigInt(2*k),steps-1);
  }
  visit(1,new Map([[1,1n]]),1n,10);
  // Two possible sign matrices for label difference in (-pi/2,pi/2).
  for(const s of [-1,1]){
    const a=[[1,-s],[s,1]];
    assert(a[0][0]*a[1][0]+a[0][1]*a[1][1]===0,"row orthogonality");
    for(const x of [-3,-2,-1,0,1,2,3])for(const y of [-3,-2,-1,0,1,2,3]){
      const u=a[0][0]*x+a[0][1]*y,v=a[1][0]*x+a[1][1]*y;
      assert(u*u+v*v===2*(x*x+y*y),"sign matrix norm");signCases++;
    }
  }
  return {checks,genealogyCases,energyCases,momentCases,signCases};
}
console.log(JSON.stringify(diagnostic()));

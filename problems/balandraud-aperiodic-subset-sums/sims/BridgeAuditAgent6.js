// Agent 6 independent exact bounded-domain replay of the A50 mixed-odd bridge.
// Node.js, no dependencies. All non-BigInt decision operands are small exact
// integers (< 2^53); isqrt is corrected by integer comparisons. Fractions use
// BigInt. The unbounded tails and group interfaces are proved in the review.
function bridgeAudit() {
  const assert=(x,msg)=>{if(!x)throw Error(JSON.stringify(msg));};
  const F=n=>1+Math.floor((n+1)**2/4), T=n=>n*(n+1)/2;
  const Q=(c,b)=>{c=Math.max(c,0);assert(b>=1,["Q",c,b]);const t=Math.floor(c/b),r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);};
  const div=(a,b)=>Math.floor(a/b),ceil=(a,b)=>Math.floor((a+b-1)/b);
  const isqrt=n=>{assert(n>=0 && Number.isSafeInteger(n),["isqrt",n]);let v=Math.floor(Math.sqrt(n));while((v+1)**2<=n)v++;while(v*v>n)v--;return v;};
  const prime=n=>{if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true;};
  const primes=h=>{const out=[];for(let l=3;l<=h;l+=2)if(h%l===0&&prime(l))out.push(l);return out;};
  const cap=h=>isqrt(4*h-5);
  const origin=(h,credit=h-1)=>isqrt(4*Math.min(h-1,credit)-1)-1;
  const first=(lo,d=1)=>{let j=ceil(lo,d);if(j%2===0)j++;return j*d;};
  const last=(hi,d=1)=>{let j=div(hi,d);if(j%2===0)j--;return j*d;};
  const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a;};
  const step=h=>h%3===0?1:3;
  const payment=(m,h,a,q,z)=>q*F(a)+(h-F(a))*z-F(m);
  const limits=(m,h,a,minM=57,maxM=2*F(m)-2,minq=3)=>{
    return [first(Math.max(minq,ceil(Math.max(minM,F(m-1)+1),h)),step(h)),
      last(Math.min(div(maxM,h),div(F(m)-1,F(a))),step(h))];
  };
  const maxcap=(h,a,adaptive=true)=>{
    let b=Math.min(...primes(h).map(l=>l===3?div(h,3)+1:div(h,l)*cap(l)));
    if(adaptive&&h===5&&a===2)b=2;return b;
  };
  const excess=(m,h,a,threshold)=>primes(h).flatMap(l=>l===3?[[l,h===3&&a>0?0:1]]:m>=threshold*(l-1)?[[l,l-2]]:[]);
  function proj(m,h,a,c,threshold=8,signed=false,adaptive=true){
    const sc=b=>signed?ceil(b,2):b;
    let z=Q(c,sc(maxcap(h,a,adaptive)));
    for(const [l,e] of excess(m,h,a,threshold)){const u=Math.min(c,e),b=div(h,l);z=Math.max(z,Q(c-u,sc(b))+u);if(!signed)z=Math.max(z,Q(c,b+u));}
    return z;
  }
  function poly(h,a,b,d,e,num,den,m0) {
    const A=h*num*num-b*den*den, B=2*b*h*num*den-2*h*num*d*den-2*b*den*den;
    const C=h*d*d*den*den-2*b*h*d*den*den+4*b*den*den*(h*(1+e)+F(a))-5*b*den*den;
    return num*m0>=d*den&&A>=0&&2*A*m0+B>=0&&A*m0*m0+B*m0+C>=0;
  }
  // Common m=100 tail, rather than the author's profile-dependent starts.
  let primeProfiles=0,primeCases=0,primeFeasible=0,primeMin=Infinity;
  for(let h=5;h<=79;h+=2)for(const l of primes(h).filter(l=>l>=5))
  for(let a=0;a<=origin(h);a++)for(let L=cap(l)+1;L<=l;L++){
    const aJ=h===l?a:0;if(F(aJ)>=l)continue;
    let t=1;while(t<=div(L,2)&&t*(L-t)+F(aJ)<l)t++;
    assert(t<=div(L,2)&&aJ+2*t<=cap(l)+1,["depth",h,l,a,L,t]);
    const b=Math.min(div(h,l)*L,h%3===0?div(h,3)+1:h),d=a+2*t;
    assert(poly(h,a,b,d,0,1,1,100),["prime tail",h,l,a,L,t]);
    primeProfiles++;
    for(let m=Math.max(1,aJ+L);m<100;m++){
      primeCases++;const z=Q(m-d,b);let [q0,qhi]=limits(m,h,a);
      q0=first(Math.max(q0,z+1),step(h));
      if(q0<=qhi){primeFeasible++;const p=payment(m,h,a,q0,z);assert(p>=0,["prime payment",m,h,l,a,L,t,q0,z,p]);primeMin=Math.min(primeMin,p);}
    }
  }
  const structural=[];
  for(const kind of ["occupied3","triple3","double3","five","fifth","quarter"]){
    let profiles=0,cases=0,feasible=0,min=Infinity;
    for(let h=3;h<=79;h+=2)for(let a=0;a<=origin(h);a++){
      if(kind==="occupied3"&&(h%3!==0||a===0))continue;
      if(["triple3","double3"].includes(kind)&&(h%3!==0||(h===3&&a!==0)))continue;
      if(kind==="five"&&(h%5!==0||a<2||(h===5&&a!==2)))continue;
      const modes=[];
      let getz,least=10;
      if(kind==="occupied3"){modes.push([h,a,-2,1,1]);getz=m=>Math.max(1,Q(m-a,h)-2);least=Math.max(least,a+2);}
      else if(kind==="triple3"){modes.push([h,a+2,0,1,1]);getz=m=>Q(m-a-2,h);least=Math.max(least,a+3);}
      else if(kind==="double3"){modes.push([2*h/3,a+4,0,1,1]);getz=m=>Q(m-a-4,2*h/3);least=Math.max(least,a+4);}
      else if(kind==="five"){
        const b=Math.min(3*h/5,h%3===0?h/3+1:h);modes.push([b,a+2,0,1,1]);getz=m=>Q(m-a-2,b);least=Math.max(least,5);
      }else{
        const den=kind==="fifth"?5:4,num=den-1,thresh=kind==="fifth"?Infinity:10;
        modes.push([maxcap(h,a),a,0,num,den]);
        for(const [l,e] of excess(100,h,a,thresh))modes.push([h/l,a+e,e,num,den]);
        getz=m=>proj(m,h,a,Math.max(0,m-a-div(m,den)),thresh);
      }
      assert(modes.some(([b,d,e,num,den])=>poly(h,a,b,d,e,num,den,100)),["struct tail",kind,h,a,modes]);
      profiles++;
      for(let m=least;m<100;m++){
        cases++;const z=getz(m);let [q0,qhi]=limits(m,h,a);
        q0=first(Math.max(q0,z+1),step(h));
        if(kind==="five")qhi=Math.min(qhi,div(5*(F(m)-1),3*h));
        if(q0<=qhi){feasible++;const p=payment(m,h,a,q0,z);assert(p>=0,["struct payment",kind,m,h,a,q0,z,p]);min=Math.min(min,p);}
      }
    }
    structural.push({kind,profiles,cases,feasible,min:Number.isFinite(min)?min:null});
  }
  // E9 and stronger 23-term extraction; 24-term relaxed failures are retained.
  let nine16=0,nine23=0,nineMin=Infinity,nine24=[];
  for(const t of [16,23,24])for(let m=47;m<4*t;m++)for(let h=9;3*h<=2*F(m)-2;h+=18)
  for(let a=0;a<=origin(h);a++){
    const c=Math.max(0,m-a-t),e=Math.min(c,1),z=Math.max(Q(c,h/3+1),Q(c-e,h/3)+e);
    let [q0,qhi]=limits(m,h,a,1127);
    q0=first(Math.max(q0,z+1));
    if(q0>qhi)continue;
    const p=payment(m,h,a,q0,z);
    if(t===16){nine16++;assert(p>=0,["16",m,h,a,q0,z,p]);}
    if(t===23){nine23++;nineMin=Math.min(nineMin,p);assert(p>=0,["23",m,h,a,q0,z,p]);}
    if(t===24&&p<0)nine24.push([m,h,a,q0,z,p]);
  }
  for(let a=0;a<=4;a++){const g=Math.max(9-F(a),3);assert(a+2*g<=16&&Math.max(a-1,0)+g-1<=7,["E9",a,g]);}
  // Exact BigInt binomial probabilities; Number conversion is display only.
  function btail(n,t){let c=1n,sum=c;for(let i=1;i<=t;i++){c=c*BigInt(n-i+1)/BigInt(i);sum+=c;}return [sum,1n<<BigInt(n)];}
  const fracAdd=([a,b],[c,d])=>[a*d+b*c,b*d];
  const fracScale=([a,b],n,d=1)=>[a*BigInt(n),b*BigInt(d)];
  const powers=(p,U,start=1)=>{let a=[];for(let j=start;j<=U;j*=p)a.push(j);return a;};
  let rankRows=0,rankMax=[0n,1n],rankArg=[];
  for(let m=47;m<=60;m++){
    const hi=2*F(m)-2,lo=Math.max(1127,F(m-1)+1);
    const tails=[3,5,7].map(p=>{const n=m+1-isqrt(div((m+1)**2,p))-(m%2?1:2);assert(n>=2*(p+3),["rank n",m,p,n]);return btail(n,p+2);});
    for(const R3 of powers(3,m+3,3))for(const R5 of powers(5,div(hi,R3)))for(const R7 of powers(7,div(hi,R3*R5))){
      const P=R3*R5*R7;if(first(ceil(lo,P))*P>hi)continue;
      rankRows++;
      const r=[R3,R5,R7].map((R,i)=>fracScale(tails[i],2*(R-1),[2,4,6][i])).reduce(fracAdd,[0n,1n]);
      assert(r[0]<r[1],["rank",m,R3,R5,R7]);
      if(r[0]*rankMax[1]>rankMax[0]*r[1]){rankMax=r;rankArg=[m,R3,R5,R7];}
    }
  }
  const rankTail=[];
  for(let m=61;m<=65;m++){
    const x=m+1,ns=[div(2*x,5)-1,div(11*x,20)-1,div(3*x,5)-1],ts=[5,7,9],cs=[[m+2,1],[x*x-6,12],[x*x-6,18]];
    const r=ns.map((n,i)=>{assert(n>=3*ts[i]-1,["rank tail",m,i]);return fracScale(btail(n,ts[i]),...cs[i]);}).reduce(fracAdd,[0n,1n]);
    assert(r[0]<r[1],["rank tail",m]);rankTail.push(Number(r[0])/Number(r[1]));
  }
  // Direct finite strong/endpoint check instead of the author's coarse/refined compression.
  const halves=[];
  for(const strong of [true,false]){
    let orderRows=0,occupancyRows=0,feasible=0,min=Infinity,criticalFull=0;
    for(let s=strong?22:32;s<100;s++)for(let m=2*s+(strong?-1:1);m<=2*s+3;m++){
      const lo=Math.max(1127,(s+1)**2,F(m-1)+1),hi=Math.min(2*F(m)-2,strong?Infinity:(s+2)**2-1);
      for(let h=5;h<6*(s+2);h+=2){
        const q0=first(Math.max(9,ceil(lo,h)),step(h)),qhi=last(div(hi,h),step(h));if(q0>qhi)continue;
        orderRows++;
        let A=Math.min(s,origin(h,div(F(m)-1,q0)));if(prime(h))A=Math.min(A,div(isqrt(8*h-15)-1,2));
        for(let a=0;a<=A;a++){
          occupancyRows++;
          const z=proj(m,h,a,s-a,8,true);
          const qmin=first(Math.max(q0,z+1),step(h)),qmax=last(Math.min(qhi,div(F(m)-1,F(a))),step(h));
          if(qmin>qmax)continue;
          if(strong){
            let B=Infinity;
            for(let d=3;d<=h;d+=2)if(h%d===0){
              let r=0;while(2**(r+1)<=d)r++;
              if(a<r)continue;
              B=Math.min(B,h/d*Math.max((d+1)/2,prime(d)?T(r)+1:0,r>=3?r+4:0));
            }
            if(!Number.isFinite(B))continue;
            const C=Math.max(B,F(a),prime(h)?T(a)+1:0,a>=3?a+4:0);
            const margin=z*C-T(s)-1;feasible++;min=Math.min(min,margin);assert(margin>=0,["strong",s,m,h,a,z,C,qmin,qmax]);
          }else{
            feasible++;const margin=2*z-qmax-2;min=Math.min(min,margin);
            assert(margin>=0,["endpoint",s,m,h,a,z,qmin,qmax]);
            // Historical full-direction projection is not needed by three-run closure.
            const k=s+1,M=k*k+k+1;
            if(k%2===1&&M%3===0&&M%h===0&&M>=lo&&M<=hi&&M/h>=13&&M/h<=qmax&&M/h>=q0){criticalFull++;assert(z>=M/h,["critical projection",s,m,h,a,z,M/h]);}
          }
        }
      }
    }
    halves.push({strong,orderRows,occupancyRows,feasible,min,criticalFull});
  }
  // Ternary nonfaithfulness: ordered convex selection and lifted payment.
  function greedy(N,b,t){const v=div(N,b),r=N%b;let result=0;
    for(let i=0;i<b&&t>0;i++){const j=Math.min(t,v+(i<r?1:0));result+=div(j*j,4);t-=j;}
    return result;
  }
  let faithRows=0,faithResidual=0,faithLiftRows=0,faithFeasible=0,faithMin=Infinity,maxCostRatio=0;
  const exits={empty:0,injectivity:0,nine:0,dedup:0,prime:0,greedy:0,adaptive:0};
  for(let c=21;c<=51;c++)for(let n=3;n<c;n+=2)for(let m=2*c+1;m<=2*c+5;m++){
    faithRows++;const h=3*n,j=div(c-1,n),lo=Math.max(1127,F(m-1)+1,(c+2)**2),hi=2*F(m)-2,q0=first(Math.max(3,ceil(lo,h)));
    if(q0*h>hi){exits.empty++;continue;}
    const a=Math.min(div(n-1,2),origin(h,div(F(m)-1,q0))-1);
    if(c>a+j*n){exits.injectivity++;continue;}
    if(n%3===0){assert(c+1>j*n/3+(n/3+1)/2+7,["faith nine",c,n,m]);exits.nine++;continue;}
    const domains=primes(n).flatMap(l=>{const b=3*j*n/l,bf=b+(3*n/l+1)/2;return [[l,c-a,b],[l,c+1,bf]];});
    if(domains.some(([l,N,b])=>m>=8*(l-1)&&N>b+l-2)){exits.dedup++;continue;}
    if(domains.some(([l,N,b])=>N>b*cap(l))){exits.prime++;continue;}
    if(domains.some(([l,N,b])=>greedy(N,b,div(m,4))>=l-1)){exits.greedy++;continue;}
    faithResidual++;
    let paid=false;
    const plans=domains.flatMap(([l,N,b])=>{let t=2;while(t<=N&&greedy(N,b,t)<l-1)t++;return t<=N?[[t,l]]:[];}).sort((x,y)=>x[0]-y[0]);
    for(const [t,l] of plans){
      let pass=true;
      for(let H=l;H*3<=hi;H+=2*l){
        const d=h/gcd(H,h),base=first(Math.max(3,ceil(lo,H)),d);
        if(base*H>hi)continue;
        for(let a1=0;a1<=origin(H,div(F(m)-1,base));a1++){
          faithLiftRows++;
          const z=proj(m,H,a1,Math.max(0,m-a1-t)),q=first(Math.max(base,z+1),d),qhi=Math.min(div(hi,H),div(F(m)-1,F(a1)));
          if(q>qhi)continue;
          faithFeasible++;
          const p=payment(m,H,a1,q,z);if(p<0){pass=false;break;}faithMin=Math.min(faithMin,p);
        }
        if(!pass)break;
      }
      if(pass){paid=true;exits.adaptive++;maxCostRatio=Math.max(maxCostRatio,t/m);break;}
    }
    assert(paid,["faith adaptive",c,n,m,a,plans]);
  }
  // Exact rational base margins for the common analytic near-half tail.
  const tails=[];
  for(const [R,s0] of [[5,100],[5,98],[7,96],[11,75]]){
    const d=14*(R+1)+7*s0-200;
    const num=(R*d-14*R*R)*s0*s0-4*d*102**2;
    assert(num>0,["near tail",R,s0]);tails.push([num,4*d]);
  }
  return {prime:{primeProfiles,primeCases,primeFeasible,primeMin},structural,nine:{nine16,nine23,nineMin,nine24},rank:{rankRows,rankMax:Number(rankMax[0])/Number(rankMax[1]),rankArg,rankTail},halves,faith:{faithRows,faithResidual,faithLiftRows,faithFeasible,faithMin,maxCostRatio,exits},tails};
}

console.log(JSON.stringify(bridgeAudit(),null,2));

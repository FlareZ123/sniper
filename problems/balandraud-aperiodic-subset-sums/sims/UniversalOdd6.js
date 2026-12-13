// Agent 6: universal odd-order extension above M=1125.
// Node.js, no dependencies. Exact small integers, corrected isqrt, BigInt fractions.
// Bounded scalar certificate; unbounded tails and group interfaces in universal-odd-cutoff-agent6.md.
function universalOddAudit(){
  const A=(x,msg)=>{if(!x)throw Error(JSON.stringify(msg))};
  const F=n=>1+Math.floor((n+1)**2/4),T=n=>n*(n+1)/2,d=(a,b)=>Math.floor(a/b),ceil=(a,b)=>Math.floor((a+b-1)/b),odd=n=>n+(n%2===0?1:0);
  const isqrt=n=>{A(n>=0&&Number.isSafeInteger(n),["isqrt",n]);let v=Math.floor(Math.sqrt(n));while((v+1)**2<=n)v++;while(v*v>n)v--;return v};
  const Q=(c,b)=>{c=Math.max(c,0);A(b>=1,["Q",c,b]);const t=d(c,b),r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)};
  const prime=n=>{if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true};
  const primes=h=>{const out=[];for(let l=3;l<=h;l+=2)if(h%l===0&&prime(l))out.push(l);return out};
  const cap=h=>isqrt(4*h-5),origin=(h,credit=h-1)=>isqrt(4*Math.min(h-1,credit)-1)-1;
  const payment=(m,h,a,q,z)=>q*F(a)+(h-F(a))*z-F(m);
  function maxcap(h,a){let b=Math.min(...primes(h).map(l=>l===3?d(h,3)+1:d(h,l)*cap(l)));return h===5&&a===2?2:b}
  function proj(m,h,a,c,thr=8,signed=false){const sc=b=>signed?ceil(b,2):b;let z=Q(c,sc(maxcap(h,a)));for(const l of primes(h)){if(l!==3&&m<thr*(l-1))continue;const e=l===3?(h===3&&a>0?0:1):l-2,u=Math.min(c,e),b=d(h,l);z=Math.max(z,Q(c-u,sc(b))+u);if(!signed)z=Math.max(z,Q(c,b+u));}return z}
  function pay(m,h,a,z,minM=1127,maxM=2*F(m)-2){const q0=odd(Math.max(3,ceil(Math.max(minM,F(m-1)+1),h),z+1)),qhi=Math.min(d(maxM,h),d(F(m)-1,F(a)));return q0<=qhi?{q0,p:payment(m,h,a,q0,z)}:null;}
  function poly(h,a,b,loss,e,num,den,m0){const AA=h*num*num-b*den*den,B=2*b*h*num*den-2*h*num*loss*den-2*b*den*den,C=h*loss*loss*den*den-2*b*h*loss*den*den+4*b*den*den*(h*(1+e)+F(a))-5*b*den*den;return num*m0>=loss*den&&AA>=0&&2*AA*m0+B>=0&&AA*m0*m0+B*m0+C>=0}
  let primeProfiles=0,primeCases=0,primeFeasible=0,primeMin=Infinity;
  for(let h=5;h<=79;h+=2)for(const l of primes(h).filter(l=>l>=5))for(let a=0;a<=origin(h);a++)for(let L=cap(l)+1;L<=l;L++){
    const aJ=h===l?a:0;if(F(aJ)>=l)continue;
    let t=1;while(t<=d(L,2)&&t*(L-t)+F(aJ)<l)t++;
    A(t<=d(L,2)&&aJ+2*t<=cap(l)+1,["depth",h,l,a,L,t]);
    const b=Math.min(d(h,l)*L,h%3===0?d(h,3)+1:h),loss=a+2*t;
    A(poly(h,a,b,loss,0,1,1,100),["prime tail",h,l,a,L,t]);primeProfiles++;
    for(let m=Math.max(47,aJ+L);m<100;m++){primeCases++;const z=Q(m-loss,b),p=pay(m,h,a,z);if(p){primeFeasible++;primeMin=Math.min(primeMin,p.p);A(p.p>=0,["prime payment",m,h,l,a,L,t,p.q0,z,p.p])}}
  }
  const structural=[];
  for(const kind of ["occupied3","triple3","double3","five","fifth","quarter"]){let profiles=0,cases=0,n=0,min=Infinity;for(let h=3;h<=79;h+=2)for(let a=0;a<=origin(h);a++){
    if(kind==="occupied3"&&(h%3!==0||a===0))continue;if(["triple3","double3"].includes(kind)&&(h%3!==0||(h===3&&a!==0)))continue;if(kind==="five"&&(h%5!==0||a<2||(h===5&&a!==2)))continue;
    let modes=[];
    if(kind==="occupied3")modes=[[h,a,-2,1,1]];
    else if(kind==="triple3")modes=[[h,a+2,0,1,1]];
    else if(kind==="double3")modes=[[2*h/3,a+4,0,1,1]];
    else if(kind==="five")modes=[[Math.min(3*h/5,h%3===0?h/3+1:h),a+2,0,1,1]];
    else{const den=kind==="fifth"?5:4,num=den-1,thr=kind==="fifth"?Infinity:10;modes=[[maxcap(h,a),a,0,num,den]];for(const l of primes(h)){if(l!==3&&100<thr*(l-1))continue;const e=l===3?(h===3&&a>0?0:1):l-2;modes.push([h/l,a+e,e,num,den]);}}
    A(modes.some(([b,loss,e,num,den])=>poly(h,a,b,loss,e,num,den,100)),["struct tail",kind,h,a]);profiles++;
    for(let m=47;m<100;m++){cases++;let z=kind==="occupied3"?Math.max(1,Q(m-a,h)-2):kind==="triple3"?Q(m-a-2,h):kind==="double3"?Q(m-a-4,2*h/3):kind==="five"?Q(m-a-2,Math.min(3*h/5,h%3===0?h/3+1:h)):proj(m,h,a,Math.max(0,m-a-d(m,kind==="fifth"?5:4)),kind==="fifth"?Infinity:10);let p=pay(m,h,a,z,1127,kind==="five"?Math.min(2*F(m)-2,d(5*(F(m)-1),3)):2*F(m)-2);if(p){n++;min=Math.min(min,p.p);A(p.p>=0,["struct payment",kind,m,h,a,p.q0,z,p.p]);}}
  }structural.push({kind,profiles,cases,n,min})}
  const halves=[],repair=[];
  for(const strong of [true,false]){let orderRows=0,occ=0,n=0,min=Infinity;for(let s=strong?22:32;s<100;s++)for(let m=2*s+(strong?-1:1);m<=2*s+3;m++){
    const lo=Math.max(1127,(s+1)**2,F(m-1)+1),hi=Math.min(2*F(m)-2,strong?Infinity:(s+2)**2-1);if(lo>hi)continue;
    for(let h=5;h<6*(s+2);h+=2){const q0=odd(Math.max(9,ceil(lo,h))),qhi=d(hi,h)-(d(hi,h)%2===0?1:0);if(q0>qhi)continue;orderRows++;let aa=Math.min(s,origin(h,d(F(m)-1,q0)));if(prime(h))aa=Math.min(aa,d(isqrt(8*h-15)-1,2));for(let a=0;a<=aa;a++){
      occ++;const z=proj(m,h,a,s-a,8,true),qm=odd(Math.max(q0,z+1));let qh=Math.min(qhi,d(F(m)-1,F(a)));qh-=qh%2===0?1:0;if(qm>qh)continue;let margin;
      if(strong){let B=Infinity;for(let D=3;D<=h;D+=2)if(h%D===0){let r=0;while(2**(r+1)<=D)r++;if(a>=r)B=Math.min(B,h/D*Math.max((D+1)/2,prime(D)?T(r)+1:0,r>=3?r+4:0));}if(!Number.isFinite(B))continue;const C=Math.max(B,F(a),prime(h)?T(a)+1:0,a>=3?a+4:0);margin=z*C-T(s)-1;
        if(margin<0){A(m===47&&h===7&&a===2&&s>=22&&s<=24,["unexpected strong failure",s,m,h,a,qm,qh,z,margin]);const c=s-a,margin1=4*Q(c,1)-T(s)-1,margin2=4*Q(c,2)+Q(c-2,2)-T(s)-1;A(margin1>=0&&margin2>=0,["prime seven repair",s,margin1,margin2]);repair.push({s,m,h,a,qm,qh,z,raw:margin,margin1,margin2});margin=Math.min(margin1,margin2);}
      }else margin=2*z-qh-2;n++;min=Math.min(min,margin);A(margin>=0,["half",strong,s,m,h,a,qm,qh,z,margin]);
    }}
  }halves.push({strong,orderRows,occ,n,min})}
  A(repair.length===3,["unexpected repair count",repair]);
  function btail(n,t){let c=1n,sum=c;for(let i=1;i<=t;i++){c=c*BigInt(n-i+1)/BigInt(i);sum+=c;}return [sum,1n<<BigInt(n)]}
  const add=([a,b],[c,d])=>[a*d+b*c,b*d],scale=([a,b],n,d=1)=>[a*BigInt(n),b*BigInt(d)],ratio=r=>Number(r[0])/Number(r[1]),powers=(p,U)=>{let a=[];for(let j=1;j<=U;j*=p)a.push(j);return a};
  let rankRows=0,rankMax=[0n,1n],rankArg=[];
  for(let m=47;m<=64;m++){
    const hi=2*F(m)-2,lo=Math.max(1127,F(m-1)+1),x=m+1;
    const tails=[3,5,7].map(p=>{const n=x-isqrt(d(x*x,p))-(m%2?1:2);A(n>=2*(p+3),["rank n",m,p,n]);return btail(n,p+2)});
    for(const R3 of powers(3,m+3))for(const R5 of powers(5,d(hi,R3)))for(const R7 of powers(7,d(hi,R3*R5))){
      const P=R3*R5*R7;if(odd(ceil(lo,P))*P>hi)continue;rankRows++;
      const r=[R3,R5,R7].map((R,i)=>scale(tails[i],2*(R-1),[2,4,6][i])).reduce(add,[0n,1n]);A(r[0]<r[1],["rank",m,R3,R5,R7]);if(r[0]*rankMax[1]>rankMax[0]*r[1]){rankMax=r;rankArg=[m,R3,R5,R7]}
    }
  }
  const noThreeTail=[],skewTail=[];
  for(let m=65;m<=69;m++){const x=m+1,n5=d(11*x,20)-1,n7=d(3*x,5)-1;A(n5>=20&&n7>=26,["tail ratio",m]);const r=add(scale(btail(n5,7),x*x-2,4),scale(btail(n7,9),x*x-2,6));A(r[0]<r[1],["no three tail",m]);noThreeTail.push(ratio(r))}
  for(let k=34;k<54;k+=2){const n=d(11*2*k,20)-2;A(n>=20,["skew ratio",k]);const r=scale(btail(n,7),k*k,2);A(r[0]<r[1],["three singleton skew",k]);skewTail.push(ratio(r))}
  return {prime:{primeProfiles,primeCases,primeFeasible,primeMin},structural,halves,repair,rank:{rankRows,rankMax:ratio(rankMax),rankArg,noThreeTail,skewTail}};
}

console.log(JSON.stringify(universalOddAudit(),null,2));

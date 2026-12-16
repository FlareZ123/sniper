// Independent Agent32 exact arithmetic replay, Node.js.
function verifyRook() {
  const assert=(p,s)=>{if(!p)throw Error(s)};
  const C=(n,k)=>{n=BigInt(n);if(k<0||BigInt(k)>n)return 0n;let v=1n;for(let j=1;j<=k;j++)v=v*(n-BigInt(j-1))/BigInt(j);return v};
  const fac=k=>{let v=1n;for(let j=2;j<=k;j++)v*=BigInt(j);return v};
  const coef=(a,b,k)=>{let A=BigInt(a),B=BigInt(b),N=A*B;if(a===1||(a===2&&B===2n))return C(N,k);if(k<3)return C(N,k);if(a===2)return 2n*C(B,k);return A*C(B,k)+B*C(A,k)+fac(k)*C(A,k)*C(B,k)+C(A,2)*C(B,2)*C(4,k)};
  const sgn=x=>x>0n?1:x<0n?-1:0;
  const Horner=(p,x)=>p.reduceRight((s,c)=>s*x+BigInt(c),0n);
  const F=a=>{let A=BigInt(a);return [-((A-1n)**2n)*Horner([-648,1046,-658,209,-30,1],A),-(A-1n)*Horner([-1608,3005,-2158,757,-118,4],A),-Horner([-1468,3238,-2687,1050,-178,6],A),-Horner([619,-1000,564,-122,4],A),-Horner([-122,128,-38,1],A),4n*A-9n]};
  const T=a=>BigInt(a+1)*fac(a-1)+BigInt(2*a+1);
  const bad=(a,b)=>a===2?b===8:a===3?b>=11&&b<=17:a===4?b>=12&&b<=39:a>=5&&b>=2*a+4&&BigInt(b)<=T(a);
  const rise=(a,b,k)=>{if(k<3)return 1;if(k===3)return a===4?(b>=9?1:-1):a===5?(b>=6?1:-1):1;if(k<a)return (a-k)*(b-k)>k+1?1:-1;if(k===a)return BigInt(b)>T(a)?1:-1;return Math.sign(b-2*k-1)};
  let metric=0,seq=0,ranks=0,normRanks=0,boundary=0,poly=0;
  for(let a=1;a<=16;a++)for(let b=a;a*b<=16;b++){
    const n=a*b,dist=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:Math.floor(i/b)!==Math.floor(j/b)&&i%b!==j%b?1:1000));
    for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)dist[i][j]=Math.min(dist[i][j],dist[i][k]+dist[k][j]);
    let forbidden=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++){let x=dist[i][j],y=dist[i][k],z=dist[j][k];if(Math.max(x,y,z)<1000&&(x+y===z||x+z===y||y+z===x))forbidden.push((1<<i)|(1<<j)|(1<<k))}
    let got=Array(n+1).fill(0n);for(let m=0;m<(1<<n);m++){if(forbidden.some(t=>(t&m)===t))continue;let count=0;for(let q=m;q;q&=q-1)count++;got[count]++}
    for(let k=0;k<=n;k++)assert(got[k]===coef(a,b,k),`metric ${a},${b},${k}`);metric++;
  }
  for(let a=1;a<=32;a++)for(let b=a;b<=90;b++){
    const degree=a===2&&b===2?4:Math.max(b,a===3?4:0),c=Array.from({length:degree+1},(_,k)=>coef(a,b,k));
    let falling=false,nonunimodal=false;
    for(let k=0;k<degree;k++){let d=sgn(c[k+1]-c[k]);if(d<0)falling=true;if(d>0&&falling)nonunimodal=true;if(a>=4){assert(d===rise(a,b,k),`rise ${a},${b},${k}`);ranks++}}
    assert(nonunimodal===bad(a,b),`unimodality ${a},${b}`);
    if(a>=4)for(let k=1;k<b;k++){
      const delta=c[k]**2n-c[k-1]*c[k+1];
      assert(sgn(delta)===(k===a+1?-1:1),`ordinary LC ${a},${b},${k}`);
      const nd=c[k]**2n*BigInt(k*(b-k))-c[k-1]*c[k+1]*BigInt((k+1)*(b-k+1));
      const expected=k===1||k===a+1?-1:k===3?sgn(Horner(F(a),BigInt(b-a))):k>=a+2?0:1;
      assert(sgn(nd)===expected,`normalized ${a},${b},${k}`);normRanks++;
      if(k===3){assert(12n*nd===BigInt(a)**2n*BigInt(a-1)*BigInt(b)**2n*Horner(F(a),BigInt(b-a)),`identity ${a},${b}`);poly++}
    }seq++;
  }
  const thresholds=[22,22,23,26,35],mins=[2448n,5340n,3732n,1141n,154n];
  const shifted=[[24376716,76886754,21487456,2596283,168954,6210,122,1],[1110606,14048987,3418573,335445,16495,406,4],[233293,1278312,234811,16414,512,6],[39515,62128,7272,294,4],[683,1143,67,1]];
  for(let i=0;i<5;i++){
    let m=null;for(let a=4;a<thresholds[i];a++){let v=F(a)[i];m=m===null||v<m?v:m}assert(m===mins[i]&&m>0n,`finite sign ${i}`);
    for(let y=0;y<8;y++)assert(-F(thresholds[i]+y)[i]===Horner(shifted[i],BigInt(y)),`shift ${i},${y}`);
    assert(shifted[i].every(v=>v>0),`positive expansion ${i}`);
  }
  for(let a=4;a<=100;a++){
    let t=T(a);for(let b of [BigInt(2*a+3),BigInt(2*a+4),t-1n,t,t+1n,t+2n]){assert(sgn(coef(a,b,a+1)-coef(a,b,a))===(b>t?1:-1),`factorial ${a},${b}`);boundary++}
  }
  for(let a=22;a<=250;a++){let lo=0n,hi=BigInt(a*a);while(Horner(F(a),hi)<=0n)hi*=2n;while(hi-lo>1n){let m=(hi+lo)/2n;if(Horner(F(a),m)>0n)hi=m;else lo=m}for(let t of [lo,hi]){let b=BigInt(a)+t,c2=coef(a,b,2),c3=coef(a,b,3),c4=coef(a,b,4),nd=c3*c3*3n*(b-3n)-c2*c4*4n*(b-2n);assert(12n*nd===BigInt(a)**2n*BigInt(a-1)*b*b*Horner(F(a),t),`transition ${a}`);poly++}}
  return {metric,seq,ranks,normRanks,boundary,poly};
}
console.log(verifyRook());

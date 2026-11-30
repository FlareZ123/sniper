// Exact finite regression for primitive-direction surplus and unit branches.
function replay(){
  const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b){let c=a%b;a=b;b=c}return a};
  const mod=(a,m)=>(a%m+m)%m;
  const inv=(a,m)=>{for(let x=0;x<m;x++)if(mod(a*x,m)===1)return x;throw Error("inverse")};
  const pow=(a,n,m)=>{let r=1;while(n){if(n%2)r=r*a%m;a=a*a%m;n=Math.floor(n/2)}return r};
  const factors=n=>{let a=[];for(let q=2;q*q<=n;q++)if(n%q===0){a.push(q);while(n%q===0)n/=q}if(n>1)a.push(n);return a};
  const phi=n=>factors(n).reduce((v,q)=>v/q*(q-1),n);
  const check=(c,msg)=>{if(!c)throw Error(msg)};
  const rows=[];let total=0,totalPairs=0,totalGood=0;
  for(const p of [101,256,729,1024,4096,6561,10007,19683,30030,65536,510510]){
    const T=Math.floor(Math.sqrt(p)/4),fs=factors(p),k=fs.length,rootMax=2**k;
    const N=(T+1)*(T+2)/2,roots=new Int32Array(N),first=new Int32Array(N);
    const idx=(i,j)=>i*(i+1)/2+j;
    let S=0,F=0,A=0,good=0,lost=0,tot=0;
    for(let d=1;d*d<=p;d++)if(p%d===0){tot+=phi(d);if(d*d!==p)tot+=phi(p/d)}
    check(tot===p,"totient identity");
    for(let r=0;r<p;r++){
      let j=mod(r*r-r-1,p),lastI=-1,lastJ=0;
      for(let i=0;i<=T;i++){
        if(j<=i){
          roots[idx(i,j)]++;A++;
          if(lastI<0){first[idx(i,j)]++;F++}
          else{
            S++;const dx=i-lastI,dy=j-lastJ,d=gcd(dx,dy),a=dx/d,b=dy/d,q=p/d;
            check(p%d===0&&gcd(a,q)===1,"primitive direction");
            check(p/gcd(p,r*a+b)===d,"primitive multiplier");
            check(mod(a*j-b*i-a*(r*r-r-1),q)===0,"line congruence");
            if(a>1){let c=mod(-inv(q%a,a)*b*b,a);check(p*Math.min(c,a-c)<=5*T*T*a,"phase window")}
          }
          lastI=i;lastJ=j;
        }
        j-=r;if(j<0)j+=p;
      }
    }
    check(S===A-F,"surplus");
    for(let i=0;i<=T;i+=2)for(let j=0;j<=i;j++){
      let n=i+1,z=(n*n+4*(j+1)-1)/4,D=4*z+1;
      let eligible=(!fs.includes(2)||z%2===0)&&fs.filter(q=>q!==2).every(q=>D%q!==0&&pow(D%q,(q-1)/2,q)===1);
      if(eligible){check(roots[idx(i,j)]===rootMax,"unit root count");good++;if(first[idx(i,j)]===0)lost++}
    }
    check(lost*rootMax<=S,"lost branches");
    total+=p;totalPairs+=S;totalGood+=good;
    rows.push({p,T,incidences:A,first:F,surplus:S,good,lost});
  }
  return {totalResidues:total,totalConsecutivePairs:totalPairs,totalGoodCandidates:totalGood,rows};
}
console.log(JSON.stringify(replay(),null,2));

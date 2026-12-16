// Exact root-image and branch comparison regression.
function replayImage(){
  const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b){let c=a%b;a=b;b=c}return a};
  const mod=(a,m)=>(a%m+m)%m;
  const factor=n=>{let f=[];for(let q=2;q*q<=n;q++)if(n%q===0){let a=0,v=1;while(n%q===0){n/=q;a++;v*=q}f.push([q,a,v])}if(n>1)f.push([n,1,n]);return f};
  const imageLocal=(q,b,v,d)=>{if(q===2&&d===1)return v/2;let n=1;for(let s=0;2*s<b;s++){let m=b-2*s;n+=q===2?(m<=2?1:2**(m-3)):(q-1)*q**(m-1)/2}return n};
  const check=(c,msg)=>{if(!c)throw Error(msg)};
  const all=[...Array.from({length:498},(_,i)=>i+3),729,1024,4096,6561,10007,19683,30030,65536,100003];
  const rows=[];let total=0,totalPairs=0,totalSurplus=0,totalLost=0;
  for(const p of all){
    let f=factor(p),k=f.length,R=2**k;
    let S=[new Int32Array(p),new Int32Array(p)];
    for(let d=0;d<2;d++)for(let u=0;u<p;u++)S[d][(u*u+d*u)%p]++;
    let imgs=[],ones=[];
    for(let d=0;d<2;d++){let n=0,o=0;for(let z=0;z<p;z++){n+=S[d][z]>0;o+=S[d][z]===1}
      check(n===f.reduce((v,[q,b,w])=>v*imageLocal(q,b,w,d),1),"CRT image count");check(o<=2,"singleton targets");imgs.push(n);ones.push(o)}
    let T=Math.min(p-1,Math.floor(2*Math.sqrt(p))),first=new Set(),early=new Set(),F=0,A=0,C=0,L1=0,G=0;
    for(let r=0;r<p;r++){
      let j=mod(r*r-r-1,p),found=false;
      for(let i=0;i<p&&(i<=T||!found);i++){
        if(j<=i){if(i<=T)A++;if(!found){found=true;let key=i*p+j;first.add(key);if(i<=T){F++;early.add(key)}}}
        j-=r;if(j<0)j+=p;
      }
    }
    let rootSum=0,lost=0,lostRoots=0,lostSingleton=0;
    for(let i=0;i<=T;i++)for(let j=0;j<=i;j++){
      let n=i+1,d=n%2,z=(n*n+4*(j+1)-d)/4,rr=S[d][z%p];
      rootSum+=rr;if(rr){C++;if(!early.has(i*p+j)){lost++;lostRoots+=rr;if(rr===1)lostSingleton++}}
      if(rr===1)L1++;
      if(d===1&&(!f.some(([q])=>q===2)||z%2===0)&&f.filter(([q])=>q!==2).every(([q])=>(4*z+1)%q!==0)&&rr===R)G++;
    }
    let surplus=A-F,B=first.size;
    check(rootSum===A,"root incidence sum");
    check(C-early.size===lost,"lost count");
    check(lostRoots<=surplus,"lost roots");
    check(2*B>=2*C-surplus-L1,"lower branch comparison");
    check(B<=C+p-F,"upper branch comparison");
    check(p-B>=(R-1)*G-surplus,"collision comparison");
    total+=p;totalPairs+=(T+1)*(T+2)/2;totalSurplus+=surplus;totalLost+=lost;
    if(p>=500)rows.push({p,T,B,H:(imgs[0]+imgs[1])/(2*p),A,F,C,surplus,lost,lostSingleton});
  }
  return {moduli:all.length,totalResidues:total,totalCandidatePairs:totalPairs,totalSurplus,totalLost,rows};
}
console.log(JSON.stringify(replayImage(),null,2));

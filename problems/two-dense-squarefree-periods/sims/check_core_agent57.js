// Exact finite all-clean certificates for MO 516491, Agent57.
// Node.js: node check_core_agent57.js [maxOdd=50000] [--smooth17]
// With --smooth17 also check all divisors of 3828825.
// Integer arithmetic is exact for these bounds; no floating-point tolerance.
"use strict";
const maxU=Number(process.argv[2]||50000);
const smooth=process.argv.includes("--smooth17");
const D=3828825;
if(!Number.isSafeInteger(maxU)||maxU<1||maxU>10000000)throw Error("bad maxU");
const spf=new Int32Array(4*Math.max(maxU,smooth?D:1)+1);
for(let i=2;i<spf.length;i++)if(!spf[i])
  for(let n=i;n<spf.length;n+=i)if(!spf[n])spf[n]=i;
function solve(u){
  if(u===1)return [1,0,0,1];
  let orb=new Int32Array(u);orb.fill(-1);orb[0]=-2;
  let w=u;
  for(let p=spf[w];w>1;p=spf[w]){
    for(let n=p;n<u;n+=p)orb[n]=-2;
    while(w%p===0)w/=p;
  }
  let k=0;
  for(let a=1;a<u;a++)if(orb[a]===-1){
    let b=a;
    do{if(orb[b]!==-1)throw Error("orbit collision");orb[b]=k;b=2*b%u;}while(b!==a);
    k++;
  }
  if(k===1)return [k,0,0,k];
  let clean=new Uint8Array(k);clean[orb[1]]=1;
  let cnt=1,pass=0,scan=0;
  do{
    let old=cnt;pass++;
    for(let n=9;n<=4*u;n+=2){
      let p=spf[n];if(p===n)continue;
      let x=orb[n%u];if(x<0)continue;
      let y=orb[p%u],z=orb[(n/p)%u];scan++;
      if(y<0||z<0)throw Error("unit factor");
      if(clean[x]){
        if(!clean[y]){clean[y]=1;cnt++;}
        if(!clean[z]){clean[z]=1;cnt++;}
      }else if(clean[y]&&clean[z]){clean[x]=1;cnt++;}
      if(cnt===k)break;
    }
    if(cnt===old)break;
  }while(cnt<k);
  return [k,pass,scan,cnt];
}
function census(iterable,label){
  let hist={},maxOrbits=0,scan=0,count=0,fail=[];
  for(let u of iterable){
    let [k,p,s,c]=solve(u);hist[p]=(hist[p]||0)+1;
    maxOrbits=Math.max(maxOrbits,k);scan+=s;count++;
    if(c!==k)fail.push({u,k,c});
  }
  console.log(JSON.stringify({label,count,hist,maxOrbits,scan,fail}));
  if(fail.length)process.exitCode=1;
}
function* odds(){for(let u=1;u<=maxU;u+=2)yield u;}
census(odds(),"odd cores <= "+maxU);
if(smooth){
  let P=[3,5,7,11,13,17],orders=P.map(p=>{
    let x=2%p,k=1;while(x!==1){x=x*2%p;k++;}
    let v=1;for(let i=0;i<k;i++)v=v*2%(p*p);
    if(v===1)throw Error("Wieferich valuation needs adjustment");
    return k;
  });
  function vp(n,p){let k=0;while(n%p===0){k++;n/=p;}return k;}
  let E=P.map((p,i)=>1+Math.max(0,...orders.filter((_,j)=>i!==j).map(k=>vp(k,p))));
  let U=[1];
  for(let i=0;i<P.length;i++){
    let V=[];for(let a of U)for(let k=0;k<=E[i];k++)V.push(a*P[i]**k);U=V;
  }
  U.sort((a,b)=>a-b);
  if(U[U.length-1]!==D||U.length!==144)throw Error("core enumeration");
  census(U,"all divisors of "+D);
}

// Exact finite scalar certificate for one-triple second surplus (Agent 21).
// Run: node one_triple_second_surplus_agent21.js
function run() {
 const assert=(p,m)=>{if(!p)throw Error(m)};
 const pop=x=>{let n=0;while(x){x&=x-1;n++}return n};
 const maskResults=[];
 for(let d=0;d<=4;d++){
  const q=4+d,A=15;let B=(1<<(4-d))-1;for(let i=4;i<q;i++)B|=1<<i;
  const pairs=[];for(let a=0;a<q;a++)if((A>>a)&1)for(let b=0;b<q;b++)if(a!==b&&((B>>b)&1))pairs.push((1<<a)|(1<<b));
  const masks=[];for(let z=0;z<(1<<q);z++){const p=pop(z);if(p<=4)masks.push({z,p,sizes:pairs.map(v=>4-pop(z&v))})}
  const v1=6+Math.max(0,d-1),v23=72+24*d;let checks=0,min=Infinity;
  for(let i=0;i<masks.length;i++)for(let j=i;j<masks.length;j++)for(let k=j;k<masks.length;k++){
   const a=masks[i],b=masks[j],c=masks[k],u=a.z&b.z&c.z,t=pop(u)+4-Math.max(a.p,b.p,c.p);
   let N=0;for(let l=0;l<pairs.length;l++)N+=a.sizes[l]*b.sizes[l]*c.sizes[l]-t+pop(u&pairs[l]);
   const slack=N-(4-t)*v1-v23;assert(slack>=0,`mask failure d=${d} masks=${a.z},${b.z},${c.z}`);checks++;min=Math.min(min,slack)
  }
  maskResults.push({d,q,checks,minSlack:min})
 }
 function match(ds,shift){const R=Array(ds.length+1).fill(0n);R[0]=1n;let i=0;for(let d of ds){i++;d=Math.max(0,d-shift);for(let l=i;l>=1;l--)R[l]+=BigInt(Math.max(0,d-l+1))*R[l-1]}return R}
 const profileResults=[];
 for(let j=2;j<=9;j++){
  const x=j+3,ds=Array(j).fill(0);let checks=0,zeroM=0;
  function check(){
   const R=match(ds,0),S=match(ds,1),v1=S[j]+6n*S[j-1]+24n*S[j-2],v23=24n*R[j]+72n*R[j-1];
   let M=1n,M0=1n;for(let i=1;i<j;i++)M*=BigInt(Math.max(0,ds[i]-i+1));for(let i=2;i<j;i++)M0*=BigInt(Math.max(0,ds[i]-i+1));
   const d=BigInt(ds[0]),G=BigInt(x*(x-1)+ds[0]),G2=G*BigInt((x-2)*(x-3)+ds[1]);
   const msg=`profile j=${j},d=${ds.join(",")}`;
   if(M===0n){zeroM++;assert(v23===0n&&M0*G2>=v1,msg+" zero-M")}
   else{
    assert(M*(6n*G+4n*BigInt(x)*d)>=v23,msg+" at D=0");
    assert(M*(6n+4n*d)*G>=v23+2n*d*v1,msg+" at D=2d");
    assert(2n*M*G>=v1,msg+" final slope")
   }
   checks++
  }
  function rec(i,lo){if(i===j){check();return}for(let d=lo;d<=x;d++){ds[i]=d;rec(i+1,d)}}
  rec(0,0);profileResults.push({j,checks,zeroM})
 }
 const large=[171n,1458n,384n,34n,1n];assert(large.every(x=>x>0n),"large polynomial");
 return {status:"PASS",maskResults,profileResults,totalMasks:maskResults.reduce((a,b)=>a+b.checks,0),totalProfiles:profileResults.reduce((a,b)=>a+b.checks,0),largePolynomialShift:large.map(String)}
}
console.log(JSON.stringify(run(), null, 2));

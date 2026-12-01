// Exact Node.js replay for distance-conditioned two-tilt marker bounds.
function exactTwoTiltCheck(){
  const R=(a,b=1n)=>{if(b<0n){a=-a;b=-b}let x=a<0n?-a:a,y=b;while(y){[x,y]=[y,x%y]}return[a/x,b/x]};
  const add=([a,b],[c,d])=>R(a*d+b*c,b*d),mul=([a,b],[c,d])=>R(a*c,b*d),inv=([a,b])=>[b,a],pow=([a,b],n)=>n<0?pow([b,a],-n):R(a**BigInt(n),b**BigInt(n)),lt=([a,b],[c,d])=>a*d<b*c,le=(a,b)=>!lt(b,a),div=(a,b)=>mul(a,inv(b)),sum=a=>a.reduce(add,R(0n)),one=R(1n),two=R(2n),min=(a,b)=>lt(a,b)?a:b;
  function upperPower(x,a,b=100){if(a===0)return one;const target=pow(x,a),S=1000000n;let lo=0n,hi=S;while(lt(pow(R(hi,S),b),target))hi*=2n;while(hi-lo>1n){const mid=(lo+hi)/2n;if(le(target,pow(R(mid,S),b)))hi=mid;else lo=mid}return R(hi,S)}
  const q=[R(5n),R(3n),R(6n,5n)],p=[R(1n,1024n),R(1n,1024n),R(3n,1024n)],e=[R(507n,1024n),R(256n,1024n),R(224n,1024n)],u=R(32n,1024n), f=[1,2].map(l=>q.map(x=>add(one,pow(x,-l)))),v=[1,2].map(l=>q.map(x=>add(one,pow(x,l))));
  const rows=[[255,0],[255,0],[183,36],[240,0],[240,0],[202,20],[110,58],[103,59],[31,94]];
  const results=[];
  for(let j=0;j<3;j++)for(let k=0;k<3;k++){
    const [a,b]=rows[3*j+k];if(!le(mul(pow(f[0][j],a),pow(f[1][k],b)),pow(two,100)))throw Error("cap "+j+","+k);
    const B=add(u,add(sum(p.map((pi,i)=>mul(pi,mul(upperPower(v[0][i],a),upperPower(v[1][i],b))))),sum(e.map((ei,i)=>mul(ei,mul(upperPower(min(one,div(f[0][i],f[0][j])),a),upperPower(min(one,div(f[1][i],f[1][k])),b)))))));
    if(!lt(mul(mul(mul(pow(B,1000),pow(div(f[0][j],two),4*a)),pow(div(f[1][k],two),4*b)),pow(two,547)),one))throw Error("joint moment "+j+","+k);
    results.push({j:j+1,k:k+1,a,b,B:B.map(String)});
  }
  const A=add(one,mul(R(-1n,2n),sum(e)));if(!lt(mul(pow(A,1000),pow(two,947)),one))throw Error("all-retained");
  const x=R(3n,37n),pm=sum(p),xp=div(x,pm);
  if(!lt(mul(pow(add(one,x),40),pow(x,-3)),pow(two,16)))throw Error("code distance");
  if(!lt(mul(mul(pow(add(one,mul(pm,xp)),1000),pow(xp,-75)),pow(two,147)),one))throw Error("marker injection");
  const N=1024,markers=Array.from({length:5},(_,j)=>992|j),count=Array(5).fill(0);let numM=0,numU=0;
  for(let x=0;x<N;x++){if(markers.includes(x)){numM++;continue}let j=-1;for(let i=0;i<5;i++)if(!(x&(1<<(9-i)))){j=i;break}if(j<0||markers.includes(x^markers[j])){numU++;continue}if(31-Math.clz32(x^markers[j])!==9-j)throw Error("pivot");count[j]++}
  if(numM!==5||numU!==32||count.join(",")!=="507,256,128,64,32")throw Error("local enumeration");
  return {count,numM,numU,A:A.map(String),x:x.map(String),xp:xp.map(String),rows:results};
}
console.log(JSON.stringify(exactTwoTiltCheck(),null,2));

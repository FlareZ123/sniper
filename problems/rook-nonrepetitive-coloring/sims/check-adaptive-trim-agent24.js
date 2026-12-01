// Exact Node.js replay, no floating-point moment arithmetic.
function checkAdaptive(){
 const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a<0n?-a:a};
 const R=(a,b=1n)=>{if(b<0n){a=-a;b=-b}const g=gcd(a,b);return[a/g,b/g]};
 const add=([a,b],[c,d])=>R(a*d+b*c,b*d),mul=([a,b],[c,d])=>R(a*c,b*d),inv=([a,b])=>[b,a],pow=([a,b],n)=>n<0?pow([b,a],-n):R(a**BigInt(n),b**BigInt(n)),lt=([a,b],[c,d])=>a*d<b*c,le=(a,b)=>!lt(b,a);
 const p=R(1n,512n), e=[R(125n,256n),R(1n,4n),R(1n,8n),R(1n,16n),R(1n,32n),R(1n,64n)],u=R(1n,64n),q=[R(4n),R(17n,5n),R(14n,5n),R(12n,5n),R(2n),R(17n,10n)],f=q.map(x=>add(R(1n),inv(x))),mom=[[2,1],[2,1],[2,1],[7,4],[3,2],[5,4]],up=[R(579n,500n),R(9n,8n),R(1061n,1000n),R(967n,1000n),R(177n,200n),R(417n,500n)],Ds=[500,500,500,2000,1000,400],rs=[502,502,502,1757,753,251],deltas=[225,225,225,900,450,180];
 const sum=a=>a.reduce(add,R(0n));
 function ceilPow(x,a,b){const S=1000000n,target=pow(x,a);let lo=0n,hi=S;while(lt(pow(R(hi,S),b),target))hi*=2n;while(hi-lo>1n){let mid=(lo+hi)/2n;if(le(target,pow(R(mid,S),b)))hi=mid;else lo=mid}return R(hi,S)}
 const checks=[];
 for(let j=0;j<6;j++){const [a,b]=mom[j];if(!le(pow(f[j],a),pow(R(2n),b)))throw Error("moment constraint");
 const B=add(u,add(sum(q.map(x=>mul(p,ceilPow(add(R(1n),x),a,b)))),add(sum(e.slice(0,j).map((x,i)=>mul(x,ceilPow(mul(f[i],inv(f[j])),a,b)))),sum(e.slice(j)))));
 if(!le(B,up[j]))throw Error("moment upper bound "+j);
 if(!lt(mul(mul(pow(up[j],Ds[j]),pow(mul(f[j],R(1n,2n)),rs[j])),pow(R(2n),deltas[j])),R(1n)))throw Error("exponent "+j);checks.push({j:j+1,upper:up[j].map(String),computed:B.map(String)})}
 const A=add(R(1n),mul(R(-1n,2n),sum(e))),I=add(R(1n),mul(R(6n),p)),M=add(R(1n),mul(p,sum(q.map(x=>add(pow(add(R(1n),x),2),R(-1n))))));
 for(const [x,a,b] of [[A,119,125],[I,-13,250],[M,-277,500]])if(!lt(mul(pow(x,b),pow(R(2n),a)),R(1n)))throw Error("other exponent");
 const N=512,markers=Array.from({length:6},(_,j)=>504|j),count=Array(6).fill(0);let numM=0,numU=0;
 for(let x=0;x<N;x++){if(markers.includes(x)){numM++;continue}let j=-1;for(let i=0;i<6;i++)if(!(x&(1<<(8-i)))){j=i;break}if(j<0||markers.includes(x^markers[j])){numU++;continue}if(31-Math.clz32(x^markers[j])!==8-j)throw Error("pivot");count[j]++}
 if(numM!==6||numU!==8||count.some((c,j)=>BigInt(c)*e[j][1]!==512n*e[j][0]))throw Error("counts");
 return {counts:count,numM,numU,A:A.map(String),I:I.map(String),M:M.map(String),checks};
}
console.log(JSON.stringify(checkAdaptive(),null,2));

// Agent 15: independent exact arithmetic for A40 and Director alternate proof.
// Run: node review-b-agent15.js. BigInt rational decisions for weighted rank;
// other integers are < 2^53. Decimal display only is inexact.
function check() {
  function assert(x,msg){if(!x)throw Error(msg)}
  function C2(n){return n*(n-1)/2}
  function C3(n){return n<3?0:n*(n-1)*(n-2)/6}
  function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
  function rat(n,d){n=BigInt(n);d=BigInt(d);let g=gcd(n,d);return [n/g,d/g]}
  function add([a,b],[c,d]){return rat(a*d+b*c,b*d)}
  function mul([a,b],n,d=1){return rat(a*BigInt(n),b*BigInt(d))}
  function lt([a,b],[c,d]){return a*d<c*b}
  const qs=[[7,3],[8,3],[9,4],[11,4],[13,5],[16,6],[17,7],[19,7],[23,8],[25,9],[27,9],[29,10],[31,10],[32,10]];
  let profiles=0;
  const rank=[];
  for(const [q,d] of qs){
    const f=c=>{let p=rat(c,q*(q-c)+c),s=rat(0,1);for(let j=0;j<=d;j++){s=add(s,mul(p,d+1-j));if(j<d)p=mul(p,(q-j)*(q-c),(q-j-1)*(q-c)+c)}return s};
    const v=Array.from({length:q-1},(_,i)=>i>=2?f(i):rat(0,1));let max=rat(0,1);
    function part(rem,prev,s){if(rem===0){profiles++;if(lt(max,s))max=s;return}for(let c=prev;c<=Math.min(q-2,rem);c++)part(rem-c,c,add(s,v[c]))}
    part(q,2,rat(0,1));
    const worst=add(v[2],v[q-2]);assert(!lt(worst,max)&&!lt(max,worst),"extremal profile");
    let e=d-1,r=q-e;
    assert(lt(mul(max,q-1),rat(C3(d+3),1)),"rank");
    assert(r>=4&&r>e&&r>2*e-3&&r*C3(r)>2*C3(q-1),"graph");
    if(q%2===0)assert(r>2*e&&2*r>q+1&&r*C2(r-1)>2*C2(2*q-3-r),"even");
    rank.push({q,d,r,rankMax:Number(max[0])/Number(max[1])*(q-1),dimension:C3(d+3)})
  }
  function radius(q,T,k){let d=1;while(C3(d+3)<=T)d++;assert(d<q-k,"degree");return q-k-d+1}
  function impossible(q,u,v,a,b,A,B){
    for(let s=2;s<a;s++){
      for(let t=0;t<b;t++){
        if(s>a-B+1||t>b-A+1||t<2*A-b||s*u+t*v>(q-2)*Math.min(u,v))continue;
        if(s*Math.max(0,A-t)>b-t||t*Math.max(0,B-s)>a-s)continue;
        return false;
      }
    }
    const E=Math.max(a*A,b*B), z=Math.floor(E/a), j=E-a*z;
    return (a-j)*C3(z)+j*C3(z+1)>2*C3(b);
  }
  function test(q,T,k,weighted){
    const r=radius(q,T,k);let count=0, exceptions=[];
    for(let a=r;3*a+r*(q-3)<=T||a<=Math.floor(T/3);a++){
      if(a>Math.floor(T/3))break;
      for(let b=r;b<=Math.floor(T/Math.ceil((q+1)/2));b++){
        for(let u=3;2*u<q;u++){
          const v=q-u,W=T-u*a-v*b;
          if(W<0)continue;
          const A=weighted?Math.max(r,q-k-Math.floor(W/3)-(q%u===0?Math.floor((a-1)/(q/u-1)):0)):r;
          const B=weighted?Math.max(r,q-k-Math.floor(W/u)):r;
          if(A>b||B>a||Math.max(a*A,b*B)>q*Math.min(a,b))continue;
          count++;
          if(impossible(q,u,v,a,b,A,B)||impossible(q,v,u,b,a,B,A))continue;
          exceptions.push([u,a,b]);
        }
      }
    }
    return {q,T,k,r,count,exceptions};
  }
  const alternate=[];
  for(const q of [16,17,19,23,25,27,29,31,32,37]){
    const T=q*(q-1), p=test(q,T,0,true),r=p.r;
    for(const [u,a,b] of p.exceptions){
      assert(q===16?([3,4,5].includes(u)&&b>=(u===4?11:12)):(q%2===1&&u===3&&b>=q-3),"exception profile");
      const L=Math.floor((T-b*(q-u))/u);
      assert(L<2*q&&b*C3(q)>2*C3(L),"heavy triple");
      if(u===3)assert(2*(q-3)+3*(1+Math.ceil(q/3))>3*(q-2),"u3");
      if(u===5)assert(2*(q-u)+u*(2*q-L)>(q-2)*u,"u5");
      if(u===4)assert(3*(q-u)+u*(1+Math.ceil(q/u))===(q-2)*u&&Math.ceil(C2(11)/3)>5,"u4");
    }
    if(q%2)assert(q*radius(q,T-q*r,1)>T-q*r,"odd peel");
    alternate.push({q,r,count:p.count,exceptions:p.exceptions.length});
  }
  const res=test(32,752,1,false);assert(res.exceptions.length===0,"residual 32");
  for(let n=17;n<=62;n++){
    const D=Math.max(16,n-30);
    assert(D*C2(D-4)>2*C2(n-D-1),"six-plane");
    for(let s=6;s<=Math.min(n,14);s++)assert(s*(D-s+2)>n,"six-plane gap");
  }
  for(const [q,T,k,expected] of [[32,480,1,19],[32,176,2,22],[32,752,1,17],[32,208,2,22],[32,480,2,18],[32,192,3,21],[16,128,1,8],[16,64,2,9]])assert(radius(q,T,k)===expected,"residual radius");
  for(const [q,T,k] of [[32,176,2],[32,208,2],[32,192,3],[16,64,2]])assert(q*(radius(q,T,k)+1)>2*T,"terminal mass");
  return {profiles,rank,alternate,residual32:res.count,pass:true};
}
console.log(JSON.stringify(check(),null,2));

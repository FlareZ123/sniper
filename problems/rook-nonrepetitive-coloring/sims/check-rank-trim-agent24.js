// Node.js standalone exact local and repaired-support checks.
function checkRankTrim() {
  const b=11,m=8,N=1<<b, mask=(N-1)^7, marks=Array.from({length:m},(_,j)=>mask|j);
  const qs=[[10n,1n],[8n,1n],[127n,20n],[126n,25n],[4n,1n],[127n,40n],[63n,25n],[2n,1n]];
  function local(x){const marked=marks.indexOf(x);if(marked>=0)return {kind:"M",j:marked};let j=-1;for(let i=0;i<m;i++)if(!(x&(1<<(b-1-i)))){j=i;break}if(j<0)return {kind:"O"};const d=x^marks[j];if(marks.includes(d))return {kind:"O"};if(!d||31-Math.clz32(d)!==b-1-j||x&(1<<(b-1-j)))throw Error("pivot");return {kind:"E",j,d}}
  const counts=Array(m).fill(0), pc=Array(m).fill(0);let other=0;
  for(let x=0;x<N;x++){let v=local(x);if(v.kind==="M")pc[v.j]++;else if(v.kind==="E")counts[v.j]++;else other++}
  if(pc.some(v=>v!==1)||counts.some((v,j)=>v!==(N>>(j+1))-(j===0?m:0)))throw Error("local counts");
  const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a};
  const rat=(a,b)=>{const g=gcd(a<0n?-a:a,b);return[a/g,b/g]};
  const add=([a,b],[c,d])=>rat(a*d+b*c,b*d),mul=([a,b],[c,d])=>rat(a*c,b*d),inv=([a,b])=>[b,a],sq=x=>mul(x,x);
  let A=rat(BigInt(2*N-counts.reduce((x,y)=>x+y,0)),BigInt(2*N)),B=rat(BigInt(other),BigInt(N));
  for(let j=0;j<m;j++)B=add(B,add(mul([1n,BigInt(N)],sq(add([1n,1n],qs[j]))),mul([BigInt(counts[j]),BigInt(N)],sq(add([1n,1n],inv(qs[j]))))));
  function checkPow([a,b],n,k){let lhs=a**BigInt(n),rhs=b**BigInt(n);if(k>=0)lhs*=2n**BigInt(k);else rhs*=2n**BigInt(-k);if(lhs>=rhs)throw Error("exponent bound")}
  checkPow(A,23000,22707);checkPow(B,11500,-6207);checkPow(rat(BigInt(N+m),BigInt(N)),23000,-707);
  const subs=function*(x){let s=x;for(;;){yield s;if(!s)break;s=(s-1)&x}};
  function wt(s){let k=0;while(s){s&=s-1;k++}return k}
  function leCost(a,b,types){let l=1n,r=1n;for(let i=0;i<types.length;i++){let [p,q]=qs[types[i]??0];if(a>>i&1){l*=p;r*=q}if(b>>i&1){r*=p;l*=q}}return l<=r}
  let seed=0x5e1724;const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
  let checked=0, trimCases=0, injectFailures=0, maxRank=0, codewords=0;
  for(let sample=0;sample<1600;sample++){
    const t=3+rand(6),all=(1<<t)-1,r=rand(t+1),rows=Array.from({length:r},()=>rand(1<<t));
    const sy=x=>rows.reduce((v,row,i)=>v|((wt(x&row)%2)<<i),0);
    let M=0,E=0,types=[];
    for(let i=0;i<t;i++){let kind=rand(7);types[i]=rand(m);if(kind<2)M|=1<<i;else if(kind<6)E|=1<<i}
    if([...subs(M)].some(a=>a&&sy(a)===0)){injectFailures++;continue}
    const Bs=new Set();
    for(let a of subs(M))for(let bb of subs(E))if(bb&&sy(a^bb)===0&&leCost(bb,a,types))Bs.add(bb);
    let span=new Set([0]);for(let bb of Bs)for(let v of [...span])span.add(v^bb);
    const d=Math.log2(span.size);maxRank=Math.max(maxRank,d);if(d)trimCases++;
    let J=[...subs(E)].find(j=>wt(j)===d&&[...span].every(v=>!v||(v&j)));
    if(J===undefined)throw Error("no info set");
    const W=[...subs(E^J)].filter(s=>sy(s)===0);if(W.length<2**Math.max(0,wt(E)-d-r))throw Error("dimension");
    for(let s of W){for(let a of subs(M|s))if(a!==M&&sy(a)===sy(M|s)&&leCost(a,M,types))throw Error("bad competitor");codewords++}
    checked++;
  }
  return {counts,markerCounts:pc,other,A:A.map(String),B:B.map(String),checked,trimCases,injectFailures,maxRank,codewords};
}
console.log(JSON.stringify(checkRankTrim(),null,2));

function diagnostic() {
 let seed=976953;const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;seed>>>=0;return seed%n}; const pc=x=>{let s=0;while(x){x&=x-1;s++}return s};const rank=vs=>{let basis=[];for(let x of vs){while(x){let i=31-Math.clz32(x);if(basis[i])x^=basis[i];else{basis[i]=x;break}}}return basis.filter(Boolean).length};
 let families=0,patterns=0,eligible=0,points=0,minimum=Infinity,conv=0;
 for(const n of [8,12,16,20]){
  const m=n/2-1;
  for(let trial=0;trial<12;trial++){
   const basis=[];const target=Math.min(n-3,Math.max(1+Math.ceil(Math.log2(m)),m-(trial%4)));
   while(basis.length<target){let x=rnd(1<<(n-2));x|=(pc(x)%2)<<(n-2);if(rank([...basis,x])>basis.length)basis.push(x)}
   const span=[0];for(const v of basis)span.push(...span.map(x=>x^v));
   const B=[0];while(B.length<m){let x=span[rnd(span.length)];if(!B.includes(x))B.push(x)}
   const r=rank(B),rows=B.map(x=>B.reduce((a,y,i)=>a|((pc(x&y)%2)<<i),0));
   const R=n-2-2*r+rank(rows),D=n-2-r;
   let count=new Map();for(let x0=0;x0<(1<<(n-2));x0++){let x=x0|((pc(x0)%2)<<(n-2)),h=0,ok=true;for(let j=0;j<B.length;j++){let L=n-2*pc(x^B[j]);h|=((L/4&1)^1)<<j;if(!L)ok=false}if(!count.has(h))count.set(h,0);if(ok)count.set(h,count.get(h)+1);points++}
   families++;
   for(const [h,c] of count){patterns++;let k=pc(h);if(!k)continue;let R0=4*(k+Math.floor(Math.log2(k+1)))-2;if(R>=R0){eligible++;const lower=2**(D-R0);if(c<lower)throw Error(JSON.stringify({n,B,h,c,lower,R,D}));minimum=Math.min(minimum,c/lower)}}
  }
 }
 for(let z=0;z<80;z++){
  let d=1+rnd(5),N=1<<d,n=4*(1+rnd(5)),k=1+rnd(12),freq=Array.from({length:n},()=>rnd(N));let H=Array(N).fill(0n);H[0]=1n;
  for(let j=0;j<k;j++){let L=Array(N).fill(0n);for(let f of freq)L[f]+=rnd(13)<6?1n:-1n;let G=Array(N).fill(0n);for(let a=0;a<N;a++)for(let b=0;b<N;b++)G[a^b]+=H[a]*L[b];H=G;}
  let g=k-Math.floor(Math.log2(k+1)),den=1n<<BigInt(g);if(H.some(x=>x%den))throw Error("divisibility");conv++;
 }
 return {families,patterns,eligible,points,minimum,conv};
}
console.log(JSON.stringify(diagnostic()));

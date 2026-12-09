// Agent 15: exact deterministic diagnostics for modular signature compression.
"use strict";
let seed=123456789; const rng=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};const pc=x=>{let k=0;while(x){x&=x-1;k++}return k};const parity=x=>pc(x)&1;
let sigChecks=0,anfChecks=0,sharpChecks=0, fiberChecks=0;
for(let trial=0;trial<16;trial++){
 const n=12+4*(trial%2),r=1+trial%4,rows=Array.from({length:r},()=>{let x=rng()&((1<<n)-1);return parity(x)?x^1:x});
 for(let a=1;a<=3;a++){
  const mod=2**a, masks=Array.from({length:1<<r},(_,J)=>{let v=(1<<n)-1;for(let j=0;j<r;j++)if(J>>j&1)v&=rows[j];return v});
  for(let k=0;k<32;k++){
   let x=rng()&((1<<n)-1);if(parity(x))x^=1;
   for(let t=0;t<1<<r;t++){
    let b=0;for(let j=0;j<r;j++)if(t>>j&1)b^=rows[j];
    let actual=(n-2*pc(x^b))/4, rhs=n/4-pc(x)/2-pc(b)/2;
    for(let J=t;J;J=(J-1)&t)if(pc(J)<=a)rhs+=(-2)**(pc(J)-1)*pc(x&masks[J]);
    if((actual-rhs)%mod!==0)throw Error("signature");
    sigChecks++;
   }
  }
  if(trial<4){
   let d=(2**(a+1)-1);for(let J=1;J<1<<r;J++)if(pc(J)<=a)d+=2**(a+1-pc(J))-1;
   if(d<n){let hist=new Map();for(let x=0;x<1<<n;x++){
    let key=String(pc(x)%(2**(a+1)));for(let J=1;J<1<<r;J++)if(pc(J)<=a)key+=","+(pc(x&masks[J])%(2**(a+1-pc(J))));
    hist.set(key,(hist.get(key)||0)+1);
   }for(const v of hist.values()){if(v<2**(n-d))throw Error("fiber");fiberChecks++}}
  }
 }
}
for(let a=1;a<=3;a++){
 let p=(1<<a)-1,r=2*p,mod=1<<a;
 for(let trial=0;trial<4;trial++){
  let cols=[];
  for(let j=0;j<p;j++)cols.push(1<<(2*j),1<<(2*j+1),(1<<(2*j))|(1<<(2*j+1)));
  for(let j=0;j<6;j++){let v=rng()&((1<<r)-1);cols.push(v,v)}
  while(cols.length%4)cols.push(0);
  let y=cols.map(()=>rng()&1);if(y.reduce((a,b)=>a^b,0))y[0]^=1;
  let z=new Uint8Array(1<<r);
  for(let t=0;t<1<<r;t++){let wt=0;for(let i=0;i<cols.length;i++)wt+=parity(t&cols[i])^y[i];let F=(cols.length-2*wt)/4;if(!Number.isInteger(F))throw Error("integrality");z[t]=Number(F%mod===0)}
  if(!z.some(Boolean))throw Error("obstruction");
  for(let j=0;j<r;j++)for(let t=0;t<1<<r;t++)if(t>>j&1)z[t]^=z[t^(1<<j)];
  if(z[(1<<r)-1]!==1)throw Error("top coefficient");
  anfChecks++;
 }
 let p0=(1<<a)-2, cols=[];for(let j=0;j<p0;j++)cols.push(1<<(2*j),1<<(2*j+1),(1<<(2*j))|(1<<(2*j+1)));
 let y=Array.from({length:cols.length},(_,i)=>Number(i%3===2));
 let C=4*((1<<a)-1)-p0;for(let j=0;j<C;j++){cols.push(0);y.push(0)}
 if(p0&1){cols.push(0,0);y.push(0,1)}
 if(cols.length%4||y.reduce((a,b)=>a^b,0))throw Error("sharp parity");
 for(let t=0;t<1<<(2*p0);t++){let wt=0;for(let i=0;i<cols.length;i++)wt+=parity(t&cols[i])^y[i];let F=(cols.length-2*wt)/4;if(F%mod===0)throw Error("sharpness");sharpChecks++}
}
console.log({sigChecks,fiberChecks,anfChecks,sharpChecks});

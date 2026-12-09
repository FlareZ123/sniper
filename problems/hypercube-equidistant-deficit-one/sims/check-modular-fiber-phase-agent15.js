// Agent15 exact finite phase-isolation diagnostics.
"use strict";
let seed=77331;const rng=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};const pc=x=>{let k=0;while(x){x&=x-1;k++}return k};let permanentChecks=0,phaseChecks=0,fiberChecks=0,isolationChecks=0;
for(const k of [1,3,7])for(let t=0;t<100;t++){
 let A=Array.from({length:k},()=>Array.from({length:k},()=>rng()>>>31?1:-1)),per=0;
 for(let S=0;S<1<<k;S++){let p=1;for(let i=0;i<k;i++){let s=0;for(let j=0;j<k;j++)if(S>>j&1)s+=A[i][j];p*=s}per+=((k-pc(S))&1)?-p:p;}
 let v=0,z=Math.abs(per);if(!z)throw Error("zero permanent");while(z%2===0){z/=2;v++}if(v!==k-pc(k))throw Error("valuation");permanentChecks++;
}
for(const q of [2,4,8]){
 const N=2*q,n=N+2;if(n>18)continue;const phase=Array.from({length:N},(_,i)=>i%q);
 for(let h=0;h<q;h++){if(phase.filter(c=>(c+h)%q===0).length!==2)throw Error("cover");phaseChecks++}
 for(let trial=0;trial<12;trial++){
  let b=Array.from({length:n},()=>rng()>>>31?1:-1),c=(rng()%11)-5,hist=Array(q).fill(0);
  for(let x=0;x<1<<n;x++){let val=c;for(let i=0;i<n;i++)if(x>>i&1)val+=b[i];if(val)hist[pc(x)%q]++}
  for(const s of hist){if(s&&s<2**(n-N+1))throw Error("isolation");isolationChecks++}
 }
}
for(let trial=0;trial<24;trial++){
 const n=16,k=1,T=trial%n,labels=Array.from({length:n},(_,i)=>i&1);
 let phase=null;
 for(let tries=0;tries<20000;tries++){
  let c=Array.from({length:n},(_,i)=>i===T?0:1+rng()%3);
  let good=true;for(let h=0;h<4;h++)for(let l=0;l<2;l++)if(h||l){let hits=0;for(let i=0;i<n;i++)if((c[i]+h+2*l*labels[i])%4===0)hits++;if(hits<=k)good=false;}
  if(good){phase=c;break}
 }
 if(!phase)throw Error("no coefficient-isolating assignment");phaseChecks++;
 let coeff=Array.from({length:n},()=>rng()>>>31?1:-1),constant=(rng()%9)-4;
 let re=Array(8).fill(0),im=Array(8).fill(0),cnt=Array(8).fill(0);
 for(let x=0;x<1<<n;x++){
  let w=0,u=0,e=0,val=constant;for(let i=0;i<n;i++)if(x>>i&1){w++;u^=labels[i];e+=phase[i]+2;val+=coeff[i]}
  let g=2*(w%4)+u,z=e%4;if(val)cnt[g]++;if(z===0)re[g]+=val;else if(z===1)im[g]+=val;else if(z===2)re[g]-=val;else im[g]-=val;
 }
 for(let g=0;g<8;g++){if(!cnt[g]||(!re[g]&&!im[g]))throw Error("zero fiber functional");if(re[g]!==re[0]||im[g]!==im[0])throw Error("functional differs");fiberChecks++}
}
console.log({permanentChecks,phaseChecks,fiberChecks,isolationChecks});

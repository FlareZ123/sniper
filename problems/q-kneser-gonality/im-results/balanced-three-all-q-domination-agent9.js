'use strict';
const assert=require('node:assert/strict');
function field(p,m,poly){
 let Q=p**m,pows=Array.from({length:m},(_,i)=>p**i);
 function digits(a){return pows.map(t=>Math.floor(a/t)%p)}
 function add(a,b){let r=0;for(let i=0;i<m;i++)r+=((Math.floor(a/pows[i])+Math.floor(b/pows[i]))%p)*pows[i];return r}
 function mul(a,b){let A=digits(a),B=digits(b),c=Array(2*m-1).fill(0);
  for(let i=0;i<m;i++)for(let j=0;j<m;j++)c[i+j]=(c[i+j]+A[i]*B[j])%p;
  for(let k=2*m-2;k>=m;k--){let x=c[k];for(let j=0;j<m;j++)c[k-m+j]=(c[k-m+j]+p-x*poly[j]%p)%p}
  return c.slice(0,m).reduce((s,x,i)=>s+x*pows[i],0)
 }
 function pow(a,e){let r=1;while(e){if(e&1)r=mul(r,a);a=mul(a,a);e>>=1}return r}
 let inv=Array.from({length:Q},(_,i)=>i?pow(i,Q-2):0);
 assert(inv.slice(1).every((x,i)=>mul(x,i+1)===1));
 return {Q,add,mul,pow,inv}
}
function verify(p,m,poly,q,wit,expected){
 const {Q,add,mul,pow,inv}=field(p,m,poly);
 let base=Array.from({length:Q},(_,i)=>i).filter(i=>pow(i,q)===i),nz=base.filter(Boolean);
 assert.equal(base.length,q);
 let mulT=Array.from({length:Q},(_,a)=>Array.from({length:Q},(_,b)=>mul(a,b))),addT=Array.from({length:Q},(_,a)=>Array.from({length:Q},(_,b)=>add(a,b)));
 const rep=a=>Math.min(...nz.map(b=>mulT[a][b]));
 let reps=Array.from({length:Q-1},(_,i)=>i+1).filter(a=>rep(a)===a);
 assert.equal(reps.length,q*q+q+1);
 let coeff=[];for(let a of base)for(let b of base)for(let c of base)if((a||b||c)===1)coeff.push([a,b,c]);
 assert.equal(coeff.length,q*q+q+1);
 let L=new Set();
 function mask(y,z,u,v,mode){
  let s=0n;for(let [a,b,c] of coeff){
   let x,Y;
   if(mode===0){x=addT[a][mulT[c][z]];Y=addT[mulT[b][y]][mulT[c][z]]}
   else{x=addT[a][mulT[c][u]];Y=addT[b][mulT[c][v]]}
   assert(x||Y);s|=1n<<BigInt(x?mulT[Y][inv[x]]:Q)
  }
  return s
 }
 for(let y of reps)for(let z of reps)if(y!==1||z!==1)L.add(mask(y,z,0,0,0));
 let quotientReps=Array.from({length:Q},(_,a)=>a).filter(a=>a===Math.min(...base.map(b=>addT[a][b])));
 assert.equal(quotientReps.length,q*q);
 for(let u of quotientReps)for(let v of quotientReps)if(u||v)L.add(mask(0,0,u,v,1));
 assert.equal(L.size,expected);
 assert.equal(new Set(wit).size,7);assert(wit.includes(0)&&wit.includes(1)&&wit.includes(Q));
 const t=wit.reduce((s,x)=>s|(1n<<BigInt(x)),0n);
 assert([...L].every(x=>(x&t)!==t));
 console.log({q,linearSets:L.size,witness:wit,transversal:false})
}
verify(3,3,[1,2,0],3,[27,0,1,3,7,10,18],106);
verify(2,6,[1,1,0,0,0,0],4,[64,0,1,51,50,13,20],275);
verify(5,3,[1,0,1],5,[125,0,1,52,40,37,39],591);
verify(7,3,[1,0,1],7,[343,0,1,189,97,26,59],1940);
function add(a,b){let c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);return c}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
const sc=(a,k)=>a.map(x=>x*BigInt(k)),fall=(a,n)=>Array.from({length:n},(_,i)=>add(a,[-BigInt(i)])).reduce((x,y)=>mul(x,y),[1n]);
let q=[8n,1n],q2=mul(q,q),q3=mul(q2,q),P=add(add(q2,q),[1n]);
let diff=add(sc(fall(q3,6),2),sc(mul(mul(q3,add(q,[-1n])),fall(P,7)),-1));
diff=add(diff,sc(mul(mul(q,P),fall(add(q2,[1n]),7)),-2));
assert(diff.every(x=>x>0n));
console.log({D_coefficients:diff.map(String)});

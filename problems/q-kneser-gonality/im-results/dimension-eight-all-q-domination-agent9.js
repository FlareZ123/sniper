'use strict';
const assert=require('node:assert/strict');
function field(p,m,poly){
 let Q=p**m,pows=Array.from({length:m},(_,i)=>p**i);
 function digits(a){return pows.map(t=>Math.floor(a/t)%p)}
 function add(a,b){let r=0;for(let i=0;i<m;i++)r+=((Math.floor(a/pows[i])+Math.floor(b/pows[i]))%p)*pows[i];return r}
 function neg(a){let r=0;for(let i=0;i<m;i++)r+=((p-Math.floor(a/pows[i])%p)%p)*pows[i];return r}
 function mul(a,b){let A=digits(a),B=digits(b),c=Array(2*m-1).fill(0);for(let i=0;i<m;i++)for(let j=0;j<m;j++)c[i+j]=(c[i+j]+A[i]*B[j])%p;for(let k=2*m-2;k>=m;k--){let x=c[k];for(let j=0;j<m;j++)c[k-m+j]=(c[k-m+j]+p-x*poly[j]%p)%p}return c.slice(0,m).reduce((s,x,i)=>s+x*pows[i],0)}
 function pow(a,e){let r=1;while(e){if(e&1)r=mul(r,a);a=mul(a,a);e>>=1}return r}
 const sub=(a,b)=>add(a,neg(b)),div=(a,b)=>{assert(b);return mul(a,pow(b,Q-2))};
 assert(Array.from({length:Q-1},(_,i)=>i+1).every(a=>pow(a,Q-1)===1));
 return {Q,add,sub,neg,mul,pow,div}
}
function verify(q,p,m,poly,params,a,b){
 let {Q,add,sub,neg,mul,pow,div}=field(p,m,poly);
 let base=Array.from({length:Q},(_,i)=>i).filter(x=>pow(x,q)===x);assert.equal(base.length,q);
 const sum=(...xs)=>xs.reduce(add,0),prod=(...xs)=>xs.reduce(mul,1),B=new Set(base);
 let [A,c,u,v]=params,d=sub(1,c);
 assert(params.every(x=>B.has(x)));assert(A&&A!==1&&c&&c!==1&&v&&u!==d);
 let det=sub(sub(u,mul(A,d)),div(mul(sub(1,A),v),A));assert(det);
 let Z=sum(u,mul(c,add(1,A)),mul(v,sum(1,mul(A,c),neg(div(c,A)))));assert(Z);
 assert(base.every(t=>{let Ft=sum(mul(A,mul(t,t)),mul(sub(1,A),t),neg(c));return sum(prod(d,c,add(mul(A,t),1)),mul(Ft,add(u,mul(v,t))))!==0}));
 let h33=div(v,A),h32=div(sub(u,h33),d),h31=sub(sub(1,h32),h33);
 let pvec=[],qvec=[],rvec=[];
 for(let i=0;i<3;i++){let j=(i+1)%3,k=(i+2)%3;pvec.push(mul(b[i],sub(a[k],a[j])));qvec.push(mul(a[i],sub(b[j],b[k])));rvec.push(sub(mul(a[j],b[k]),mul(a[k],b[j])))}
 function basis(a){let s=new Set();for(let x of base)for(let y of base)s.add(add(mul(x,a[0]),mul(y,a[1])));return s.size===q*q&&!s.has(a[2])}
 assert(basis(pvec)&&basis(rvec));assert.equal(a[1],1);assert.equal(b[1],1);assert(!B.has(div(a[0],b[0])));
 let calc=[sum(mul(c,pvec[0]),mul(sub(1,A),pvec[1]),mul(h31,pvec[2])),sum(mul(A,pvec[1]),mul(h32,pvec[2])),sum(mul(d,pvec[0]),mul(h33,pvec[2]))];
 assert.deepEqual(calc,qvec);
 console.log({q,H:[[c,0,d],[sub(1,A),A,0],[h31,h32,h33]],pvec,qvec,rvec,verified:true})
}
verify(4,2,6,[1,1,0,0,0,0],[58,58,1,1],[21,1,48],[53,1,33]);
verify(5,5,3,[1,0,1],[2,2,0,3],[60,1,20],[104,1,73]);
verify(7,7,3,[1,0,1],[2,2,0,4],[107,1,3],[115,1,104]);
verify(8,2,9,[1,0,0,0,1,0,0,0,0],[28,28,0,1],[85,1,432],[151,1,462]);
verify(9,3,6,[2,1,0,0,0,0],[2,2,0,1],[131,1,652],[562,1,370]);
verify(11,11,3,[4,1,0],[2,2,0,1],[1148,1,415],[997,1,540]);
verify(13,13,3,[2,0,0],[2,2,0,3],[1836,1,681],[1561,1,499]);

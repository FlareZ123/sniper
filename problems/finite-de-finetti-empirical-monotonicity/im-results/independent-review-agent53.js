#!/usr/bin/env node
// Independent A53 exact reconstruction. Read only the original weight vectors.
const fs=require('node:fs'),path=require('node:path');
const assert=require('node:assert/strict');
const weights=['tv-counterexample-agent13.py','kl-counterexample-agent13.py'].map(
    name=>JSON.parse(fs.readFileSync(path.join(__dirname,name),'utf8').match(/(?:^|\n)w = (\[[\s\S]*?\])/)[1]).map(BigInt));
const abs=x=>x<0n?-x:x;
const gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a};
const sum=a=>a.reduce((s,x)=>s+x,0n);
const ceil=(p,q)=>{assert(q>0n);return p>=0n?(p+q-1n)/q:p/q};
function reconstruct(w){
    const N=w.length-1,k=N-1,S=sum(w),n=BigInt(k),m=BigInt(N);
    assert(w.every(x=>x>=0n)&&S>0n);
    let c=1n;
    const P=Array.from({length:N},(_,j)=>BigInt(N-j)*w[j]+BigInt(j+1)*w[j+1]);
    const A=[],B=[];
    for(let j=0;j<=k;j++){
        const a=BigInt(j),b=BigInt(k-j);
        A.push(c*sum(P.map((v,i)=>v*BigInt(i)**a*BigInt(k-i)**b)));
        B.push(c*sum(w.map((v,i)=>v*BigInt(i)**a*BigInt(N-i)**b)));
        c=c*b/(a+1n);
    }
    const dP=S*m,dA=dP*n**n,dB=S*m**n;
    assert.equal(sum(P),dP);assert.equal(sum(A),dA);assert.equal(sum(B),dB);
    return {P,A,B,dP,dA,dB,N,k};
}
const T=reconstruct(weights[0]);
assert.equal(T.k,13);
const a=sum(T.P.map((v,j)=>abs(v*T.dA-T.A[j]*T.dP)))*T.dB;
const b=sum(T.P.map((v,j)=>abs(v*T.dB-T.B[j]*T.dP)))*T.dA;
let num=b-a,den=2n*T.dP*T.dA*T.dB,g=gcd(num,den);
assert(num>0n);
assert.equal(num/g,46198812348766365232952957n);
assert.equal(den/g,203412377852703279228988923904n);
console.log('TV increase',String(num/g),'/',String(den/g));
const K=reconstruct(weights[1]);assert.equal(K.k,120);
const scale=10n**24n;let total=0n;
for(let j=0;j<=K.k;j++){
    const U=K.B[j]*K.dA,V=K.A[j]*K.dB;
    assert(U>0n&&V>0n&&K.P[j]>0n);
    const s=U-V,t=U+V;assert(abs(s)<t);
    let up=0n;
    for(let l=0;l<5;l++){
        const z=BigInt(2*l+1);
        up+=ceil(2n*scale*s**z,z*t**z);
    }
    if(s>0n)up+=ceil(2n*scale*s**11n,11n*t**9n*(t*t-s*s));
    total+=K.P[j]*up;
}
assert.equal(total,-73256380425291554912853n);
assert.equal(scale*K.dP,120999637000000000000000000000000n);
assert(total<0n);
console.log('KL difference upper bound',String(total),'/',String(scale*K.dP));
console.log('PASS both exact signs');

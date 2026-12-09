function check() {
 const maxN=90, C=Array.from({length:maxN+1},()=>Array(maxN+1).fill(0n));C[0][0]=1n;for(let n=1;n<=maxN;n++)for(let j=0;j<=n;j++)C[n][j]=(j?C[n-1][j-1]:0n)+(j<n?C[n-1][j]:0n);
 const choose=(n,k)=>k<0||k>n?0n:C[n][k],fact=[1n];for(let j=1;j<=maxN;j++)fact.push(fact[j-1]*BigInt(j));
 const isprime=p=>p>=2&&Array.from({length:Math.max(0,Math.floor(Math.sqrt(p))-1)},(_,i)=>i+2).every(j=>p%j);
 let kernels=0,bands=0,paritySlices=0,families=0,points=0,collisions=0;
 for(let d=1;d<=40;d++){let N=2*d+2;for(let r=0;r<=d;r++){let s=d-r,a=2*r+1,K=0n;for(let j=0;j<=d;j++)for(let i=0;i<=j;i++)K+=(i%2?-1n:1n)*choose(a,i)*choose(N-a,j-i);let mid=(r%2?-1n:1n)*fact[2*r]*fact[2*s]/(fact[r]*fact[s]*fact[d]);if(K*BigInt(d+1)!==mid*BigInt(2*s+1))throw Error("kernel");kernels++;for(let p=Math.floor((d+1)/2)+1;p<d;p++)if(isprime(p)&&2*Math.min(r,s)>=p){if(K%BigInt(p))throw Error("band");bands++}}}
 let seed=812099;const rnd=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;seed>>>=0;return seed%n},pc=x=>{let k=0;while(x){x&=x-1;k++}return k};
 for(let N=6;N<=14;N+=2)for(let trial=0;trial<20;trial++){let d=1+rnd(N/2-1),rows=Array.from({length:d},()=>rnd(1<<N)),cs=rows.map(b=>((-(N-2*pc(b))%4)+4)%4+4*(rnd(3)-1)),free=2*d+1,extra=N-free,covered=new Uint8Array(1<<extra);for(let x=0;x<(1<<N);x++){if(pc(x)%2)continue;let ok=true;for(let j=0;j<d;j++)if(N-2*pc(x^rows[j])+cs[j]===0)ok=false;if(ok)covered[x>>free]=1;points++}if(covered.some(x=>!x))throw Error("degree deficit");paritySlices+=covered.length;families++}
 for(let s=2;s<=10;s+=2){for(let trial=0;trial<25;trial++){const t=1+rnd(20),rows=Array.from({length:t},()=>rnd(1<<s));let best=0,sum=0;for(let x=0;x<(1<<s);x++){let q=rows.filter(b=>pc(x^b)===s/2).length;best=Math.max(best,q);sum+=q}if(BigInt(sum)!==BigInt(t)*choose(s,s/2)||best*(1<<s)<sum)throw Error("collision average");collisions++}}
 return {kernels,bands,paritySlices,families,points,collisions};
}
console.log(JSON.stringify(check()));

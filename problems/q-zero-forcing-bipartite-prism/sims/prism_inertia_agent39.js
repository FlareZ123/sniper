function checkPrismInertia(){
  const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a};
  const F=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]};
  const add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]);
  const Z=F(0),O=F(1),H=F(1,2),zero=a=>a[0]===0n;
  const mat=(n,m,fn)=>Array.from({length:n},(_,i)=>Array.from({length:m},(_,j)=>fn(i,j)));
  const trans=A=>mat(A[0].length,A.length,(i,j)=>A[j][i]);
  const product=(A,B)=>mat(A.length,B[0].length,(i,j)=>A[i].reduce((s,a,k)=>add(s,mul(a,B[k][j])),Z));
  const eye=n=>mat(n,n,(i,j)=>i===j?O:Z);
  const blk=(A,B,C,D)=>A.map((row,i)=>row.concat(B[i])).concat(C.map((row,i)=>row.concat(D[i])));
  const house=n=>{let v=Array.from({length:n},(_,i)=>i===0?O:F(1,2*n)),s=v.reduce((r,x)=>add(r,mul(x,x)),Z);return mat(n,n,(i,j)=>sub(i===j?O:Z,div(mul(F(2),mul(v[i],v[j])),s)))};
  function inertia(A){
    A=A.map(row=>row.slice());let p=0,q=0;
    while(A.length){
      let n=A.length,i=A.findIndex((r,k)=>!zero(r[k]));
      if(i<0){
        let e=null;outer:for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if(!zero(A[u][v])){e=[u,v];break outer}
        if(!e)break;
        let [u,v]=e;
        // Congruence changing basis vector e_u to e_u+e_v.
        for(let k=0;k<n;k++)A[u][k]=add(A[u][k],A[v][k]);
        for(let k=0;k<n;k++)A[k][u]=add(A[k][u],A[k][v]);
        i=u;
      }
      let d=A[i][i];if(d[0]>0n)p++;else q++;
      let ids=Array.from({length:n},(_,j)=>j).filter(j=>j!==i);
      A=ids.map(u=>ids.map(v=>sub(A[u][v],div(mul(A[u][i],A[i][v]),d))));
    }return[p,q]
  }
  function lift(A,sign){
    let [p,q]=inertia(A),want=sign===1?[p+1,q]:[p,q+1];
    for(let i=0;i<A.length;i++){
      let B=A.map(r=>r.slice());B[i][i]=add(B[i][i],F(sign));
      let got=inertia(B);if(got[0]===want[0]&&got[1]===want[1])return B;
    }throw Error("no diagonal lift");
  }
  function check(A,n,m,p,q){
    let N=n+m;
    if(A.length!==2*N||A.some(r=>r.length!==2*N))throw Error("shape");
    for(let i=0;i<2*N;i++)for(let j=i+1;j<2*N;j++){
      if(!zero(sub(A[i][j],A[j][i])))throw Error("symmetry");
      let a=i%N,b=j%N,edge=(Math.floor(i/N)===Math.floor(j/N)&&((a<n)!==(b<n)))||(a===b);
      if(zero(A[i][j])===edge)throw Error("support");
    }
    let got=inertia(A);if(got[0]!==p||got[1]!==q)throw Error(`inertia n=${n} m=${m} want ${p},${q} got ${got}`);
  }
  function psd(n,m){
    let U=house(m).slice(0,n),W=mat(2*(n+m),2*m,(i,j)=>{
      let N=n+m,layer=Math.floor(i/N),a=i%N;
      if(a<n){let u=U[a][j%m];return layer===0?(j<m?u:neg(u)):(j<m?Z:u)}
      let b=a-n;if(j%m!==b)return Z;return layer===0?(j<m?O:Z):O;
    });
    return product(W,trans(W));
  }
  function rankN(n,m,q){
    let N=n+m,qa=Math.max(1,q-(m-1)),qc=q-qa;
    let a=Array.from({length:n},(_,i)=>F(i<qa?-qa:n-qa)),c=Array.from({length:m},(_,j)=>F(j<qc?-qc:m-qc));
    let X=mat(N,N,(i,j)=>i===j?(i<n?a[i]:c[i-n]):((i<n)!==(j<n)?O:Z));
    let Y=mat(N,N,(i,j)=>i===j?div(O,i<n?a[i]:c[i-n]):((i<n)!==(j<n)?neg(div(O,mul(i<n?a[i]:c[i-n],j<n?a[j]:c[j-n]))):Z));
    let P=product(X,Y);
    for(let i=0;i<N;i++)for(let j=0;j<N;j++)if(!zero(sub(P[i][j],i===j?O:Z)))throw Error("inverse");
    return blk(X,eye(N),eye(N),Y)
  }
  function one(n,m){
    let N=n+m,u=house(n)[0],v=house(m)[0];
    let A=mat(N,N,(i,j)=>i===j?H:((i<n)!==(j<n)?mul(i<n?u[i]:v[i-n],j<n?u[j]:v[j-n]):Z));
    let B=mat(N,N,(i,j)=>i===j?H:Z);
    return blk(A,B,B,A)
  }
  let pairs=0,witnesses=0,lifts=0;
  for(let n=2;n<=6;n++)for(let m=n;m<=7;m++){
    pairs++;let N=n+m,P=psd(n,m),L=one(n,m),last;
    for(let q=0;q<=2*N;q++){
      let A,r;
      if(q===0){A=P;r=2*m}
      else if(q===1){A=L;r=N+1}
      else if(q<=N-2){A=rankN(n,m,q);r=N}
      else if(q===N-1){A=lift(last,-1);r=N+1;lifts++}
      else if(q===N&&n<m){A=L.map(row=>row.map(neg));r=N+1}
      else if(q<2*m){A=lift(last,-1);r=q+1;lifts++}
      else if(q===2*m){A=P.map(row=>row.map(neg));r=q}
      else{A=lift(last,-1);r=q;lifts++}
      check(A,n,m,r-q,q);witnesses++;last=A;
      if(r<2*N){let B=lift(A,1);check(B,n,m,r-q+1,q);lifts++}
    }
  }
  return {pairs,witnesses,lifts,status:"PASS",arithmetic:"exact rational BigInt"};
}
console.log(JSON.stringify(checkPrismInertia(),null,2));

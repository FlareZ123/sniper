"use strict";
// Exact independent diagnostics for weighted tower core recurrence.
function diagnostic() {
  let seed=0x5eeda123;
  function rnd(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n}
  const gcd=(a,b)=>b?gcd(b,a%b):a;
  function field(p,N){
    const R=p**N, P=Array.from({length:N+2},(_,i)=>p**i);
    const mod=(a)=>((a%p)+p)%p;
    const deg=(a)=>{let d=-1;while(a){a=Math.floor(a/p);d++}return d};
    const lead=(a,d)=>Math.floor(a/p**d)%p;
    function add(a,b){if(p===2)return a^b;let z=0,k=1;while(a||b){z+=((a%p+b%p)%p)*k;a=Math.floor(a/p);b=Math.floor(b/p);k*=p}return z}
    function scale(a,s){if(!s)return 0;if(s===1)return a;let z=0,k=1;while(a){z+=(a%p*s%p)*k;a=Math.floor(a/p);k*=p}return z}
    const neg=a=>scale(a,p-1),sub=(a,b)=>add(a,neg(b));
    function rem(a,b){let d=deg(b),l=lead(b,d),iv=1;while(l*iv%p!==1)iv++;while(a&&deg(a)>=d){let e=deg(a);a=sub(a,scale(b,lead(a,e)*iv%p)*p**(e-d))}return a}
    function pgcd(a,b){while(b){let c=rem(a,b);a=b;b=c}return a}
    let M=0;
    function mul(a,b){let z=0;if(p===2){while(b){if(b&1)z^=a;b>>>=1;a<<=1;if(a&R)a^=M}return z}while(b){const s=b%p;z=add(z,scale(a,s));b=Math.floor(b/p);a*=p;const c=Math.floor(a/R);if(c)a=sub(a,scale(M,c));}return z}
    // For odd p the leading coefficient must be cancelled separately,
    // because scaling a polynomial containing x^N acts digitwise.
    function mult(a,b){if(p===2)return mul(a,b);let z=0;while(b){z=add(z,scale(a,b%p));b=Math.floor(b/p);a*=p;const c=Math.floor(a/R);a%=R;if(c)a=sub(a,scale(M-R,c))}return z}
    function pow(a,k){let z=1;while(k){if(k%2)z=mult(z,a);k=Math.floor(k/2);if(k)a=mult(a,a)}return z}
    for(let lo=1;lo<R;lo++){if(lo%p===0)continue;M=R+lo;let v=p,ok=true;for(let i=1;i<=Math.floor(N/2);i++){v=pow(v,p);if(deg(pgcd(M,sub(v,p)))>0){ok=false;break}}if(ok)break;M=0}
    if(!M)throw Error("no irreducible");
    const inv=a=>{if(!a)throw Error("zero inverse");return pow(a,R-2)};
    const div=(a,b)=>mult(a,inv(b));
    const frob=(a,f,i)=>{i=((f*i%N)+N)%N;for(let j=0;j<i;j++)a=pow(a,p);return a};
    const tr=(a,f,n,d)=>{let z=0;for(let i=0;i<n;i+=d)z=add(z,frob(a,f,i));return z};
    return {p,N,R,M,add,sub,neg,mul:mult,pow,inv,div,frob,tr,num:k=>mod(k)};
  }
  function prefixes(b){const D=[1];for(const k of b)D.push(D.at(-1)*k);return D}
  function coeffs(F,f,b,s,a){let D=prefixes(b),n=D.at(-1),c=Array(n).fill(0);for(let i=0;i<b.length;i++){for(let j=s[i]*D[i];j<n;j+=D[i+1])c[j]=a[i]}return c}
  function rank(F,arr,w){let A=arr.map(r=>r.slice()),k=0;for(let j=0;j<w&&k<A.length;j++){let i=k;while(i<A.length&&!A[i][j])i++;if(i===A.length)continue;[A[k],A[i]]=[A[i],A[k]];let u=F.inv(A[k][j]);for(let l=j;l<w;l++)A[k][l]=F.mul(A[k][l],u);for(let r=k+1;r<A.length;r++)if(A[r][j]){u=A[r][j];for(let l=j;l<w;l++)A[r][l]=F.sub(A[r][l],F.mul(u,A[k][l]))}k++}return k}
  function cutnull(F,f,b,s,a,d){let n=prefixes(b).at(-1),c=coeffs(F,f,b,s,a),rows=[];for(let i=0;i<n;i++)if(i%d){let r=[];for(let j=0;j<n;j+=d)r.push(F.frob(c[(j-i+n)%n],f,i));rows.push(r)}return n/d-rank(F,rows,n/d)}
  function rec(F,f,b,s,a,d){
    const D=prefixes(b),n=D.at(-1),{add,sub,neg,mul,div,frob,num}=F;
    const zero={k:0},full={k:2},vertical={k:1,C:null};
    const line=(x,y)=>x?{k:1,C:div(y,x)}:y?vertical:zero;
    const contains=(R,x,y)=>R.k===2||R.k===0&&x===0&&y===0||R.k===1&&(R.C===null?x===0:y===mul(R.C,x));
    function image(v,w){if(!v[0]&&!v[1])return line(...w);if(!w[0]&&!w[1])return line(...v);return sub(mul(v[0],w[1]),mul(v[1],w[0]))?full:line(...v)}
    let R=full,k=0;
    for(let i=b.length-1;i>=0;i--){
      const e=gcd(d,D[i+1])/gcd(d,D[i]),m=b[i]/e,A=a[i],bb=b[i];
      if(e>1){R=e===2&&contains(R,1,A)?line(div(num(m),A),1):zero;k*=m;continue}
      k*=bb;
      if(R.k===2){k+=bb-1;continue}
      if(R.k===0||R.C===null)continue;
      let h=0;while(true){if(h%D[i+1]===s[i]*D[i])break;h+=d;if(h>=n)throw Error("CRT")}
      let P=1,V=0,S=0,T=0,iv=F.inv(A);
      for(let j=0;j<bb;j++){S=add(S,P);T=add(T,V);let u=neg(mul(frob(R.C,f,h*j),iv));P=mul(u,P);V=add(mul(u,V),iv)}
      let L=sub(P,1);
      if(!L&&!S)k++;
      if(!L&&!V)R=image([S,0],[T,1]);else{let x=neg(V),y=L;R=line(add(mul(S,x),mul(T,y)),y)}
    }
    return k+(contains(R,1,0)?1:0)
  }
  function facts(n){let out=[[n]];for(let a=2;a<n;a++)if(n%a===0)for(let f of facts(n/a))out.push([a,...f]);return out}
  function steps(b){let R=[[]];for(let i=0;i<b.length;i++){let ss=i===0?Array.from({length:b[i]-1},(_,j)=>j+1).filter(j=>gcd(j,b[i])===1):[...new Set([1,b[i]-1])];R=R.flatMap(r=>ss.map(s=>r.concat(s)))}return R}
  function nonzero(F,f,n,d){for(let j=0;j<1000;j++){let a=F.tr(1+rnd(F.R-1),f,n,d);if(a)return a}throw Error("trace")}
  let comparisons=0,configurations=0,fields=0,witnesses=[];
  for(const [p,f,max] of [[2,1,18],[3,1,12],[2,2,8],[5,1,8]]){
    for(let n=2;n<=max;n++){
      if(!Array.from({length:n-2},(_,j)=>j+2).some(d=>n%d===0))continue;
      const F=field(p,f*n);fields++;
      for(const b of facts(n)){
        if(b.length<2)continue;
        const D=prefixes(b);
        for(let rep=0;rep<4;rep++){
          let a=D.slice(0,-1).map(d=>nonzero(F,f,n,d));
          for(const s of steps(b)){
            configurations++;
            for(let d=2;d<=n;d++)if(n%d===0){
              const c=cutnull(F,f,b,s,a,d),r=rec(F,f,b,s,a,d);comparisons++;
              if(c!==r)throw Error(JSON.stringify({p,f,n,b,s,a,d,c,r}))
            }
          }
        }
      }
      if(n===12||n===18){
        const r=n/6,b=[r,3,2],d=2*r;
        let v=0;
        for(let j=0;j<1000&&!v;j++){
          let w=nonzero(F,f,n,3*r);
          let x=F.sub(F.frob(w,f,r),w);
          if(x&&F.tr(F.inv(x),f,3*r,r))v=x;
        }
        if(!v)throw Error("witness");
        const a=[1,1,F.neg(F.div(F.frob(v,f,r),v))],plus=[1,1,1],minus=[1,2,1];
        const cp=cutnull(F,f,b,plus,a,d),cm=cutnull(F,f,b,minus,a,d);
        if(cp!==1||cm!==0||rec(F,f,b,plus,a,d)!==1||rec(F,f,b,minus,a,d)!==0)throw Error("orientation");
        let literal=null;
        if(p===2&&f===1&&n===12){
          // Independent literal core test, using every scalar in the queried subfield.
          const es=Array.from({length:F.R},(_,j)=>j).filter(x=>F.frob(x,f,d)===x);
          const val=(c,x)=>{let z=0,y=x;for(let i=0;i<n;i++){if(c[i])z=F.add(z,F.mul(c[i],y));y=F.frob(y,f,1)}return z};
          literal=[];
          for(const s of [plus,minus]){let c=coeffs(F,f,b,s,a),count=0;for(let x=0;x<F.R;x++){let hx=val(c,x);if(es.every(e=>val(c,F.mul(e,x))===F.mul(e,hx)))count++}literal.push(count)}
          if(literal[0]!==2**d||literal[1]!==1)throw Error("literal")
        }
        witnesses.push({p,f,n,r,d,modulus:F.M,v,a3:a[2],plus_dim:d,minus_dim:0,literal_counts:literal});
      }
    }
  }
  return {seed:"0x5eeda123",fields,configurations,comparisons,witnesses,status:"PASS"};
}
console.log(JSON.stringify(diagnostic(), null, 2));

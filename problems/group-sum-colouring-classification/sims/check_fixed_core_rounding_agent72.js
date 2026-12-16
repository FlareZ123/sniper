// Exact modular partition and rounding diagnostics for fixed-core residue gadgets.
function diagnostics(){
  const gcd=(a,b)=>b?gcd(b,a%b):a, pow=(a,n,p)=>{let r=1;while(n-- >0)r=r*a%p;return r}, qpow=(p,s)=>{let q=p;while(q<s)q*=p;return q};
  const inv=(a,p)=>pow(a,p-2,p), mod=(a,p)=>(a%p+p)%p;
  function coeff(p,s,D,m,t){
    let ans=0,a=[0];
    const walk=()=>{
      if(a.length<m+1){const k=Math.max(...a);for(let z=0;z<=k+1;z++){a.push(z);walk();a.pop()}return}
      let k=Math.max(...a),prod=1;for(let i=1;i<=k;i++)prod=mod(-i*prod,p);
      for(let i=1;i<=m;i++){
        const d=(i>1?1:0)+(i<m?1:0);
        prod=prod*pow(a[i]===0?1:2,D-t*d,p)%p;
      }
      for(let i=1;i<m;i++)prod=prod*pow(new Set(s===2?[a[i],a[i+1]]:[0,a[i],a[i+1]]).size,t,p)%p;
      ans=mod(ans+prod,p);
    };walk();return ans;
  }
  let arith=0,coeffs=0,slotTests=0,examples=[];
  for(const p of [3,5,7,11,13,17,19,23])for(let s=2;s<=12;s++){
    const q=qpow(p,s);
    for(let D=q+1;D<=q+14;D++){
      const g=gcd(D,s),b=s/g,step=q*b,u=D-q;
      let w=1;while((D*w+g)%s!==0)w++;
      const bad=pow(2,D,p)===1,t=s===2?1:2;
      if(!bad){if(coeff(p,s,D,1,0)===0)throw Error("single");coeffs++}
      else{
        const unit=inv(s===2?4:8,p);
        for(const m of [2,3]){
          if(coeff(p,s,D,m,t)!==mod(-pow(unit,m-1,p),p))throw Error("coefficient");
          coeffs++;
        }
      }
      const Umax=p*step+1;
      const M=Math.ceil(((s-1)*D*Umax+D+s)/g);
      const N=g*M,a0=q*w+g;
      const B=a0*M+step*M*(p-1)+Umax;
      for(let z=0;z<100;z++){
        const x=B+z,delta=(D*x)%s;
        if(delta>=D-s)continue;
        let U=mod(x-a0*M,step);if(bad&&U===1)U+=step;
        let P=(x-a0*M-U)/step;
        const i=(M+P)%p;U+=i*step;P-=i;
        if(!(U>=0&&U<=Umax&&(!bad||U!==1)&&P>=M*(p-1)&&(M+P)%p===0&&x===N+U+q*(w*M+b*P)))throw Error("round");
        let numPairs=0,numBlocks=0;
        if(bad&&U>0){const n3=U%2,n2=(U-3*n3)/2;if(n2<0)throw Error("packing");numPairs=n2+2*n3;numBlocks=n2+n3;}
        const T=D*U-t*numPairs,C=s*T-D*U;
        if(C<0||C>(s-1)*D*U||N<C+delta+s)throw Error("capacity");
        const slots=N*u-delta-C;
        if(slots%s!==0||slots/s<u)throw Error("residual");
        if(z===0&&[[3,5,14],[3,6,10],[7,2,9],[3,4,11]].some(v=>v[0]===p&&v[1]===s&&v[2]===D))examples.push({p,s,D,U,M,P,T,C,coefficient:bad?coeff(p,s,D,2,t):coeff(p,s,D,1,0)});
        arith++;if(numBlocks)slotTests++;
      }
    }
  }
  return {arith,coeffs,slotTests,examples};
}
console.log(JSON.stringify(diagnostics()));

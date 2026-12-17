// Exact deterministic checks for Agent75's small-domain visibility theorem.
function main(){
  function check(ok,msg){if(!ok)throw Error(msg)}
  function merge(mask,n,shift){const a=[];for(let i=0;i<n;i++)if(mask&(1<<i)){const l=i+shift;if(a.length&&a.at(-1)[1]===l)a.at(-1)[1]++;else a.push([l,l+1])}return a}
  // c=2*r; x' = 2*x. H2(c) is twice the hidden base length.
  function H2(A,c){let sum=0;for(let i=0;i<A.length;i++)for(let j=i;j<A.length;j++){
    const [a,b]=A[i],[d,f]=A[j];sum+=Math.max(0,Math.min(2*b,2*c-2*d,c)-Math.max(2*a,2*c-2*f))
  }return sum}
  // Independent midpoint enumeration in half-unit x cells; all boundaries
  // align at integral x' for integral c. Twice-x' midpoint is odd.
  function inside(A,x4){return A.some(([a,b])=>4*a<x4&&x4<4*b)}
  function cellCount(A,c){let s=0;for(let j=2*A[0][0];j<2*A.at(-1)[1];j++){const x4=2*j+1,u4=4*c-x4;if(x4<u4&&inside(A,x4)&&inside(A,u4))s++}return s}
  let masks=0,pointChecks=0,momentChecks=0;
  for(let mask=1;mask<(1<<12);mask++){
    const A=merge(mask,12,-6),lo=2*A[0][0],hi=2*A.at(-1)[1],ell=A.reduce((s,[a,b])=>s+b-a,0);
    let trap=0;
    for(let c=lo;c<=hi;c++){
      const v=H2(A,c);check(v===cellCount(A,c),`midpoint mask ${mask}, c=${c}`);pointChecks++;
      if(c<hi)trap+=v+H2(A,c+1)
    }
    check(trap===2*ell*ell,`geometric integral mask ${mask}`);masks++
  }
  for(let L=1;L<=48;L++)for(let p=1;p<=12;p++){
    let sum=0n;for(let c=0;c<2*L;c++){
      const a=BigInt(H2([[0,L]],c)),b=BigInt(H2([[0,L]],c+1));
      for(let j=0;j<=p;j++)sum+=a**BigInt(j)*b**BigInt(p-j)
    }
    check(sum===2n*BigInt(L)**BigInt(p+1),`moment L=${L}, p=${p}`);momentChecks++
  }
  return {status:"PASS",masks,pointChecks,momentChecks}
}
console.log(JSON.stringify(main()));
